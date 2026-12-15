#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <syslog.h>
#include <shared.h>
#include <vpn_utils.h>
#ifdef RTCONFIG_OPENVPN
#include <openvpn_config.h>
#endif

#if defined(RTCONFIG_VPN_FUSION) || defined(RTCONFIG_TPVPN) || defined(RTCONFIG_IG_SITE2SITE) || defined(RTCONFIG_WIREGUARD)
/*******************************************************************
 * NAME: vpnc_set_basic_conf
 * AUTHOR: Andy Chiu
 * CREATE DATE: 2016/12/07
 * DESCRIPTION: set basic config dat structure
 * INPUT:  server: string. server ip. username: string. password: string.
 * OUTPUT:  basic_conf: a pointer of VPNC_BASIC_CONF
 * RETURN:  0: success, -1: fialed
 * NOTE:
 *******************************************************************/
static int
vpnc_set_basic_conf(const char *server, const char *username, const char *passwd, VPNC_BASIC_CONF *basic_conf)
{
	if (!basic_conf)
		return -1;

	memset(basic_conf, 0, sizeof(VPNC_BASIC_CONF));

	if (server)
		snprintf(basic_conf->server, sizeof(basic_conf->server), "%s", server);
	if (username)
		snprintf(basic_conf->username, sizeof(basic_conf->username), "%s", username);
	if (passwd)
		snprintf(basic_conf->password, sizeof(basic_conf->password), "%s", passwd);

	return 0;
}

#ifdef RTCONFIG_OPENVPN
static void _update_ovpn_client_enable(int unit, int enable)
{
	char buf[32] = {0};
	char *cp;
	char unit_str[4] = {0};
	int i;
	int ovpnc_enable[OVPN_CLIENT_MAX] = {0};

	nvram_safe_get_r("vpn_clientx_eas", buf, sizeof(buf));
	for( cp = strtok(buf, ","); cp != NULL; cp = strtok(NULL, ",")) {
		i = (int)strtol(cp, NULL, 0);
		if(i > OVPN_CLIENT_MAX || i <=0)
			continue;
		ovpnc_enable[i-1] = 1;
	}

	if (ovpnc_enable[unit-1] != ((enable) ? 1 : 0)) {
		ovpnc_enable[unit-1] = ((enable) ? 1 : 0);
		memset(buf, 0, sizeof(buf));
		for(i = 1; i <= OVPN_CLIENT_MAX; i++) {
			if (ovpnc_enable[i-1]) {
				snprintf(unit_str, sizeof(unit_str), "%d,", i);
				strlcat(buf, unit_str, sizeof(buf));
			}
		}
		nvram_set("vpn_clientx_eas", buf);
	}
}
#endif

/*******************************************************************
 * NAME: vpnc_load_profile
 * AUTHOR: Andy Chiu
 * CREATE DATE: 2016/12/07
 * DESCRIPTION: Parser the nvram setting and load the VPNC_PROFILE list
 * INPUT:  list: an array to store vpnc profile, list_size: size of list
 * OUTPUT:
 * RETURN:  number of profiles, -1: fialed
 * NOTE:
 *******************************************************************/
int vpnc_load_profile(VPNC_PROFILE *list, const int list_size, const int prof_ver)
{
	char *nv = NULL, *nvp = NULL, *b = NULL;
	int cnt = 0, i;
	char *desc, *proto, *server, *username, *passwd, *active, *vpnc_idx;
	char *region, *conntype;
	char *wan_idx, *caller, *tunnel;

	if (!list || list_size <= 0)
		return -1;

	// load "vpnc_clientlist" to set username, password and server ip
	nv = nvp = strdup(nvram_safe_get("vpnc_clientlist"));

	cnt = 0;
	memset(list, 0, sizeof(VPNC_PROFILE) * list_size);
	while (nv && (b = strsep(&nvp, "<")) != NULL && cnt <= list_size)
	{
		desc = proto = server = username = passwd = active = vpnc_idx = NULL;
		region = conntype = NULL;
		wan_idx = caller = tunnel = NULL;

		if (VPNC_PROFILE_VER1 == prof_ver)
		{
			// proto, server, active and vpnc_idx are mandatory
			if (vstrsep(b, ">", &desc, &proto, &server, &username, &passwd, &active, &vpnc_idx, &region, &conntype, &tunnel, &wan_idx, &caller) < 4)
				continue;

			if (!active || !vpnc_idx)
				continue;

			list[cnt].active = (int)strtol(active, NULL, 0);
			list[cnt].vpnc_idx = (int)strtol(vpnc_idx, NULL, 0);
			list[cnt].wan_idx = (wan_idx) ? (int)strtol(wan_idx, NULL, 0) : 0;
		}
		else
		{
			// proto and server are mandatory
			if (vstrsep(b, ">", &desc, &proto, &server, &username, &passwd) < 2)
				continue;
		}

		if (proto && server)
		{
			vpnc_set_basic_conf(server, username, passwd, &(list[cnt].basic));

			if (!strcmp(proto, PROTO_PPTP))
			{
				list[cnt].protocol = VPNC_PROTO_PPTP;
			}
			else if (!strcmp(proto, PROTO_L2TP))
			{
				list[cnt].protocol = VPNC_PROTO_L2TP;
			}
#ifdef RTCONFIG_OPENVPN
			else if (!strcmp(proto, PROTO_OVPN) || !strcmp(proto, PROTO_CYBERGHOST))
			{
				list[cnt].protocol = VPNC_PROTO_OVPN;
				list[cnt].config.ovpn.ovpn_idx = (int)strtol(server, NULL, 0);
				_update_ovpn_client_enable(list[cnt].config.ovpn.ovpn_idx, list[cnt].active);
			}
#endif
#ifdef RTCONFIG_WIREGUARD
			else if (!strcmp(proto, PROTO_WG) || !strcmp(proto, PROTO_SURFSHARK))
			{
				char prefix[16] = {0};
				list[cnt].protocol = VPNC_PROTO_WG;
				list[cnt].config.wg.wg_idx = (int)strtol(server, NULL, 0);
				snprintf(prefix, sizeof(prefix), "%s%d_", WG_CLIENT_NVRAM_PREFIX, list[cnt].config.wg.wg_idx);
				nvram_pf_set_int(prefix, "enable", list[cnt].active);
			}
#endif
#ifdef RTCONFIG_TPVPN
#ifdef RTCONFIG_HMA
			else if (!strcmp(proto, PROTO_HMA))
			{
				if (is_tpvpn_configured(TPVPN_HMA, region, conntype, (int)strtol(server, NULL, 0)))
				{
					list[cnt].protocol = VPNC_PROTO_OVPN;
					list[cnt].config.ovpn.ovpn_idx = (int)strtol(server, NULL, 0);
					_update_ovpn_client_enable(list[cnt].config.ovpn.ovpn_idx, list[cnt].active);
				}
				else
				{
					list[cnt].protocol = VPNC_PROTO_HMA;
					list[cnt].config.tpvpn.tpvpn_idx = (int)strtol(server, NULL, 0);
					if (region && conntype)
					{
						strlcpy(list[cnt].config.tpvpn.region, region, sizeof(list[cnt].config.tpvpn.region));
						strlcpy(list[cnt].config.tpvpn.conntype, conntype, sizeof(list[cnt].config.tpvpn.conntype));
					}
					else
						logmessage_normal("VPN", "no data for HMA\n");
				}
			}
#endif
#ifdef RTCONFIG_NORDVPN
			else if (!strcmp(proto, PROTO_NORDVPN))
			{
				if (is_tpvpn_configured(TPVPN_NORDVPN, region, conntype, (int)strtol(server, NULL, 0)))
				{
					char prefix[16] = {0};
					list[cnt].protocol = VPNC_PROTO_WG;
					list[cnt].config.wg.wg_idx = (int)strtol(server, NULL, 0);
					snprintf(prefix, sizeof(prefix), "%s%d_", WG_CLIENT_NVRAM_PREFIX, list[cnt].config.wg.wg_idx);
					nvram_pf_set_int(prefix, "enable", list[cnt].active);
				}
				else
				{
					list[cnt].protocol = VPNC_PROTO_NORDVPN;
					list[cnt].config.tpvpn.tpvpn_idx = (int)strtol(server, NULL, 0);
					if (region)
						strlcpy(list[cnt].config.tpvpn.region, region, sizeof(list[cnt].config.tpvpn.region));
					else
						logmessage_normal("VPN", "no data for NordVPN\n");
				}
			}
#endif
#endif
			else if (!strcmp(proto, PROTO_IPSec))
			{
				list[cnt].protocol = VPNC_PROTO_IPSEC;
				list[cnt].config.ipsec.prof_idx = (int)strtol(server, NULL, 0);
			}
			++cnt;
		}
	}
	SAFE_FREE(nv);

	// load "vpnc_pptp_options_x_list" to set pptp option
	nv = nvp = strdup(nvram_safe_get("vpnc_pptp_options_x_list"));
	i = 0;
	while (nv && (b = strsep(&nvp, "<")) != NULL && i <= cnt)
	{

		if (i > 0 && VPNC_PROTO_PPTP == list[i - 1].protocol)
		{
			if (!strcmp(b, "auto"))
				list[i - 1].config.pptp.option = VPNC_PPTP_OPT_AUTO;
			else if (!strcmp(b, "-mppc"))
				list[i - 1].config.pptp.option = VPNC_PPTP_OPT_MPPC;
			else if (!strcmp(b, "+mppe-40"))
				list[i - 1].config.pptp.option = VPNC_PPTP_OPT_MPPE40;
			else if (!strcmp(b, "+mppe-56"))
				list[i - 1].config.pptp.option = VPNC_PPTP_OPT_MPPE56;
			else if (!strcmp(b, "+mppe-128"))
				list[i - 1].config.pptp.option = VPNC_PPTP_OPT_MPPE128;
			else
				list[i - 1].config.pptp.option = VPNC_PPTP_OPT_UNDEF;
		}
		++i;
	}
	SAFE_FREE(nv);
	if (i != cnt + 1)
		_dprintf("[%s]the numbers of vpnc_clientlist(%d) and vpnc_pptp_options_x_list(%d) are different!\n", __FUNCTION__, cnt, i);

	return cnt;
}

int _get_new_vpnc_index(void)
{
	VPNC_PROFILE prof[MAX_VPNC_PROFILE];
	unsigned char idx_array[MAX_VPNC_PROFILE] ;
	int prof_cnt = 0, i;

	prof_cnt = vpnc_load_profile(prof, MAX_VPNC_PROFILE, VPNC_LOAD_CLIENT_LIST);

	memset(idx_array, 0, sizeof(idx_array));

	for(i = 0; i < prof_cnt; ++i)
	{
		if((prof[i].vpnc_idx - VPNC_UNIT_BASIC) >= MAX_VPNC_PROFILE || 
			(prof[i].vpnc_idx - VPNC_UNIT_BASIC) < 0)
			continue;
		idx_array[prof[i].vpnc_idx - VPNC_UNIT_BASIC] = 1;
	}

	for(i = 0; i < MAX_VPNC_PROFILE; ++i)
	{
		if(!idx_array[i])
			return i + VPNC_UNIT_BASIC;
	}
	return 0;
}
#endif

#ifdef RTCONFIG_TPVPN
int is_tpvpn_configured(int provider, const char* region, const char* conntype, int unit)
{
	char prefix[16] = {0};

	if (!region || !conntype) return 0;

	switch (provider)
	{
		case TPVPN_HMA:
			snprintf(prefix, sizeof(prefix), "vpn_client%d_", unit);
			if (!strcmp(nvram_pf_safe_get(prefix, "tp"), TPVPN_PSZ_HMA)
			 && !strcmp(nvram_pf_safe_get(prefix, "tp_region"), region)
			 && !strcmp(nvram_pf_safe_get(prefix, "tp_proto"), conntype)
			)
				return 1;
			break;
		case TPVPN_NORDVPN:
			snprintf(prefix, sizeof(prefix), "wgc%d_", unit);
			if (!strcmp(nvram_pf_safe_get(prefix, "tp"), TPVPN_PSZ_NORDVPN)
			 && !strcmp(nvram_pf_safe_get(prefix, "tp_region"), region)
			)
				return 1;
			break;
	}
	return 0;
}
#endif

#if defined(RTCONFIG_VPN_FUSION) || defined(RTCONFIG_WIREGUARD) || defined(RTCONFIG_NORDVPN)
/* Native clients have one peer. Keep every value local until we know
 * the complete file can be imported without dropping AWG settings. */
static int wg_add_value(char *dst, size_t size, const char *value)
{
	if (*dst && strlcat(dst, ",", size) >= size)
		return -1;
	return strlcat(dst, value, size) >= size ? -1 : 0;
}

static int wg_valid_import_key(const char *value)
{
	return strlen(value) == 44 && value[43] == '=' &&
		strspn(value, "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/") == 43;
}

static int wg_addon_key(const char *key)
{
	static const char *const keys[] = {
		"Jc", "Jmin", "Jmax", "S1", "S2", "S3", "S4",
		"H1", "H2", "H3", "H4", "I1", "I2", "I3", "I4", "I5",
		"HeaderProtectionKey", "ContentPaddingAddition", "RekeyAfterTime",
		"RekeyTimeout", "RejectAfterTime", "KeepaliveTimeout",
		"MaxHandshakeAttempts", "RandomTrailers", "DisableCookies", NULL
	};
	int i;

	for (i = 0; keys[i]; i++)
		if (!strcasecmp(key, keys[i]))
			return 1;
	return 0;
}

int read_wgc_config_file(const char* file_path, int wgc_unit)
{
	char prefix[8], buf[4160];
	char addr[64] = "", dns[128] = "", aips[4096] = "";
	char priv[64] = "", pub[64] = "", psk[64] = "", ep[64] = "";
	char port[6] = "", alive[6] = "", mtu[5] = "";
	char *key, *val, *p, *q;
	int section = 0, peer = 0, ret = -1;
	FILE *fp;

	if (!file_path || wgc_unit < 1 || wgc_unit > WG_CLIENT_MAX)
		return -1;
	fp = fopen(file_path, "r");
	if (!fp)
		return -1;

	while (fgets(buf, sizeof(buf), fp)) {
		if (!strchr(buf, '\n') && !feof(fp)) {
			ret = WGC_IMPORT_TOO_LONG;
			goto out;
		}
		buf[strcspn(buf, "#\r\n")] = '\0';
		key = buf;
		if (!strncmp(key, "\xef\xbb\xbf", 3))
			key += 3;
		key += strspn(key, " \t");
		p = key + strlen(key);
		while (p > key && (p[-1] == ' ' || p[-1] == '\t'))
			*--p = '\0';
		if (!*key)
			continue;
		if (!strcasecmp(key, "[Interface]")) {
			if (section)
				goto out;
			section = 1;
			continue;
		}
		if (!strcasecmp(key, "[Peer]")) {
			if (peer++) {
				ret = WGC_IMPORT_PEERS;
				goto out;
			}
			if (section != 1)
				goto out;
			section = 2;
			continue;
		}
		val = strchr(key, '=');
		if (!val)
			goto out;
		p = val;
		*val++ = '\0';
		while (p > key && (p[-1] == ' ' || p[-1] == '\t'))
			*--p = '\0';
		if (wg_addon_key(key) ||
		    (!strcasecmp(key, "PersistentKeepalive") && strchr(val, '-'))) {
			ret = WGC_IMPORT_ADDON;
			goto out;
		}
		for (p = q = val; *p; p++)
			if (*p != ' ' && *p != '\t')
				*q++ = *p;
		*q = '\0';
		if (!*val)
			continue;

		if (section == 1) {
			if (!strcasecmp(key, "PrivateKey")) {
				if (strlcpy(priv, val, sizeof(priv)) >= sizeof(priv))
					goto too_long;
			} else if (!strcasecmp(key, "Address")) {
				if (wg_add_value(addr, sizeof(addr), val))
					goto too_long;
			} else if (!strcasecmp(key, "DNS")) {
				if (wg_add_value(dns, sizeof(dns), val))
					goto too_long;
			} else if (!strcasecmp(key, "MTU")) {
				if (strlcpy(mtu, val, sizeof(mtu)) >= sizeof(mtu))
					goto too_long;
			}
		} else if (section == 2) {
			if (!strcasecmp(key, "PublicKey")) {
				if (strlcpy(pub, val, sizeof(pub)) >= sizeof(pub))
					goto too_long;
			} else if (!strcasecmp(key, "PresharedKey")) {
				if (strlcpy(psk, val, sizeof(psk)) >= sizeof(psk))
					goto too_long;
			} else if (!strcasecmp(key, "AllowedIPs")) {
				if (wg_add_value(aips, sizeof(aips), val))
					goto too_long;
			} else if (!strcasecmp(key, "PersistentKeepalive")) {
				if (!strcasecmp(val, "off"))
					val = "0";
				if (strlcpy(alive, val, sizeof(alive)) >= sizeof(alive))
					goto too_long;
			} else if (!strcasecmp(key, "Endpoint")) {
				p = strrchr(val, ':');
				if (!p || p == val || !p[1])
					goto out;
				*p = '\0';
				if (*val == '[') {
					if (p[-1] != ']')
						goto out;
					val++;
					p[-1] = '\0';
				}
				if (strlcpy(ep, val, sizeof(ep)) >= sizeof(ep) ||
				    strlcpy(port, p + 1, sizeof(port)) >= sizeof(port))
					goto too_long;
				if (strspn(port, "0123456789") != strlen(port) ||
				    atoi(port) < 1 || atoi(port) > 65535)
					goto out;
			}
		}
	}
	if (ferror(fp) || !wg_valid_import_key(priv) || !wg_valid_import_key(pub) ||
	    (*psk && !wg_valid_import_key(psk)) || !*addr || !*aips || !*ep)
		goto out;
	if (strspn(mtu, "0123456789") != strlen(mtu) ||
	    strspn(alive, "0123456789") != strlen(alive) || atoi(alive) > 65535)
		goto out;

	snprintf(prefix, sizeof(prefix), "%s%d_", WG_CLIENT_NVRAM_PREFIX, wgc_unit);
	nvram_pf_restore_default("wgc_", prefix);
	nvram_pf_set(prefix, "priv", priv);
	nvram_pf_set(prefix, "ppub", pub);
	nvram_pf_set(prefix, "addr", addr);
	nvram_pf_set(prefix, "aips", aips);
	nvram_pf_set(prefix, "ep_addr", ep);
	nvram_pf_set(prefix, "ep_port", port);
	if (*psk)
		nvram_pf_set(prefix, "psk", psk);
	if (*dns)
		nvram_pf_set(prefix, "dns", dns);
	if (*mtu)
		nvram_pf_set(prefix, "mtu", mtu);
	if (*alive)
		nvram_pf_set(prefix, "alive", alive);
	ret = 0;
	goto out;
too_long:
	ret = WGC_IMPORT_TOO_LONG;
out:
	fclose(fp);
	return ret;
}

#define WG_DIR_CONF    "/etc/wg"
int is_wgc_connected(int unit)
{
	char ifname[8] = {0};
	char buf[512] = {0};
	char filename[32] = {0};

	snprintf(ifname, sizeof(ifname), "%s%d", WG_CLIENT_IF_PREFIX, unit);
	snprintf(filename, sizeof(filename), "%s/%s_status", WG_DIR_CONF, ifname);
	snprintf(buf, sizeof(buf), "mkdir -m 0700 -p %s && wg show %s |grep handshake > %s 2>&1", WG_DIR_CONF, ifname, filename);
	system(buf);

	memset(buf, 0 , sizeof(buf));
	if (f_read_string(filename, buf, sizeof(buf)) > 0) {
		char *p = strstr(buf, "sec:");
		unsigned long long t = (p) ? strtoull (p + 4, NULL, 0) : 999;
		if (strstr(buf, "Now"))
			return 1;
		else if (t <= 180)
			return 1;
		else
			return 0;
	}
	else
		return 0;
}
#endif


// Imported from rc/wireguard.c, for use in libovpn
#ifdef RTCONFIG_WIREGUARD

#ifdef RTCONFIG_HND_ROUTER
#define BLOG_SKIP_PORT "/proc/blog/skip_wireguard_port"
#define BLOG_SKIP_NET "/proc/blog/skip_wireguard_network"
#define WG_NAME_SKIP_NET "hndnet"
#endif


#if (defined(RTCONFIG_HND_ROUTER_AX_6756) || defined(RTCONFIG_BCM_502L07P2) || defined(RTCONFIG_HND_ROUTER_AX_675X) || defined(RTCONFIG_HND_ROUTER_BE_4916)) \
 && !defined(WIFI7_SDK_20250506) && !defined(RTCONFIG_WIFI8)
int _wg_check_same_port(wg_type_t type, int unit, int port)
{
	int i;
	char prefix[16] = {0};

	for (i = 1; i <= WG_SERVER_MAX; i++) {
		if (type == WG_TYPE_SERVER && unit == i)
			continue;
		snprintf(prefix, sizeof(prefix), "%s%d_", WG_SERVER_NVRAM_PREFIX, i);
		if (nvram_pf_get_int(prefix, "enable") && port == nvram_pf_get_int(prefix, "port"))
			return 1;
	}
	for (i = 1; i <= WG_CLIENT_MAX; i++) {
		if (type == WG_TYPE_CLIENT && unit == i)
			continue;
		snprintf(prefix, sizeof(prefix), "%s%d_", WG_CLIENT_NVRAM_PREFIX, i);
		if (nvram_pf_get_int(prefix, "enable") && port == nvram_pf_get_int(prefix, "ep_port"))
			return 1;
	}
	return 0;
}

void hnd_skip_wg_port(int add, int port, wg_port_t type)
{
	char buf[64] = {0};
	char *ctrl = (add) ? "add" : "del";
	char *port_type[] = {"dport", "sport", "either"};

	snprintf(buf, sizeof(buf), "%s %d %s", ctrl, port, port_type[type]);
	f_write_string(BLOG_SKIP_PORT, buf, 0, 0);
}

void hnd_skip_wg_network(int add, const char* net)
{
	char buf[64] = {0};
	char *ctrl = (add) ? "add" : "del";
	int ret;

	if (!net || !*net)
		return;

	if (strchr(net, '/'))
		snprintf(buf, sizeof(buf), "%s %s", ctrl, net);
	else {
		ret = is_valid_ip(net);
		if (ret > 1)
			snprintf(buf, sizeof(buf), "%s %s/128", ctrl, net);
		else if (ret > 0)
			snprintf(buf, sizeof(buf), "%s %s/32", ctrl, net);
	}
	_dprintf("[%s] > %s\n", buf, BLOG_SKIP_NET);
	f_write_string(BLOG_SKIP_NET, buf, 0, 0);
}

void hnd_skip_wg_all_lan(int add)
{
	char path[128] = {0};
	char buf[512] = {0};
	char net[64] = {0}, *next = NULL;

	snprintf(path, sizeof(path), "%s/all_%s", WG_DIR_CONF, WG_NAME_SKIP_NET);

	f_read_string(path, buf, sizeof(buf));
	foreach_44(net, buf, next) {
		hnd_skip_wg_network(0, net);
	}
	unlink(path);

	if (add) {
		get_network_addr_by_ip_prefix(nvram_safe_get("lan_ipaddr"), nvram_safe_get("lan_netmask"), buf, sizeof(buf));
		hnd_skip_wg_network(add, buf);
		f_write_string(path, buf, 0, 0);

#if 0//RTCONFIG_IPV6
		int v6_service = get_ipv6_service();
		int dhcp_pd = nvram_get_int(ipv6_nvname("ipv6_dhcp_pd"));
		if ((v6_service == IPV6_NATIVE_DHCP && dhcp_pd)
		 || v6_service == IPV6_6IN4 || v6_service == IPV6_MANUAL) {
			snprintf(buf, sizeof(buf), ",%s/%d", nvram_safe_get(ipv6_nvname("ipv6_prefix")), nvram_get_int(ipv6_nvname("ipv6_prefix_length")));
			f_write_string(path, buf, FW_APPEND, 0);
		}
#endif
	}
}
#endif
#endif

#ifdef RTCONFIG_WIREGUARD
extern struct nvram_tuple router_defaults[];

void reset_wgc_setting(int unit){
	struct nvram_tuple *t;
	char varname[32];
	char *cur;

	logmessage("wireguard","Resetting VPN client %d to default settings", unit);

	// Reset vars
	for (t = router_defaults; t->name; t++) {
		if (strncmp(t->name, "wgc_", 4)==0)
		{
			snprintf(varname, sizeof (varname), "wgc%d_%s", unit, t->name+4);
			nvram_unset(varname);
		}
	}
	nvram_commit();
}
#endif

