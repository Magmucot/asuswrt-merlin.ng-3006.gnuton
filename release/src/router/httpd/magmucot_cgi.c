/*
 * Magmucot Service Center, Open Speedtest and Safe Upload CGI handlers.
 *
 * Security invariants:
 * - Registered in mime_handlers[] with do_auth and no_cache.
 * - Registered in merlin_mime_referers[] with CHECK_REFERER.
 * - Mutating actions require a POST body (never query-string only).
 * - Dispatches strictly allowlisted commands via fork() + execv(); never
 *   calls system() or popen(), and never interpolates browser input into a
 *   shell command.
 */

#ifdef RTBE58U

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <ctype.h>
#include <dirent.h>
#include <errno.h>
#include <fcntl.h>
#include <signal.h>
#include <stdint.h>
#include <sys/stat.h>
#include <sys/statvfs.h>
#include <sys/types.h>
#include <sys/wait.h>
#include <time.h>
#include <unistd.h>

#include "httpd.h"
#include "shared.h"

#define MAG_BODY_MAX      (32 * 1024)
#define MAG_RESP_MAX      (256 * 1024)
#define MAG_UPLOAD_MAX    (45UL * 1024UL * 1024UL)
#define MAG_UPLOAD_DIR    "/tmp/magmucot-upload"
#define MAG_EXEC_TIMEOUT  15
#define MAG_SPEED_DL_MAX  (32UL * 1024UL * 1024UL)

static char mag_body[MAG_BODY_MAX + 1];
static char mag_payload[MAG_BODY_MAX + 1];
static char mag_query[4096];
static int  mag_has_post_body;

static int  mag_speed_is_upload;
static unsigned long mag_speed_ul_bytes;
static unsigned long mag_speed_ul_ms;
static unsigned long mag_speed_dl_size;
static char mag_speed_mode[16];

static char mag_upload_path[128];
static char mag_upload_err[128];
static unsigned long mag_upload_bytes;

static const char *const mag_allowed_pkgs[] = {
	"adguardhome",
	"amneziawg",
	"librespeed",
	"vnstat",
	"syncthing",
	"rclone",
	"tailscale",
	"netbird",
	"usb-webdav",
	"threat-guard",
	"notify-hub",
	NULL
};

/* ----- Validation helpers (also exercised by host unit tests) ----- */

static int mag_valid_pkg_id(const char *s)
{
	int i;
	if (!s || !*s)
		return 0;
	for (i = 0; mag_allowed_pkgs[i] != NULL; i++) {
		if (strcmp(s, mag_allowed_pkgs[i]) == 0)
			return 1;
	}
	return 0;
}

static int mag_valid_digits(const char *s, unsigned long minv, unsigned long maxv, unsigned long *out)
{
	unsigned long v = 0;
	const unsigned char *p;
	if (!s || !*s || strlen(s) > 10)
		return 0;
	for (p = (const unsigned char *)s; *p; p++) {
		if (!isdigit(*p))
			return 0;
		v = v * 10UL + (unsigned long)(*p - '0');
		if (v > maxv)
			return 0;
	}
	if (v < minv || v > maxv)
		return 0;
	if (out)
		*out = v;
	return 1;
}

static int mag_valid_token(const char *s, size_t maxlen)
{
	size_t n = 0;
	const unsigned char *p;
	if (!s || !*s)
		return 0;
	for (p = (const unsigned char *)s; *p; p++, n++) {
		if (n >= maxlen)
			return 0;
		if (!(isalnum(*p) || *p == '_' || *p == '-' || *p == '.'))
			return 0;
	}
	return 1;
}

static int mag_valid_safe_path(const char *s, const char *prefix)
{
	const unsigned char *p;
	size_t plen;
	if (!s || !prefix)
		return 0;
	plen = strlen(prefix);
	if (strncmp(s, prefix, plen) != 0)
		return 0;
	if (strlen(s) > 255)
		return 0;
	if (strstr(s, "..") != NULL)
		return 0;
	for (p = (const unsigned char *)s; *p; p++) {
		if (*p < 0x20 || *p == 0x7f || *p == '\\')
			return 0;
	}
	return 1;
}

static int mag_valid_url_opt(const char *s)
{
	const unsigned char *p;
	if (!s || !*s)
		return 1; /* optional */
	if (strlen(s) > 512)
		return 0;
	if (strncmp(s, "https://", 8) != 0 && strncmp(s, "http://", 7) != 0)
		return 0;
	for (p = (const unsigned char *)s; *p; p++) {
		if (*p <= 0x20 || *p == 0x7f || *p == '"' || *p == '\'' ||
		    *p == '`' || *p == '$' || *p == ';' || *p == '|' ||
		    *p == '&' || *p == '\\' || *p == '<' || *p == '>')
			return 0;
	}
	return 1;
}

static int mag_valid_ipv4(const char *s)
{
	int parts = 0, val = 0, digits = 0;
	const unsigned char *p;
	if (!s || !*s || strlen(s) > 15)
		return 0;
	for (p = (const unsigned char *)s; ; p++) {
		if (isdigit(*p)) {
			val = val * 10 + (*p - '0');
			digits++;
			if (digits > 3 || val > 255)
				return 0;
		} else if (*p == '.' || *p == '\0') {
			if (digits == 0)
				return 0;
			parts++;
			val = 0;
			digits = 0;
			if (*p == '\0')
				break;
		} else {
			return 0;
		}
	}
	return (parts == 4);
}

static int mag_valid_decimal(const char *s, size_t maxlen)
{
	int dot = 0;
	size_t n = 0;
	const unsigned char *p;
	if (!s || !*s)
		return 0;
	for (p = (const unsigned char *)s; *p; p++, n++) {
		if (n >= maxlen)
			return 0;
		if (*p == '.') {
			if (dot++)
				return 0;
		} else if (!isdigit(*p)) {
			return 0;
		}
	}
	return 1;
}

static int mag_valid_cron_field(const char *s)
{
	const unsigned char *p;
	if (!s || !*s || strlen(s) > 64)
		return 0;
	for (p = (const unsigned char *)s; *p; p++) {
		if (!(isdigit(*p) || *p == '*' || *p == '/' || *p == ',' || *p == '-' || *p == ' '))
			return 0;
	}
	return 1;
}

static int mag_valid_config_text(const char *s, size_t maxlen)
{
	size_t n = 0;
	const unsigned char *p;
	if (!s)
		return 0;
	for (p = (const unsigned char *)s; *p; p++, n++) {
		if (n >= maxlen)
			return 0;
		if (*p < 0x20 && *p != '\n' && *p != '\r' && *p != '\t')
			return 0;
		if (*p == 0x7f)
			return 0;
	}
	return 1;
}

static int mag_valid_upload_ext(const char *fname, char *ext_out, size_t ext_sz)
{
	const char *dot;
	if (!fname || !*fname || !ext_out || ext_sz < 8)
		return 0;
	if (strlen(fname) > 6 && strcmp(fname + strlen(fname) - 7, ".tar.gz") == 0) {
		strlcpy(ext_out, "tar.gz", ext_sz);
		return 1;
	}
	dot = strrchr(fname, '.');
	if (!dot || dot[1] == '\0')
		return 0;
	if (strcmp(dot, ".ipk") == 0 || strcmp(dot, ".tgz") == 0 ||
	    strcmp(dot, ".zip") == 0 || strcmp(dot, ".gz") == 0) {
		strlcpy(ext_out, dot + 1, ext_sz);
		return 1;
	}
	return 0;
}

/* ----- URL-encoded form parsing ----- */

static int mag_hex(char c)
{
	if (c >= '0' && c <= '9') return c - '0';
	if (c >= 'a' && c <= 'f') return c - 'a' + 10;
	if (c >= 'A' && c <= 'F') return c - 'A' + 10;
	return -1;
}

static void mag_urldecode(char *dst, size_t dst_sz, const char *src, size_t src_len)
{
	size_t i = 0, o = 0;
	if (!dst || dst_sz == 0)
		return;
	while (i < src_len && o + 1 < dst_sz) {
		if (src[i] == '+') {
			dst[o++] = ' ';
			i++;
		} else if (src[i] == '%' && i + 2 < src_len) {
			int hi = mag_hex(src[i + 1]);
			int lo = mag_hex(src[i + 2]);
			if (hi >= 0 && lo >= 0) {
				dst[o++] = (char)((hi << 4) | lo);
				i += 3;
			} else {
				dst[o++] = src[i++];
			}
		} else {
			dst[o++] = src[i++];
		}
	}
	dst[o] = '\0';
}

static int mag_get_param_from(const char *buf, const char *key, char *out, size_t out_sz)
{
	size_t klen;
	const char *p, *amp, *eq;
	if (!buf || !key || !out || out_sz == 0)
		return 0;
	out[0] = '\0';
	klen = strlen(key);
	p = buf;
	while (*p) {
		amp = strchr(p, '&');
		if (!amp)
			amp = p + strlen(p);
		eq = memchr(p, '=', (size_t)(amp - p));
		if (eq && (size_t)(eq - p) == klen && strncmp(p, key, klen) == 0) {
			mag_urldecode(out, out_sz, eq + 1, (size_t)(amp - (eq + 1)));
			return 1;
		}
		if (*amp == '\0')
			break;
		p = amp + 1;
	}
	return 0;
}

static int mag_get_param(const char *key, char *out, size_t out_sz, int post_only)
{
	if (mag_has_post_body && mag_get_param_from(mag_body, key, out, out_sz))
		return 1;
	if (!post_only && mag_get_param_from(mag_query, key, out, out_sz))
		return 1;
	out[0] = '\0';
	return 0;
}

static void mag_json_error(FILE *stream, const char *msg)
{
	const unsigned char *p;
	fputs("{\"ok\":false,\"error\":\"", stream);
	for (p = (const unsigned char *)(msg ? msg : "error"); *p; p++) {
		if (*p == '"' || *p == '\\') {
			fputc('\\', stream);
			fputc(*p, stream);
		} else if (*p >= 0x20 && *p < 0x7f) {
			fputc(*p, stream);
		}
	}
	fputs("\"}\n", stream);
}

/* ----- Safe execv() runner with bounded output & optional stdin ----- */

static int mag_exec_capture(char *const argv[], const char *stdin_data, FILE *stream, int timeout_sec)
{
	int out_pipe[2] = { -1, -1 };
	int in_pipe[2] = { -1, -1 };
	pid_t pid;
	char buf[4096];
	size_t total = 0;
	int status = 0;
	int fd_null;
	time_t start_t;
	int done = 0;

	if (access(argv[0], X_OK) != 0) {
		mag_json_error(stream, "helper binary missing");
		return -1;
	}
	if (pipe(out_pipe) != 0) {
		mag_json_error(stream, "pipe failed");
		return -1;
	}
	if (stdin_data && pipe(in_pipe) != 0) {
		close(out_pipe[0]);
		close(out_pipe[1]);
		mag_json_error(stream, "stdin pipe failed");
		return -1;
	}

	pid = fork();
	if (pid < 0) {
		close(out_pipe[0]);
		close(out_pipe[1]);
		if (stdin_data) { close(in_pipe[0]); close(in_pipe[1]); }
		mag_json_error(stream, "fork failed");
		return -1;
	}
	if (pid == 0) {
		char *const envp[] = {
			"PATH=/opt/bin:/opt/sbin:/usr/sbin:/usr/bin:/sbin:/bin",
			"HOME=/tmp",
			NULL
		};
		close(out_pipe[0]);
		dup2(out_pipe[1], STDOUT_FILENO);
		close(out_pipe[1]);
		if (stdin_data) {
			close(in_pipe[1]);
			dup2(in_pipe[0], STDIN_FILENO);
			close(in_pipe[0]);
		} else {
			fd_null = open("/dev/null", O_RDONLY);
			if (fd_null >= 0) {
				dup2(fd_null, STDIN_FILENO);
				close(fd_null);
			}
		}
		fd_null = open("/dev/null", O_WRONLY);
		if (fd_null >= 0) {
			dup2(fd_null, STDERR_FILENO);
			close(fd_null);
		}
		execve(argv[0], argv, envp);
		_exit(127);
	}

	close(out_pipe[1]);
	if (stdin_data) {
		size_t slen = strlen(stdin_data);
		size_t off = 0;
		close(in_pipe[0]);
		while (off < slen) {
			ssize_t w = write(in_pipe[1], stdin_data + off, slen - off);
			if (w <= 0)
				break;
			off += (size_t)w;
		}
		close(in_pipe[1]);
	}

	if (fcntl(out_pipe[0], F_SETFL, O_NONBLOCK) == -1) {
		/* proceed blocking */
	}
	start_t = time(NULL);
	while (!done) {
		ssize_t n = read(out_pipe[0], buf, sizeof(buf));
		if (n > 0) {
			if (total < MAG_RESP_MAX) {
				size_t keep = (total + (size_t)n <= MAG_RESP_MAX)
					? (size_t)n : (MAG_RESP_MAX - total);
				fwrite(buf, 1, keep, stream);
				total += keep;
			}
		} else if (n == 0) {
			done = 1;
		} else if (errno == EAGAIN || errno == EWOULDBLOCK) {
			if ((int)(time(NULL) - start_t) >= timeout_sec) {
				kill(pid, SIGTERM);
				break;
			}
			usleep(20000);
		} else {
			break;
		}
	}
	close(out_pipe[0]);
	while (waitpid(pid, &status, WNOHANG) == 0) {
		if ((int)(time(NULL) - start_t) >= timeout_sec + 2) {
			kill(pid, SIGKILL);
			waitpid(pid, &status, 0);
			break;
		}
		usleep(20000);
	}
	if (total == 0) {
		if (WIFEXITED(status) && WEXITSTATUS(status) == 0)
			fputs("{\"ok\":true}\n", stream);
		else
			mag_json_error(stream, "command failed or timed out");
	}
	return 0;
}

/* ----- API handler ----- */

void do_magmucot_api_post(char *url, FILE *stream, int len, char *boundary)
{
	const char *q;
	int to_read;
	size_t got = 0;

	(void)boundary;
	memset(mag_body, 0, sizeof(mag_body));
	memset(mag_query, 0, sizeof(mag_query));
	mag_has_post_body = 0;

	if (len > 0) {
		mag_has_post_body = 1;
		to_read = (len > MAG_BODY_MAX) ? MAG_BODY_MAX : len;
		while ((int)got < to_read) {
			int ch = fgetc(stream);
			if (ch == EOF)
				break;
			mag_body[got++] = (char)ch;
		}
		mag_body[got] = '\0';
		while (len > (int)got) {
			if (fgetc(stream) == EOF)
				break;
			got++;
		}
	}
	q = url ? strchr(url, '?') : NULL;
	if (q && q[1])
		strlcpy(mag_query, q + 1, sizeof(mag_query));
}

void do_magmucot_api_cgi(char *url, FILE *stream)
{
	char action[48], id[32], arg1[512], arg2[512], arg3[64], arg4[64];
	char *argv[10];
	unsigned long num = 0;
	int is_post_action = 0;

	(void)url;
	memset(action, 0, sizeof(action));
	memset(id, 0, sizeof(id));
	memset(arg1, 0, sizeof(arg1));
	memset(arg2, 0, sizeof(arg2));
	memset(arg3, 0, sizeof(arg3));
	memset(arg4, 0, sizeof(arg4));
	memset(mag_payload, 0, sizeof(mag_payload));

	if (mag_has_post_body && mag_get_param_from(mag_body, "action", action, sizeof(action))) {
		is_post_action = 1;
	} else if (!mag_get_param_from(mag_query, "action", action, sizeof(action))) {
		mag_json_error(stream, "missing action");
		return;
	}

	/* ----- Read-only actions (GET or POST, auth required) ----- */
	if (strcmp(action, "status") == 0) {
		argv[0] = "/usr/sbin/magmucot-svc";
		argv[1] = "status-json";
		argv[2] = NULL;
		mag_exec_capture(argv, NULL, stream, MAG_EXEC_TIMEOUT);
		return;
	}
	if (strcmp(action, "job_status") == 0) {
		if (!mag_get_param("job_id", arg1, sizeof(arg1), 0) || !mag_valid_token(arg1, 48)) {
			mag_json_error(stream, "invalid job_id"); return;
		}
		argv[0] = "/usr/sbin/magmucot-svc";
		argv[1] = "job-status";
		argv[2] = arg1;
		argv[3] = NULL;
		mag_exec_capture(argv, NULL, stream, MAG_EXEC_TIMEOUT);
		return;
	}
	if (strcmp(action, "pkg_logs") == 0) {
		if (!mag_get_param("id", id, sizeof(id), 0) || !mag_valid_pkg_id(id)) {
			mag_json_error(stream, "invalid package id"); return;
		}
		if (!mag_get_param("lines", arg1, sizeof(arg1), 0) || !mag_valid_digits(arg1, 1, 200, &num))
			strlcpy(arg1, "100", sizeof(arg1));
		argv[0] = "/usr/sbin/magmucot-svc";
		argv[1] = "logs";
		argv[2] = id;
		argv[3] = arg1;
		argv[4] = NULL;
		mag_exec_capture(argv, NULL, stream, MAG_EXEC_TIMEOUT);
		return;
	}
	if (strcmp(action, "adguard_status") == 0 || strcmp(action, "adguard_stats") == 0 ||
	    strcmp(action, "adguard_config") == 0) {
		argv[0] = "/usr/sbin/magmucot-adguard";
		argv[1] = (strcmp(action, "adguard_status") == 0) ? "status-json" :
		          (strcmp(action, "adguard_stats") == 0) ? "stats-json" : "get-config";
		argv[2] = NULL;
		mag_exec_capture(argv, NULL, stream, MAG_EXEC_TIMEOUT);
		return;
	}
	if (strcmp(action, "threat_status") == 0 || strcmp(action, "threat_config") == 0 ||
	    strcmp(action, "threat_logs") == 0) {
		argv[0] = "/usr/sbin/magmucot-threat";
		argv[1] = (strcmp(action, "threat_status") == 0) ? "status-json" :
		          (strcmp(action, "threat_config") == 0) ? "get-config" : "logs";
		argv[2] = NULL;
		mag_exec_capture(argv, NULL, stream, MAG_EXEC_TIMEOUT);
		return;
	}
	if (strcmp(action, "speed_status") == 0 || strcmp(action, "speed_servers") == 0) {
		argv[0] = "/usr/sbin/magmucot-speedtest";
		argv[1] = (strcmp(action, "speed_status") == 0) ? "status-json" : "servers";
		argv[2] = NULL;
		mag_exec_capture(argv, NULL, stream, MAG_EXEC_TIMEOUT);
		return;
	}
	if (strcmp(action, "sync_status") == 0 || strcmp(action, "sync_logs") == 0 ||
	    strcmp(action, "sync_remotes") == 0) {
		argv[0] = "/usr/sbin/magmucot-sync";
		argv[1] = (strcmp(action, "sync_status") == 0) ? "status-json" :
		          (strcmp(action, "sync_logs") == 0) ? "logs" : "rclone-list-remotes";
		argv[2] = NULL;
		mag_exec_capture(argv, NULL, stream, MAG_EXEC_TIMEOUT);
		return;
	}
	if (strcmp(action, "notify_status") == 0 || strcmp(action, "notify_config") == 0 ||
	    strcmp(action, "notify_logs") == 0) {
		argv[0] = "/usr/sbin/magmucot-notify";
		argv[1] = (strcmp(action, "notify_status") == 0) ? "status-json" :
		          (strcmp(action, "notify_config") == 0) ? "get-config" : "logs";
		argv[2] = NULL;
		mag_exec_capture(argv, NULL, stream, MAG_EXEC_TIMEOUT);
		return;
	}
	if (strcmp(action, "stats_sysinfo") == 0 || strcmp(action, "stats_traffic") == 0 ||
	    strcmp(action, "stats_qos") == 0) {
		argv[0] = "/usr/sbin/magmucot-stats";
		argv[1] = (strcmp(action, "stats_sysinfo") == 0) ? "sysinfo-json" :
		          (strcmp(action, "stats_traffic") == 0) ? "traffic-json" : "qos-json";
		argv[2] = NULL;
		mag_exec_capture(argv, NULL, stream, MAG_EXEC_TIMEOUT);
		return;
	}
	if (strcmp(action, "stats_export") == 0) {
		if (!mag_get_param("format", arg1, sizeof(arg1), 0) ||
		    (strcmp(arg1, "json") != 0 && strcmp(arg1, "csv") != 0))
			strlcpy(arg1, "json", sizeof(arg1));
		argv[0] = "/usr/sbin/magmucot-stats";
		argv[1] = "export";
		argv[2] = arg1;
		argv[3] = NULL;
		mag_exec_capture(argv, NULL, stream, MAG_EXEC_TIMEOUT);
		return;
	}
	if (strcmp(action, "webdav_status") == 0 || strcmp(action, "webdav_volumes") == 0 ||
	    strcmp(action, "webdav_logs") == 0 || strcmp(action, "webdav_cert") == 0) {
		argv[0] = "/usr/sbin/usb-webdav";
		argv[1] = (strcmp(action, "webdav_status") == 0) ? "status-json" :
		          (strcmp(action, "webdav_volumes") == 0) ? "list-volumes" :
		          (strcmp(action, "webdav_logs") == 0) ? "logs" : "cert-info";
		argv[2] = NULL;
		mag_exec_capture(argv, NULL, stream, MAG_EXEC_TIMEOUT);
		return;
	}

	/* ----- Mutating actions (strictly require HTTP POST body + CHECK_REFERER) ----- */
	if (!is_post_action) {
		mag_json_error(stream, "POST required for mutating actions");
		return;
	}

	if (strcmp(action, "pkg_install") == 0 || strcmp(action, "pkg_update") == 0 ||
	    strcmp(action, "pkg_rollback") == 0 || strcmp(action, "pkg_remove") == 0 ||
	    strcmp(action, "pkg_start") == 0 || strcmp(action, "pkg_stop") == 0 ||
	    strcmp(action, "pkg_restart") == 0 || strcmp(action, "pkg_backup") == 0) {
		if (!mag_get_param("id", id, sizeof(id), 1) || !mag_valid_pkg_id(id)) {
			mag_json_error(stream, "invalid package id"); return;
		}
		argv[0] = "/usr/sbin/magmucot-svc";
		argv[1] = "async";
		argv[2] = (char *)(action + 4); /* strip "pkg_" */
		argv[3] = id;
		argv[4] = NULL;
		mag_exec_capture(argv, NULL, stream, MAG_EXEC_TIMEOUT);
		return;
	}
	if (strcmp(action, "pkg_install_local") == 0) {
		if (!mag_get_param("id", id, sizeof(id), 1) || !mag_valid_pkg_id(id)) {
			mag_json_error(stream, "invalid package id"); return;
		}
		if (!mag_get_param("path", arg1, sizeof(arg1), 1) ||
		    !mag_valid_safe_path(arg1, MAG_UPLOAD_DIR "/")) {
			mag_json_error(stream, "invalid upload path"); return;
		}
		argv[0] = "/usr/sbin/magmucot-svc";
		argv[1] = "async";
		argv[2] = "install-local";
		argv[3] = id;
		argv[4] = arg1;
		argv[5] = NULL;
		mag_exec_capture(argv, NULL, stream, MAG_EXEC_TIMEOUT);
		return;
	}
	if (strcmp(action, "pkg_autostart") == 0) {
		if (!mag_get_param("id", id, sizeof(id), 1) || !mag_valid_pkg_id(id)) {
			mag_json_error(stream, "invalid package id"); return;
		}
		if (!mag_get_param("value", arg1, sizeof(arg1), 1) ||
		    (strcmp(arg1, "0") != 0 && strcmp(arg1, "1") != 0)) {
			mag_json_error(stream, "invalid value"); return;
		}
		argv[0] = "/usr/sbin/magmucot-svc";
		argv[1] = "autostart";
		argv[2] = id;
		argv[3] = arg1;
		argv[4] = NULL;
		mag_exec_capture(argv, NULL, stream, MAG_EXEC_TIMEOUT);
		return;
	}
	if (strcmp(action, "pkg_restore") == 0) {
		if (!mag_get_param("id", id, sizeof(id), 1) || !mag_valid_pkg_id(id)) {
			mag_json_error(stream, "invalid package id"); return;
		}
		if (!mag_get_param("path", arg1, sizeof(arg1), 1) ||
		    !mag_valid_safe_path(arg1, "/jffs/configs/magmucot/backups/")) {
			mag_json_error(stream, "invalid backup path"); return;
		}
		argv[0] = "/usr/sbin/magmucot-svc";
		argv[1] = "restore";
		argv[2] = id;
		argv[3] = arg1;
		argv[4] = NULL;
		mag_exec_capture(argv, NULL, stream, MAG_EXEC_TIMEOUT);
		return;
	}

	if (strcmp(action, "adguard_start") == 0 || strcmp(action, "adguard_stop") == 0 ||
	    strcmp(action, "adguard_restart") == 0 || strcmp(action, "adguard_cleanup_logs") == 0) {
		argv[0] = "/usr/sbin/magmucot-adguard";
		argv[1] = (strcmp(action, "adguard_start") == 0) ? "start" :
		          (strcmp(action, "adguard_stop") == 0) ? "stop" :
		          (strcmp(action, "adguard_restart") == 0) ? "restart" : "cleanup-logs";
		argv[2] = NULL;
		mag_exec_capture(argv, NULL, stream, MAG_EXEC_TIMEOUT);
		return;
	}
	if (strcmp(action, "adguard_set_config") == 0) {
		if (!mag_get_param("config", mag_payload, sizeof(mag_payload), 1) ||
		    !mag_valid_config_text(mag_payload, MAG_BODY_MAX)) {
			mag_json_error(stream, "invalid config"); return;
		}
		argv[0] = "/usr/sbin/magmucot-adguard";
		argv[1] = "set-config";
		argv[2] = NULL;
		mag_exec_capture(argv, mag_payload, stream, MAG_EXEC_TIMEOUT);
		return;
	}

	if (strcmp(action, "threat_enable") == 0 || strcmp(action, "threat_disable") == 0 ||
	    strcmp(action, "threat_update") == 0) {
		argv[0] = "/usr/sbin/magmucot-threat";
		argv[1] = (strcmp(action, "threat_enable") == 0) ? "enable" :
		          (strcmp(action, "threat_disable") == 0) ? "disable" : "update";
		argv[2] = NULL;
		mag_exec_capture(argv, NULL, stream, MAG_EXEC_TIMEOUT);
		return;
	}
	if (strcmp(action, "threat_set_config") == 0 || strcmp(action, "threat_set_lists") == 0) {
		if (!mag_get_param("config", mag_payload, sizeof(mag_payload), 1) ||
		    !mag_valid_config_text(mag_payload, MAG_BODY_MAX)) {
			mag_json_error(stream, "invalid config"); return;
		}
		argv[0] = "/usr/sbin/magmucot-threat";
		argv[1] = (strcmp(action, "threat_set_config") == 0) ? "set-config" : "set-lists";
		argv[2] = NULL;
		mag_exec_capture(argv, mag_payload, stream, MAG_EXEC_TIMEOUT);
		return;
	}

	if (strcmp(action, "speed_run_internet") == 0) {
		if (mag_get_param("server_id", arg1, sizeof(arg1), 1) && *arg1 &&
		    !mag_valid_digits(arg1, 0, 999999UL, &num)) {
			mag_json_error(stream, "invalid server_id"); return;
		}
		if (mag_get_param("custom_url", arg2, sizeof(arg2), 1) && !mag_valid_url_opt(arg2)) {
			mag_json_error(stream, "invalid custom_url"); return;
		}
		if (!mag_get_param("duration", arg3, sizeof(arg3), 1) ||
		    !mag_valid_digits(arg3, 5, 30, &num))
			strlcpy(arg3, "10", sizeof(arg3));
		if (!mag_get_param("max_mb", arg4, sizeof(arg4), 1) ||
		    !mag_valid_digits(arg4, 0, 2048, &num))
			strlcpy(arg4, "0", sizeof(arg4));
		argv[0] = "/usr/sbin/magmucot-speedtest";
		argv[1] = "run-internet";
		argv[2] = arg1;
		argv[3] = arg2;
		argv[4] = arg3;
		argv[5] = arg4;
		argv[6] = NULL;
		mag_exec_capture(argv, NULL, stream, MAG_EXEC_TIMEOUT);
		return;
	}
	if (strcmp(action, "speed_cancel") == 0 || strcmp(action, "speed_iperf_stop") == 0) {
		argv[0] = "/usr/sbin/magmucot-speedtest";
		argv[1] = (strcmp(action, "speed_cancel") == 0) ? "cancel" : "iperf-stop";
		argv[2] = NULL;
		mag_exec_capture(argv, NULL, stream, MAG_EXEC_TIMEOUT);
		return;
	}
	if (strcmp(action, "speed_iperf_start") == 0) {
		if (!mag_get_param("port", arg1, sizeof(arg1), 1) ||
		    !mag_valid_digits(arg1, 1024, 65535, &num))
			strlcpy(arg1, "5201", sizeof(arg1));
		if (!mag_get_param("timeout", arg2, sizeof(arg2), 1) ||
		    !mag_valid_digits(arg2, 10, 300, &num))
			strlcpy(arg2, "300", sizeof(arg2));
		argv[0] = "/usr/sbin/magmucot-speedtest";
		argv[1] = "iperf-start";
		argv[2] = arg1;
		argv[3] = arg2;
		argv[4] = NULL;
		mag_exec_capture(argv, NULL, stream, MAG_EXEC_TIMEOUT);
		return;
	}
	if (strcmp(action, "speed_iperf_client") == 0) {
		if (!mag_get_param("target", arg1, sizeof(arg1), 1) || !mag_valid_ipv4(arg1)) {
			mag_json_error(stream, "invalid target IPv4"); return;
		}
		if (!mag_get_param("port", arg2, sizeof(arg2), 1) ||
		    !mag_valid_digits(arg2, 1024, 65535, &num))
			strlcpy(arg2, "5201", sizeof(arg2));
		if (!mag_get_param("duration", arg3, sizeof(arg3), 1) ||
		    !mag_valid_digits(arg3, 3, 30, &num))
			strlcpy(arg3, "10", sizeof(arg3));
		argv[0] = "/usr/sbin/magmucot-speedtest";
		argv[1] = "iperf-client";
		argv[2] = arg1;
		argv[3] = arg2;
		argv[4] = arg3;
		argv[5] = NULL;
		mag_exec_capture(argv, NULL, stream, MAG_EXEC_TIMEOUT);
		return;
	}
	if (strcmp(action, "speed_record_lan") == 0) {
		if (!mag_get_param("dl", arg1, sizeof(arg1), 1) || !mag_valid_decimal(arg1, 16) ||
		    !mag_get_param("ul", arg2, sizeof(arg2), 1) || !mag_valid_decimal(arg2, 16) ||
		    !mag_get_param("ping", arg3, sizeof(arg3), 1) || !mag_valid_decimal(arg3, 16) ||
		    !mag_get_param("jitter", arg4, sizeof(arg4), 1) || !mag_valid_decimal(arg4, 16)) {
			mag_json_error(stream, "invalid speed metrics"); return;
		}
		argv[0] = "/usr/sbin/magmucot-speedtest";
		argv[1] = "record-lan";
		argv[2] = arg1;
		argv[3] = arg2;
		argv[4] = arg3;
		argv[5] = arg4;
		argv[6] = NULL;
		mag_exec_capture(argv, NULL, stream, MAG_EXEC_TIMEOUT);
		return;
	}

	if (strcmp(action, "sync_start") == 0 || strcmp(action, "sync_stop") == 0) {
		argv[0] = "/usr/sbin/magmucot-sync";
		argv[1] = (strcmp(action, "sync_start") == 0) ? "syncthing-start" : "syncthing-stop";
		argv[2] = NULL;
		mag_exec_capture(argv, NULL, stream, MAG_EXEC_TIMEOUT);
		return;
	}
	if (strcmp(action, "sync_set_port") == 0) {
		if (!mag_get_param("port", arg1, sizeof(arg1), 1) ||
		    !mag_valid_digits(arg1, 1024, 65535, &num)) {
			mag_json_error(stream, "invalid port"); return;
		}
		argv[0] = "/usr/sbin/magmucot-sync";
		argv[1] = "syncthing-set-port";
		argv[2] = arg1;
		argv[3] = NULL;
		mag_exec_capture(argv, NULL, stream, MAG_EXEC_TIMEOUT);
		return;
	}
	if (strcmp(action, "sync_add_job") == 0) {
		if (!mag_get_param("id", id, sizeof(id), 1) || !mag_valid_token(id, 32) ||
		    !mag_get_param("source", arg1, sizeof(arg1), 1) || !mag_valid_safe_path(arg1, "/tmp/mnt/") ||
		    !mag_get_param("remote", arg2, sizeof(arg2), 1) || !mag_valid_config_text(arg2, 256) ||
		    !mag_get_param("cron", arg3, sizeof(arg3), 1) || !mag_valid_cron_field(arg3)) {
			mag_json_error(stream, "invalid sync job parameters"); return;
		}
		if (!mag_get_param("bwlimit", arg4, sizeof(arg4), 1) ||
		    !mag_valid_digits(arg4, 0, 1048576, &num))
			strlcpy(arg4, "0", sizeof(arg4));
		argv[0] = "/usr/sbin/magmucot-sync";
		argv[1] = "rclone-add-job";
		argv[2] = id;
		argv[3] = arg1;
		argv[4] = arg2;
		argv[5] = arg3;
		argv[6] = arg4;
		argv[7] = NULL;
		mag_exec_capture(argv, NULL, stream, MAG_EXEC_TIMEOUT);
		return;
	}
	if (strcmp(action, "sync_del_job") == 0 || strcmp(action, "sync_run_job") == 0) {
		if (!mag_get_param("id", id, sizeof(id), 1) || !mag_valid_token(id, 32)) {
			mag_json_error(stream, "invalid job id"); return;
		}
		argv[0] = "/usr/sbin/magmucot-sync";
		argv[1] = (strcmp(action, "sync_del_job") == 0) ? "rclone-del-job" : "rclone-run";
		argv[2] = id;
		argv[3] = NULL;
		mag_exec_capture(argv, NULL, stream, MAG_EXEC_TIMEOUT);
		return;
	}

	if (strcmp(action, "notify_set_config") == 0) {
		if (!mag_get_param("config", mag_payload, sizeof(mag_payload), 1) ||
		    !mag_valid_config_text(mag_payload, MAG_BODY_MAX)) {
			mag_json_error(stream, "invalid notify config"); return;
		}
		argv[0] = "/usr/sbin/magmucot-notify";
		argv[1] = "set-config";
		argv[2] = NULL;
		mag_exec_capture(argv, mag_payload, stream, MAG_EXEC_TIMEOUT);
		return;
	}
	if (strcmp(action, "notify_test") == 0) {
		if (!mag_get_param("channel", arg1, sizeof(arg1), 1) || !mag_valid_token(arg1, 24))
			strlcpy(arg1, "all", sizeof(arg1));
		argv[0] = "/usr/sbin/magmucot-notify";
		argv[1] = "test";
		argv[2] = arg1;
		argv[3] = NULL;
		mag_exec_capture(argv, NULL, stream, MAG_EXEC_TIMEOUT);
		return;
	}

	if (strcmp(action, "webdav_enable") == 0) {
		if (!mag_get_param("share", arg1, sizeof(arg1), 1) ||
		    !mag_valid_safe_path(arg1, "/tmp/mnt/")) {
			mag_json_error(stream, "invalid share path"); return;
		}
		if (!mag_get_param("mode", arg2, sizeof(arg2), 1) ||
		    (strcmp(arg2, "ro") != 0 && strcmp(arg2, "rw") != 0))
			strlcpy(arg2, "ro", sizeof(arg2));
		argv[0] = "/usr/sbin/usb-webdav";
		argv[1] = "enable";
		argv[2] = arg1;
		argv[3] = arg2;
		argv[4] = NULL;
		mag_exec_capture(argv, NULL, stream, MAG_EXEC_TIMEOUT);
		return;
	}
	if (strcmp(action, "webdav_disable") == 0 || strcmp(action, "webdav_start") == 0 ||
	    strcmp(action, "webdav_stop") == 0 || strcmp(action, "webdav_regen_cert") == 0) {
		argv[0] = "/usr/sbin/usb-webdav";
		argv[1] = (strcmp(action, "webdav_disable") == 0) ? "disable" :
		          (strcmp(action, "webdav_start") == 0) ? "start" :
		          (strcmp(action, "webdav_stop") == 0) ? "stop" : "regen-cert";
		argv[2] = NULL;
		mag_exec_capture(argv, NULL, stream, MAG_EXEC_TIMEOUT);
		return;
	}
	if (strcmp(action, "webdav_set_config") == 0) {
		if (!mag_get_param("port", arg1, sizeof(arg1), 1) ||
		    !mag_valid_digits(arg1, 1024, 65535, &num)) {
			mag_json_error(stream, "invalid port"); return;
		}
		argv[0] = "/usr/sbin/usb-webdav";
		argv[1] = "set-config";
		argv[2] = arg1;
		argv[3] = NULL;
		mag_exec_capture(argv, NULL, stream, MAG_EXEC_TIMEOUT);
		return;
	}
	if (strcmp(action, "webdav_add_user") == 0) {
		if (!mag_get_param("user", arg1, sizeof(arg1), 1) || !mag_valid_token(arg1, 32)) {
			mag_json_error(stream, "invalid username"); return;
		}
		if (!mag_get_param("mode", arg2, sizeof(arg2), 1) ||
		    (strcmp(arg2, "ro") != 0 && strcmp(arg2, "rw") != 0))
			strlcpy(arg2, "ro", sizeof(arg2));
		if (!mag_get_param("password", mag_payload, sizeof(mag_payload), 1) ||
		    strlen(mag_payload) < 8 || strlen(mag_payload) > 128) {
			mag_json_error(stream, "password must be 8-128 chars"); return;
		}
		argv[0] = "/usr/sbin/usb-webdav";
		argv[1] = "add-user";
		argv[2] = arg1;
		argv[3] = arg2;
		argv[4] = NULL;
		mag_exec_capture(argv, mag_payload, stream, MAG_EXEC_TIMEOUT);
		memset(mag_payload, 0, sizeof(mag_payload));
		return;
	}
	if (strcmp(action, "webdav_del_user") == 0) {
		if (!mag_get_param("user", arg1, sizeof(arg1), 1) || !mag_valid_token(arg1, 32)) {
			mag_json_error(stream, "invalid username"); return;
		}
		argv[0] = "/usr/sbin/usb-webdav";
		argv[1] = "del-user";
		argv[2] = arg1;
		argv[3] = NULL;
		mag_exec_capture(argv, NULL, stream, MAG_EXEC_TIMEOUT);
		return;
	}

	mag_json_error(stream, "unknown action");
}

/* ----- Built-in zero-USB LAN Speedtest endpoint ----- */

void do_magmucot_speed_post(char *url, FILE *stream, int len, char *boundary)
{
	char q[256], sz[32];
	const char *p;
	unsigned long v = 0;

	(void)boundary;
	mag_speed_is_upload = 0;
	mag_speed_ul_bytes = 0;
	mag_speed_ul_ms = 0;
	mag_speed_dl_size = 4UL * 1024UL * 1024UL;
	memset(mag_speed_mode, 0, sizeof(mag_speed_mode));

	q[0] = '\0';
	p = url ? strchr(url, '?') : NULL;
	if (p && p[1])
		strlcpy(q, p + 1, sizeof(q));
	mag_get_param_from(q, "mode", mag_speed_mode, sizeof(mag_speed_mode));
	if (mag_get_param_from(q, "size", sz, sizeof(sz)) &&
	    mag_valid_digits(sz, 1024, MAG_SPEED_DL_MAX, &v))
		mag_speed_dl_size = v;

	if (len > 0) {
		char sink[8192];
		struct timespec t0, t1;
		size_t got = 0;
		unsigned long rem = (unsigned long)len;
		mag_speed_is_upload = 1;
		clock_gettime(CLOCK_MONOTONIC, &t0);
		while (rem > 0) {
			size_t ask = (rem > sizeof(sink)) ? sizeof(sink) : (size_t)rem;
			size_t n = fread(sink, 1, ask, stream);
			if (n == 0)
				break;
			got += n;
			rem -= (unsigned long)n;
		}
		clock_gettime(CLOCK_MONOTONIC, &t1);
		mag_speed_ul_bytes = (unsigned long)got;
		mag_speed_ul_ms = (unsigned long)(
			(t1.tv_sec - t0.tv_sec) * 1000L +
			(t1.tv_nsec - t0.tv_nsec) / 1000000L);
	}
}

void do_magmucot_speed_cgi(char *url, FILE *stream)
{
	(void)url;
	if (mag_speed_is_upload || strcmp(mag_speed_mode, "upload") == 0) {
		fprintf(stream, "{\"ok\":true,\"mode\":\"upload\",\"bytes\":%lu,\"ms\":%lu}\n",
			mag_speed_ul_bytes, mag_speed_ul_ms);
		return;
	}
	if (strcmp(mag_speed_mode, "download") == 0) {
		unsigned char chunk[16384];
		uint32_t state = 0x6d2b79f5U;
		unsigned long i, rem;
		for (i = 0; i < sizeof(chunk); i++) {
			state ^= state << 13;
			state ^= state >> 17;
			state ^= state << 5;
			chunk[i] = (unsigned char)(state & 0xffU);
		}
		rem = mag_speed_dl_size;
		while (rem > 0) {
			size_t w = (rem > sizeof(chunk)) ? sizeof(chunk) : (size_t)rem;
			if (fwrite(chunk, 1, w, stream) != w)
				break;
			rem -= (unsigned long)w;
		}
		return;
	}
	fprintf(stream, "{\"ok\":true,\"mode\":\"ping\",\"ts\":%lu}\n", (unsigned long)time(NULL));
}

/* ----- Offline package / backup upload handler ----- */

void do_magmucot_upload_post(char *url, FILE *stream, int len, char *boundary)
{
	char line[1024], fname[128], ext[16];
	char bmarker[256];
	struct statvfs vfs;
	FILE *out = NULL;
	int in_file = 0;
	unsigned long written = 0;
	int bmlen;

	(void)url;
	mag_upload_path[0] = '\0';
	mag_upload_err[0] = '\0';
	mag_upload_bytes = 0;
	ext[0] = '\0';

	if (len <= 0 || (unsigned long)len > MAG_UPLOAD_MAX || !boundary || !*boundary || strlen(boundary) > 200) {
		strlcpy(mag_upload_err, "invalid upload size or boundary", sizeof(mag_upload_err));
		while (len > 0 && fgetc(stream) != EOF) len--;
		return;
	}
	mkdir(MAG_UPLOAD_DIR, 0700);
	/* Remove stale previous uploads so /tmp (RAM tmpfs) cannot fill up. */
	{
		DIR *d = opendir(MAG_UPLOAD_DIR);
		if (d) {
			struct dirent *de;
			char stale[256];
			while ((de = readdir(d)) != NULL) {
				if (de->d_name[0] == '.') continue;
				snprintf(stale, sizeof(stale), "%s/%s", MAG_UPLOAD_DIR, de->d_name);
				unlink(stale);
			}
			closedir(d);
		}
	}
	if (statvfs("/tmp", &vfs) != 0 ||
	    (unsigned long long)vfs.f_bavail * (unsigned long long)vfs.f_bsize <
	    (unsigned long long)len + 64ULL * 1024ULL * 1024ULL) {
		strlcpy(mag_upload_err, "insufficient /tmp RAM headroom (need upload + 64 MiB free)", sizeof(mag_upload_err));
		while (len > 0 && fgetc(stream) != EOF) len--;
		return;
	}

	snprintf(bmarker, sizeof(bmarker), "\r\n--%s", boundary);
	bmlen = (int)strlen(bmarker);

	while (len > 0 && fgets(line, (len + 1 < (int)sizeof(line)) ? (len + 1) : (int)sizeof(line), stream)) {
		len -= (int)strlen(line);
		if (strncasecmp(line, "Content-Disposition:", 20) == 0) {
			char *fn = strstr(line, "filename=\"");
			if (fn) {
				char *endq;
				fn += 10;
				endq = strchr(fn, '"');
				if (endq) {
					size_t n = (size_t)(endq - fn);
					if (n >= sizeof(fname)) n = sizeof(fname) - 1;
					memcpy(fname, fn, n);
					fname[n] = '\0';
					if (!mag_valid_upload_ext(fname, ext, sizeof(ext))) {
						strlcpy(mag_upload_err, "unsupported file extension", sizeof(mag_upload_err));
						break;
					}
					snprintf(mag_upload_path, sizeof(mag_upload_path),
						"%s/upload-%lu-%lu.%s", MAG_UPLOAD_DIR, (unsigned long)time(NULL), (unsigned long)getpid(), ext);
					in_file = 1;
				}
			}
		} else if (in_file && (strcmp(line, "\r\n") == 0 || strcmp(line, "\n") == 0)) {
			break;
		}
	}

	if (!in_file || !mag_upload_path[0]) {
		if (!mag_upload_err[0])
			strlcpy(mag_upload_err, "missing file part", sizeof(mag_upload_err));
		while (len > 0 && fgetc(stream) != EOF) len--;
		return;
	}

	out = fopen(mag_upload_path, "wb");
	if (!out) {
		strlcpy(mag_upload_err, "failed to create temp file", sizeof(mag_upload_err));
		mag_upload_path[0] = '\0';
		while (len > 0 && fgetc(stream) != EOF) len--;
		return;
	}
	chmod(mag_upload_path, 0600);

	/* Sliding tail buffer to strip trailing multipart boundary cleanly. */
	{
		unsigned char ring[512];
		int rlen = 0, ch;
		while (len > 0 && (ch = fgetc(stream)) != EOF) {
			len--;
			ring[rlen++] = (unsigned char)ch;
			if (rlen >= bmlen && memcmp(ring + (rlen - bmlen), bmarker, (size_t)bmlen) == 0) {
				if (rlen - bmlen > 0) {
					fwrite(ring, 1, (size_t)(rlen - bmlen), out);
					written += (unsigned long)(rlen - bmlen);
				}
				rlen = 0;
				break;
			}
			if (rlen >= (int)sizeof(ring)) {
				int flush_n = rlen - bmlen;
				fwrite(ring, 1, (size_t)flush_n, out);
				written += (unsigned long)flush_n;
				memmove(ring, ring + flush_n, (size_t)bmlen);
				rlen = bmlen;
			}
		}
		if (rlen > 0 && len == 0) {
			/* EOF without matching closing boundary */
			fwrite(ring, 1, (size_t)rlen, out);
			written += (unsigned long)rlen;
		}
	}
	fclose(out);
	while (len > 0 && fgetc(stream) != EOF) len--;
	mag_upload_bytes = written;
	if (written == 0) {
		unlink(mag_upload_path);
		mag_upload_path[0] = '\0';
		strlcpy(mag_upload_err, "empty upload", sizeof(mag_upload_err));
	}
}

void do_magmucot_upload_cgi(char *url, FILE *stream)
{
	(void)url;
	if (mag_upload_path[0] && !mag_upload_err[0]) {
		fprintf(stream, "{\"ok\":true,\"path\":\"%s\",\"bytes\":%lu}\n",
			mag_upload_path, mag_upload_bytes);
	} else {
		mag_json_error(stream, mag_upload_err[0] ? mag_upload_err : "upload failed");
	}
}

#endif /* RTBE58U */
