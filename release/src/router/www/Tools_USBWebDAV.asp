<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<html xmlns:v>
<head>
<meta http-equiv="X-UA-Compatible" content="IE=Edge"/>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<meta name="viewport" content="width=device-width, initial-scale=1.0" />
<meta HTTP-EQUIV="Pragma" CONTENT="no-cache">
<meta HTTP-EQUIV="Expires" CONTENT="-1">
<link rel="shortcut icon" href="images/favicon.png">
<link rel="icon" href="images/favicon.png">
<title><#Web_Title#> - USB WebDAV &amp; Sync</title>
<link rel="stylesheet" type="text/css" href="index_style.css">
<link rel="stylesheet" type="text/css" href="form_style.css">
<script type="text/javascript" src="/js/jquery.js"></script>
<script type="text/javascript" src="/state.js"></script>
<script type="text/javascript" src="/general.js"></script>
<script type="text/javascript" src="/popup.js"></script>
<script type="text/javascript" src="/help.js"></script>
<script type="text/javascript" src="/js/httpApi.js"></script>
<style>
.mg-wrap {
	--mg-surface: var(--wm-surface, #4D595D);
	--mg-surface-alt: var(--wm-surface-alt, #3F4B4F);
	--mg-text: var(--wm-text, #FFFFFF);
	--mg-muted: var(--wm-text-muted, #CCCCCC);
	--mg-border: var(--wm-border, #6b8fa3);
	--mg-accent: var(--wm-accent, #006CE1);
	--mg-warn: var(--wm-warning, #FFCC00);
	--mg-danger: var(--wm-danger, #FF6B6B);
	--mg-ok: var(--wm-ok, #5CD685);
	color: var(--mg-text);
	font-size: 13px;
	line-height: 1.45;
	box-sizing: border-box;
}
html[data-webui-variant="light"] .mg-wrap {
	--mg-warn: var(--wm-warning, #8A5A00);
	--mg-danger: var(--wm-danger, #B42318);
	--mg-ok: var(--wm-ok, #157347);
}
.mg-wrap *, .mg-wrap *::before, .mg-wrap *::after {
	box-sizing: border-box;
}
.mg-tabs {
	display: flex;
	flex-wrap: wrap;
	gap: 8px;
	margin: 10px 0 14px;
}
.mg-tab {
	padding: 8px 14px;
	border: 1px solid var(--mg-border);
	border-radius: 6px;
	background: var(--mg-surface-alt);
	color: var(--mg-text);
	cursor: pointer;
	font-size: 13px;
	font-weight: 600;
}
.mg-tab.active {
	background: var(--mg-accent);
	border-color: var(--mg-accent);
	color: var(--wm-on-accent, #FFFFFF);
}
.mg-panel { display: none; }
.mg-panel.active { display: block; }
.mg-card {
	background: var(--mg-surface);
	border: 1px solid var(--mg-border);
	border-radius: 8px;
	padding: 14px;
	margin-bottom: 12px;
}
.mg-card-alt {
	background: var(--mg-surface-alt);
	border: 1px solid var(--mg-border);
	border-radius: 8px;
	padding: 12px;
	margin-bottom: 12px;
}
.mg-card-title {
	font-size: 14px;
	font-weight: 700;
	margin: 0 0 10px;
	display: flex;
	flex-wrap: wrap;
	align-items: center;
	justify-content: space-between;
	gap: 8px;
}
.mg-banner {
	border: 1px solid var(--mg-warn);
	border-left: 4px solid var(--mg-warn);
	background: var(--mg-surface-alt);
	border-radius: 6px;
	padding: 10px 12px;
	margin-bottom: 12px;
	color: var(--mg-text);
}
.mg-banner strong { color: var(--mg-warn); }
.mg-secret-box {
	border: 1px solid var(--mg-ok);
	border-left: 4px solid var(--mg-ok);
	background: var(--mg-surface-alt);
	border-radius: 6px;
	padding: 12px;
	margin-bottom: 12px;
}
.mg-secret-row {
	display: flex;
	flex-wrap: wrap;
	align-items: center;
	gap: 8px;
	margin: 8px 0;
}
.mg-mono {
	font-family: ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, monospace;
	font-size: 12px;
	word-break: break-all;
}
.mg-code {
	display: inline-block;
	padding: 4px 8px;
	border-radius: 4px;
	background: var(--mg-surface);
	border: 1px solid var(--mg-border);
	color: var(--mg-text);
}
.mg-grid {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(170px, 1fr));
	gap: 10px;
}
.mg-stat {
	background: var(--mg-surface-alt);
	border: 1px solid var(--mg-border);
	border-radius: 6px;
	padding: 8px 10px;
}
.mg-stat-label {
	font-size: 11px;
	color: var(--mg-muted);
	margin-bottom: 4px;
}
.mg-stat-val {
	font-size: 13px;
	font-weight: 600;
	word-break: break-word;
}
.mg-badge {
	display: inline-block;
	padding: 2px 8px;
	border-radius: 999px;
	font-size: 11px;
	font-weight: 700;
	border: 1px solid currentColor;
}
.mg-ok { color: var(--mg-ok); }
.mg-warn { color: var(--mg-warn); }
.mg-danger { color: var(--mg-danger); }
.mg-muted { color: var(--mg-muted); }
.mg-form-grid {
	display: grid;
	grid-template-columns: 180px 1fr;
	gap: 8px 12px;
	align-items: center;
}
.mg-input, .mg-select {
	width: 100%;
	max-width: 360px;
	padding: 6px 8px;
	border: 1px solid var(--mg-border);
	border-radius: 4px;
	background: var(--mg-surface-alt);
	color: var(--mg-text);
	font-size: 13px;
}
.mg-input-sm { max-width: 140px; }
.mg-btn-row {
	display: flex;
	flex-wrap: wrap;
	gap: 8px;
	margin-top: 10px;
	align-items: center;
}
.mg-btn {
	padding: 6px 12px;
	border-radius: 5px;
	border: 1px solid var(--mg-border);
	background: var(--mg-surface-alt);
	color: var(--mg-text);
	cursor: pointer;
	font-size: 12px;
	font-weight: 600;
}
.mg-btn:hover { opacity: 0.9; }
.mg-btn:disabled { opacity: 0.5; cursor: not-allowed; }
.mg-btn-primary {
	background: var(--mg-accent);
	border-color: var(--mg-accent);
	color: var(--wm-on-accent, #FFFFFF);
}
.mg-btn-danger {
	border-color: var(--mg-danger);
	color: var(--mg-danger);
}
.mg-btn-sm { padding: 4px 8px; font-size: 11px; }
.mg-details {
	background: var(--mg-surface);
	border: 1px solid var(--mg-border);
	border-radius: 8px;
	margin-bottom: 12px;
	overflow: hidden;
}
.mg-details > summary {
	padding: 10px 14px;
	font-weight: 700;
	cursor: pointer;
	user-select: none;
	background: var(--mg-surface-alt);
}
.mg-details-body { padding: 12px 14px; }
.mg-table-wrap {
	width: 100%;
	overflow-x: auto;
	-webkit-overflow-scrolling: touch;
}
.mg-table {
	width: 100%;
	border-collapse: collapse;
	font-size: 12px;
}
.mg-table th, .mg-table td {
	border: 1px solid var(--mg-border);
	padding: 6px 8px;
	text-align: left;
	vertical-align: middle;
}
.mg-table th {
	background: var(--mg-surface-alt);
	color: var(--mg-text);
	font-weight: 600;
	white-space: nowrap;
}
.mg-log {
	background: var(--mg-surface-alt);
	border: 1px solid var(--mg-border);
	border-radius: 6px;
	padding: 10px;
	margin: 0;
	max-height: 240px;
	overflow: auto;
	white-space: pre-wrap;
	word-break: break-word;
	color: var(--mg-text);
}
.mg-msg {
	display: none;
	padding: 8px 12px;
	border-radius: 6px;
	margin-bottom: 10px;
	border: 1px solid var(--mg-border);
	background: var(--mg-surface-alt);
}
.mg-msg.show { display: block; }
.mg-msg.ok { border-color: var(--mg-ok); color: var(--mg-ok); }
.mg-msg.err { border-color: var(--mg-danger); color: var(--mg-danger); }
.mg-msg.warn { border-color: var(--mg-warn); color: var(--mg-warn); }
.mg-link { color: var(--mg-accent); text-decoration: underline; }
.mg-subdivider {
	border-top: 1px solid var(--mg-border);
	margin: 14px 0;
}
.mg-inline-row {
	display: flex;
	flex-wrap: wrap;
	gap: 8px;
	align-items: center;
}
.mg-inline-row .mg-input, .mg-inline-row .mg-select {
	width: auto;
	flex: 1 1 150px;
}
@media (max-width: 768px) {
	.FormTitle { width: 100% !important; }
	.mg-form-grid { grid-template-columns: 1fr; }
	.mg-input, .mg-select { max-width: 100%; }
	.mg-btn-row .mg-btn { flex: 1 1 auto; text-align: center; }
	.mg-tabs .mg-tab { flex: 1 1 45%; text-align: center; }
}
</style>
<script>
var IS_RU = ('<% nvram_get("preferred_lang"); %>' === 'RU');
var LAN_IP = '<% nvram_get("lan_ipaddr"); %>';
function tr(en, ru) { return IS_RU ? ru : en; }
function escHtml(s) {
	return String(s === null || s === undefined ? '' : s)
		.replace(/&/g, '&amp;')
		.replace(/</g, '&lt;')
		.replace(/>/g, '&gt;')
		.replace(/"/g, '&quot;')
		.replace(/'/g, '&#39;');
}
function safeHttpUrl(u) {
	var s = String(u || '').trim();
	return /^https?:\/\/[^\s"'<>`\\]+$/i.test(s) ? s : '';
}

var mgState = {
	activeTab: 'webdav',
	volumes: [],
	webdavPort: 9443,
	webdavUrl: '',
	canStartWebdav: false,
	syncPort: 8384,
	syncUrl: '',
	oneTimePass: '',
	inFlight: {},
	xhrs: {},
	runJob: null,
	runTimer: null,
	pollTimer: null,
	backoffMs: 0,
	destroyed: false
};

function applyI18n() {
	document.title = tr('USB WebDAV & File Sync', 'USB WebDAV и синхронизация');
	var nodes = document.querySelectorAll('[data-en]');
	for (var i = 0; i < nodes.length; i++) {
		var el = nodes[i];
		el.textContent = IS_RU ? el.getAttribute('data-ru') : el.getAttribute('data-en');
	}
	var phs = document.querySelectorAll('[data-ph-en]');
	for (var j = 0; j < phs.length; j++) {
		var inp = phs[j];
		inp.setAttribute('placeholder', IS_RU ? inp.getAttribute('data-ph-ru') : inp.getAttribute('data-ph-en'));
	}
}

function showMsg(targetId, kind, text) {
	var el = document.getElementById(targetId);
	if (!el) return;
	el.className = 'mg-msg show ' + (kind || 'ok');
	el.textContent = String(text || '');
}

function clearMsg(targetId) {
	var el = document.getElementById(targetId);
	if (!el) return;
	el.className = 'mg-msg';
	el.textContent = '';
}

function copyText(text, msgTargetId) {
	var val = String(text || '');
	if (!val) return;
	function fallback() {
		var ta = document.createElement('textarea');
		ta.value = val;
		ta.setAttribute('readonly', '');
		ta.style.position = 'fixed';
		ta.style.left = '-9999px';
		document.body.appendChild(ta);
		ta.select();
		var ok = false;
		try { ok = document.execCommand('copy'); } catch (e) { ok = false; }
		document.body.removeChild(ta);
		showMsg(msgTargetId, ok ? 'ok' : 'warn',
			ok ? tr('Copied to clipboard.', 'Скопировано в буфер обмена.')
			   : tr('Copy failed — please select and copy manually.', 'Не удалось скопировать — выделите и скопируйте вручную.'));
	}
	if (navigator.clipboard && navigator.clipboard.writeText) {
		navigator.clipboard.writeText(val).then(function() {
			showMsg(msgTargetId, 'ok', tr('Copied to clipboard.', 'Скопировано в буфер обмена.'));
		}, fallback);
	} else {
		fallback();
	}
}

function parseJsonSafe(raw) {
	if (typeof raw !== 'string') return raw;
	var t = raw.trim();
	if (!t) return null;
	try { return JSON.parse(t); } catch (e) { return null; }
}

function apiGet(key, params, cb) {
	if (mgState.destroyed || mgState.inFlight[key]) return;
	mgState.inFlight[key] = true;
	var xhr = $.ajax({
		url: '/magmucot_api.cgi',
		type: 'GET',
		data: params,
		cache: false,
		timeout: 15000,
		dataType: 'text'
	});
	mgState.xhrs[key] = xhr;
	xhr.done(function(raw) {
		var parsed = parseJsonSafe(raw);
		cb(null, parsed, raw);
	}).fail(function(jqXHR, textStatus) {
		if (textStatus === 'abort' || mgState.destroyed) return;
		cb(textStatus || 'request failed', null, jqXHR ? jqXHR.responseText : '');
	}).always(function() {
		delete mgState.inFlight[key];
		delete mgState.xhrs[key];
	});
}

function apiPost(key, params, cb) {
	if (mgState.destroyed || mgState.inFlight[key]) return;
	mgState.inFlight[key] = true;
	var xhr = $.ajax({
		url: '/magmucot_api.cgi',
		type: 'POST',
		data: params,
		contentType: 'application/x-www-form-urlencoded; charset=UTF-8',
		cache: false,
		timeout: 20000,
		dataType: 'text'
	});
	mgState.xhrs[key] = xhr;
	xhr.done(function(raw) {
		var parsed = parseJsonSafe(raw);
		cb(null, parsed, raw);
	}).fail(function(jqXHR, textStatus) {
		if (textStatus === 'abort' || mgState.destroyed) return;
		cb(textStatus || 'request failed', null, jqXHR ? jqXHR.responseText : '');
	}).always(function() {
		delete mgState.inFlight[key];
		delete mgState.xhrs[key];
	});
}

function switchTab(tab) {
	mgState.activeTab = tab;
	clearTimeout(mgState.pollTimer);
	mgState.backoffMs = 0;
	scheduleRunPoll();
	var tabs = document.querySelectorAll('.mg-tab');
	for (var i = 0; i < tabs.length; i++) {
		var t = tabs[i].getAttribute('data-tab');
		tabs[i].className = 'mg-tab' + (t === tab ? ' active' : '');
	}
	document.getElementById('panel_webdav').className = 'mg-panel' + (tab === 'webdav' ? ' active' : '');
	document.getElementById('panel_sync').className = 'mg-panel' + (tab === 'sync' ? ' active' : '');
	if (tab === 'webdav') {
		refreshWebdav();
	} else {
		refreshSync();
	}
}

function validSharePath(p) {
	var s = String(p || '').trim();
	if (!s || s === '/' || s.length > 255) return false;
	if (s.indexOf('..') !== -1 || s.indexOf('\\') !== -1) return false;
	if (/[\x00-\x1f\x7f]/.test(s)) return false;
	return /^\/tmp\/mnt\/[^\/]+\/[^\/]+/.test(s);
}

function buildSharePath() {
	var vol = $.trim($('#wd_volume').val() || '');
	var folder = $.trim($('#wd_folder').val() || '').replace(/^\/+|\/+$/g, '');
	if (!vol || !folder) return '';
	var full = vol.replace(/\/+$/, '') + '/' + folder;
	if (folder.indexOf('/') !== -1 || folder.indexOf('..') !== -1) {
		return '';
	}
	return full;
}

function updateSharePreview() {
	var vol = $.trim($('#wd_volume').val() || '');
	var folder = $.trim($('#wd_folder').val() || '').replace(/^\/+|\/+$/g, '');
	var preview = (vol && folder) ? (vol.replace(/\/+$/, '') + '/' + folder) : '/tmp/mnt/VOLUME/FOLDER';
	$('#wd_share_preview').text(preview);
}

function setWebdavStatusBadge(elId, isOn, onText, offText) {
	var cls = isOn ? 'mg-badge mg-ok' : 'mg-badge mg-warn';
	$('#' + elId).html('<span class="' + cls + '">' + escHtml(isOn ? onText : offText) + '</span>');
}

function allowWebdavStart(allowed) {
	mgState.canStartWebdav = allowed;
	$('#wd_start_btn').prop('disabled', !allowed);
}

function loadWebdavStatus(startMessage) {
	apiGet('wd_status', { action: 'webdav_status' }, function(err, data, raw) {
		var known = !err && data && data.ok !== false &&
			typeof data.enabled === 'boolean' && typeof data.running === 'boolean';
		allowWebdavStart(Boolean(known && data.enabled && !data.running && !mgState.inFlight.wd_action));
		if (startMessage) {
			if (known && data.enabled && data.running) showMsg('wd_msg', 'ok', startMessage);
			else showMsg('wd_msg', 'err', tr('Could not confirm WebDAV startup. Check the share and logs.', 'Запуск WebDAV не подтверждён. Проверьте общую папку и журнал.'));
		}
		if (mgState.activeTab !== 'webdav') return;
		mgState.backoffMs = (err || !data || data.ok === false) ? Math.min(Math.max(mgState.backoffMs * 2, 10000), 60000) : 0;
		schedulePoll();
		if (err) {
			showMsg('wd_msg', 'err', tr('Failed to read WebDAV status: ', 'Не удалось получить статус WebDAV: ') + err);
			return;
		}
		if (!data) {
			var lines = String(raw || '').trim().split(/\r?\n/);
			var runLine = lines[0] || '';
			var runningTxt = /^running/i.test(runLine);
			setWebdavStatusBadge('wd_running', runningTxt, tr('Running', 'Запущен'), tr('Stopped', 'Остановлен'));
			var enTxt = (lines.length > 1 && lines[1] && lines[1] !== 'disabled');
			setWebdavStatusBadge('wd_enabled', enTxt, tr('Enabled', 'Включён'), tr('Disabled', 'Отключён'));
			$('#wd_share').text(enTxt ? lines[1] : '—');
			$('#wd_mode_val').text(lines[2] || '—');
			return;
		}
		if (data.ok === false) {
			showMsg('wd_msg', 'warn', data.error || tr('WebDAV helper returned an error.', 'Сервис WebDAV вернул ошибку.'));
			return;
		}
		var isRunning = Boolean(data.running);
		var isEnabled = data.enabled === undefined ? Boolean(data.share) : data.enabled === true;
		var port = parseInt(data.port, 10);
		if (!isNaN(port) && port >= 1024 && port <= 65535) {
			mgState.webdavPort = port;
			if (!document.activeElement || document.activeElement.id !== 'wd_port_input') {
				$('#wd_port_input').val(String(port));
			}
		}
		var lanIp = data.lan_ip || LAN_IP || '';
		var url = isEnabled ? safeHttpUrl(data.url || (lanIp ? ('https://' + lanIp + ':' + mgState.webdavPort + '/') : '')) : '';
		mgState.webdavUrl = url;

		setWebdavStatusBadge('wd_running', isRunning, tr('Running', 'Запущен'), tr('Stopped', 'Остановлен'));
		setWebdavStatusBadge('wd_enabled', isEnabled, tr('Enabled', 'Включён'), tr('Disabled', 'Отключён'));
		$('#wd_port_val').text(String(mgState.webdavPort));
		$('#wd_share').text(data.share || '—');
		$('#wd_mode_val').text(data.mode ? (data.mode === 'rw' ? tr('Read/Write (rw)', 'Чтение/запись (rw)') : tr('Read-only (ro)', 'Только чтение (ro)')) : '—');
		if (url) {
			$('#wd_url_val').text(url);
			$('#wd_copy_url_btn').prop('disabled', false);
		} else {
			$('#wd_url_val').text('—');
			$('#wd_copy_url_btn').prop('disabled', true);
		}
		if (data.mode === 'ro' || data.mode === 'rw') {
			if (!document.activeElement || document.activeElement.id !== 'wd_mode_select') {
				$('#wd_mode_select').val(data.mode);
			}
		}
		renderCertInfo(data.cert || { fingerprint: data.cert_fingerprint, expires: data.cert_expires });
		if (Array.isArray(data.users)) renderWebdavUsers(data.users);
	});
}

function renderCertInfo(c) {
	if (!c) return;
	var fp = c.sha256 || c.fingerprint || c.fingerprint_sha256 || '';
	var exp = c.expires || c.not_after || c.expiry || '';
	if (fp) $('#wd_cert_fp').text(fp);
	if (exp) $('#wd_cert_exp').text(exp);
}

function loadWebdavCert() {
	apiGet('wd_cert', { action: 'webdav_cert' }, function(err, data, raw) {
		if (err) return;
		if (data && data.ok !== false) {
			renderCertInfo(data.cert || data);
		} else if (raw) {
			var fpM = String(raw).match(/Fingerprint=([0-9A-Fa-f:]+)/);
			var expM = String(raw).match(/notAfter=([^\r\n]+)/i);
			if (fpM) $('#wd_cert_fp').text(fpM[1]);
			if (expM) $('#wd_cert_exp').text($.trim(expM[1]));
		}
	});
}

function loadWebdavVolumes() {
	apiGet('wd_vols', { action: 'webdav_volumes' }, function(err, data) {
		if (err || !data || data.ok === false) return;
		var list = Array.isArray(data) ? data : (data.volumes || data.mounts || []);
		if (!Array.isArray(list)) list = [];
		mgState.volumes = list;
		var sel = $('#wd_volume');
		var prev = sel.val() || '';
		var html = '<option value="">' + escHtml(tr('— Select mounted USB volume —', '— Выберите USB-раздел —')) + '</option>';
		var folderSuggestions = [];
		for (var i = 0; i < list.length; i++) {
			var v = list[i];
			var path = '';
			var label = '';
			if (typeof v === 'string') {
				path = v;
				label = v;
			} else if (v && typeof v === 'object') {
				path = v.volume || v.path || v.mount || (v.name ? ('/tmp/mnt/' + v.name) : '');
				label = v.name ? (v.name + ' (' + path + ')') : path;
				if (v.free) label += ' — ' + v.free;
				if (Array.isArray(v.folders)) {
					for (var k = 0; k < v.folders.length; k++) {
						var fn = String(v.folders[k] || '');
						if (fn) {
							var base = fn.split('/').pop();
							if (base && folderSuggestions.indexOf(base) === -1) folderSuggestions.push(base);
						}
					}
				}
			}
			if (path && /^\/tmp\/mnt\/[^\/]+$/.test(path.replace(/\/+$/, ''))) {
				var cleanPath = path.replace(/\/+$/, '');
				html += '<option value="' + escHtml(cleanPath) + '">' + escHtml(label) + '</option>';
			}
		}
		sel.html(html);
		if (prev) sel.val(prev);
		var dlHtml = '';
		for (var j = 0; j < folderSuggestions.length; j++) {
			dlHtml += '<option value="' + escHtml(folderSuggestions[j]) + '"></option>';
		}
		$('#wd_folder_list').html(dlHtml);
		updateSharePreview();
	});
}

function loadWebdavLogs() {
	apiGet('wd_logs', { action: 'webdav_logs' }, function(err, data, raw) {
		if (err) return;
		var txt = '';
		if (data) {
			if (Array.isArray(data.logs)) txt = data.logs.join('\n');
			else if (typeof data.logs === 'string') txt = data.logs;
			else if (typeof data.output === 'string') txt = data.output;
			else if (data.ok === false) txt = data.error || '';
		} else {
			txt = String(raw || '');
		}
		$('#wd_logs').text(txt || tr('(no log entries)', '(записей журнала нет)'));
	});
}

function renderWebdavUsers(users) {
	var tbody = $('#wd_users_body');
	if (!Array.isArray(users) || users.length === 0) {
		tbody.html('<tr><td colspan="3" class="mg-muted">' + escHtml(tr('No user list returned.', 'Список пользователей недоступен.')) + '</td></tr>');
		return;
	}
	var html = '';
	for (var i = 0; i < users.length; i++) {
		var u = users[i];
		var name = '';
		var mode = 'ro';
		if (typeof u === 'string') {
			var parts = u.split(':');
			name = parts[0] || '';
			mode = parts[1] || 'ro';
		} else if (u && typeof u === 'object') {
			name = u.user || u.username || u.name || '';
			mode = u.mode || u.access || 'ro';
		}
		if (!name) continue;
		html += '<tr>' +
			'<td class="mg-mono">' + escHtml(name) + '</td>' +
			'<td>' + escHtml(mode === 'rw' ? tr('Read/Write (rw)', 'Чтение/запись (rw)') : tr('Read-only (ro)', 'Только чтение (ro)')) + '</td>' +
			'<td>' + (name === 'dav' ? escHtml(tr('Primary user', 'Основной пользователь')) :
				'<button type="button" class="mg-btn mg-btn-sm mg-btn-danger wd-del-user" data-user="' + escHtml(name) + '">' + escHtml(tr('Delete', 'Удалить')) + '</button>') + '</td>' +
			'</tr>';
	}
	tbody.html(html || '<tr><td colspan="3" class="mg-muted">' + escHtml(tr('No users configured.', 'Пользователи не настроены.')) + '</td></tr>');
}

function showOneTimePassword(user, pass) {
	mgState.oneTimePass = pass;
	$('#wd_onetime_user').text(user || 'dav');
	$('#wd_onetime_pass').text(pass);
	$('#wd_onetime_box').show();
}

function hideOneTimePassword() {
	mgState.oneTimePass = '';
	$('#wd_onetime_pass').text('');
	$('#wd_onetime_box').hide();
}

function extractPasswordFromResponse(data, raw) {
	if (data && data.password) {
		return { user: data.user || 'dav', password: String(data.password) };
	}
	var txt = String(raw || '');
	var pm = txt.match(/Password:\s*([^\r\n\s]+)/);
	var um = txt.match(/User:\s*([^\r\n\s]+)/);
	if (pm) return { user: um ? um[1] : 'dav', password: pm[1] };
	return null;
}

function onWebdavEnable() {
	clearMsg('wd_msg');
	var share = buildSharePath();
	if (!share || !validSharePath(share)) {
		showMsg('wd_msg', 'err', tr(
			'Select a mounted USB volume and enter a single folder name (no slashes or "..").',
			'Выберите USB-раздел и укажите одно имя папки (без слэшей и "..").'
		));
		return;
	}
	var mode = ($('#wd_mode_select').val() === 'rw') ? 'rw' : 'ro';
	apiPost('wd_action', { action: 'webdav_enable', share: share, mode: mode }, function(err, data, raw) {
		if (err) {
			showMsg('wd_msg', 'err', tr('Enable failed: ', 'Ошибка включения: ') + err);
			return;
		}
		if (data && data.ok === false) {
			showMsg('wd_msg', 'err', data.error || tr('Failed to enable WebDAV.', 'Не удалось включить WebDAV.'));
			return;
		}
		var cred = extractPasswordFromResponse(data, raw);
		if (cred && cred.password) {
			showOneTimePassword(cred.user, cred.password);
		}
		showMsg('wd_msg', 'ok', tr('WebDAV enabled and started.', 'WebDAV включён и запущен.'));
		refreshWebdav();
	});
}

function onWebdavSimpleAction(action, okMsg) {
	if (mgState.destroyed || mgState.inFlight.wd_action) return;
	if (action === 'webdav_start' && !mgState.canStartWebdav) {
		showMsg('wd_msg', 'warn', tr('Start requires an enabled, stopped share.', 'Для запуска выберите включённую, но остановленную папку WebDAV.'));
		return;
	}
	allowWebdavStart(false);
	clearMsg('wd_msg');
	apiPost('wd_action', { action: action }, function(err, data) {
		if (err) {
			showMsg('wd_msg', 'err', tr('Action failed: ', 'Ошибка выполнения: ') + err);
			return;
		}
		if (data && data.ok === false) {
			showMsg('wd_msg', 'err', data.error || tr('Operation failed.', 'Операция не выполнена.'));
			return;
		}
		// start_server can return success without starting. Never use a pre-action poll.
		if (mgState.xhrs.wd_status) mgState.xhrs.wd_status.abort();
		if (action === 'webdav_start') {
			loadWebdavStatus(okMsg);
			loadWebdavLogs();
			return;
		}
		if (action === 'webdav_disable') hideOneTimePassword();
		showMsg('wd_msg', 'ok', okMsg);
		refreshWebdav();
	});
}

function onWebdavSavePort() {
	clearMsg('wd_msg');
	var p = parseInt($.trim($('#wd_port_input').val()), 10);
	if (isNaN(p) || p < 1024 || p > 65535) {
		showMsg('wd_msg', 'err', tr('Port must be between 1024 and 65535.', 'Порт должен быть в диапазоне 1024–65535.'));
		return;
	}
	apiPost('wd_cfg', { action: 'webdav_set_config', port: String(p) }, function(err, data) {
		if (err || (data && data.ok === false)) {
			showMsg('wd_msg', 'err', (data && data.error) || err || tr('Failed to save port.', 'Не удалось сохранить порт.'));
			return;
		}
		showMsg('wd_msg', 'ok', tr('WebDAV port saved.', 'Порт WebDAV сохранён.'));
		loadWebdavStatus();
	});
}

function onWebdavAddUser() {
	clearMsg('wd_msg');
	var user = $.trim($('#wd_new_user').val());
	var pass = $('#wd_new_pass').val() || '';
	var mode = ($('#wd_new_mode').val() === 'rw') ? 'rw' : 'ro';
	if (user === 'dav' || !/^[A-Za-z0-9_-]{1,32}$/.test(user)) {
		showMsg('wd_msg', 'err', tr('Use 1–32 letters, digits, _ or -. The name dav is reserved.', 'Используйте 1–32 символа: латиница, цифры, _ или -. Имя dav зарезервировано.'));
		return;
	}
	if (pass.length < 8 || pass.length > 128) {
		showMsg('wd_msg', 'err', tr('Password must be 8–128 characters.', 'Пароль должен содержать от 8 до 128 символов.'));
		return;
	}
	apiPost('wd_user', { action: 'webdav_add_user', user: user, password: pass, mode: mode }, function(err, data) {
		if (err || (data && data.ok === false)) {
			showMsg('wd_msg', 'err', (data && data.error) || err || tr('Failed to add user.', 'Не удалось добавить пользователя.'));
			return;
		}
		$('#wd_new_user').val('');
		$('#wd_new_pass').val('');
		showMsg('wd_msg', 'ok', tr('User added.', 'Пользователь добавлен.'));
		loadWebdavStatus();
	});
}

function onWebdavDelUser(user) {
	if (user === 'dav' || !/^[A-Za-z0-9_-]{1,32}$/.test(user)) return;
	if (!confirm(tr('Delete WebDAV user "', 'Удалить пользователя WebDAV "') + user + '"?')) return;
	clearMsg('wd_msg');
	apiPost('wd_user', { action: 'webdav_del_user', user: user }, function(err, data) {
		if (err || (data && data.ok === false)) {
			showMsg('wd_msg', 'err', (data && data.error) || err || tr('Failed to delete user.', 'Не удалось удалить пользователя.'));
			return;
		}
		showMsg('wd_msg', 'ok', tr('User deleted.', 'Пользователь удалён.'));
		loadWebdavStatus();
	});
}

function refreshWebdav() {
	loadWebdavStatus();
	loadWebdavVolumes();
	loadWebdavCert();
	loadWebdavLogs();
}

/* ----- Syncthing & rclone ----- */

function loadSyncStatus() {
	apiGet('sync_status', { action: 'sync_status' }, function(err, data) {
		if (mgState.activeTab !== 'sync') return;
		mgState.backoffMs = (err || !data || data.ok === false) ? Math.min(Math.max(mgState.backoffMs * 2, 10000), 60000) : 0;
		schedulePoll();
		if (err) {
			showMsg('sync_msg', 'err', tr('Failed to load sync status: ', 'Не удалось получить статус синхронизации: ') + err);
			return;
		}
		if (!data || data.ok === false) {
			showMsg('sync_msg', 'warn', (data && data.error) || tr('Sync helper unavailable.', 'Сервис синхронизации недоступен.'));
			return;
		}
		var st = data.syncthing || data;
		var stInstalled = Boolean(st.installed || data.syncthing_installed);
		var stRunning = Boolean(st.running || data.syncthing_running);
		var rcInstalled = Boolean((data.rclone && data.rclone.installed) || data.rclone_installed);
		var port = parseInt(st.port || data.syncthing_port || 8384, 10);
		if (isNaN(port) || port < 1024 || port > 65535) port = 8384;
		mgState.syncPort = port;
		if (!document.activeElement || document.activeElement.id !== 'sync_port_input') {
			$('#sync_port_input').val(String(port));
		}
		var lanIp = data.lan_ip || st.lan_ip || LAN_IP || '';
		var guiUrl = safeHttpUrl(st.url || (lanIp ? ('http://' + lanIp + ':' + port + '/') : ''));
		mgState.syncUrl = guiUrl;

		setWebdavStatusBadge('st_installed', stInstalled, tr('Installed', 'Установлен'), tr('Not installed', 'Не установлен'));
		setWebdavStatusBadge('st_running', stRunning, tr('Running', 'Запущен'), tr('Stopped', 'Остановлен'));
		setWebdavStatusBadge('rc_installed', rcInstalled, tr('Installed', 'Установлен'), tr('Not installed', 'Не установлен'));
		if (guiUrl) {
			$('#st_url_wrap').html('<a class="mg-link mg-mono" href="' + escHtml(guiUrl) + '" target="_blank" rel="noopener noreferrer">' + escHtml(guiUrl) + '</a>');
		} else {
			$('#st_url_wrap').text('—');
		}
		$('#st_install_hint').toggle(!stInstalled);
		$('#rc_install_hint').toggle(!rcInstalled);
		$('#st_start_btn').prop('disabled', !stInstalled || stRunning);
		$('#st_stop_btn').prop('disabled', !stInstalled || !stRunning);

		var rc = data.rclone || {};
		renderSyncJobs(rc.jobs || data.jobs || [], rc.last_status);
		var errs = data.errors || (data.rclone && data.rclone.errors) || [];
		renderSyncErrors(errs);
	});
}

function loadSyncRemotes() {
	apiGet('sync_remotes', { action: 'sync_remotes' }, function(err, data) {
		if (err || !data || data.ok === false) return;
		var remotes = data.remotes || [];
		if (!Array.isArray(remotes)) remotes = [];
		var html = '';
		for (var i = 0; i < remotes.length; i++) {
			var r = String(remotes[i] || '').trim();
			if (r) {
				if (r.charAt(r.length - 1) !== ':') r += ':';
				html += '<option value="' + escHtml(r) + '"></option>';
			}
		}
		$('#rc_remote_list').html(html);
	});
}

function loadSyncLogs() {
	var target = $('#sync_log_target').val() || 'rclone';
	if (!/^(rclone|syncthing|errors)$/.test(target)) return;
	$('#sync_logs').text('…');
	apiGet('sync_logs_' + target, { action: 'sync_logs', target: target }, function(err, data, raw) {
		if ($('#sync_log_target').val() !== target) return;
		if (err) { $('#sync_logs').text(err); return; }
		var txt = '';
		if (data) {
			if (Array.isArray(data.logs)) txt = data.logs.join('\n');
			else if (typeof data.logs === 'string') txt = data.logs;
			else if (typeof data.output === 'string') txt = data.output;
			else if (data.ok === false) txt = data.error || '';
		} else {
			txt = String(raw || '');
		}
		$('#sync_logs').text(txt || tr('(no log entries)', '(записей журнала нет)'));
	});
}

function renderSyncJobs(jobs, last) {
	// last_status is global, not the result of every configured job.
	var summary = last && last.job_id ? last.job_id + ': ' + last.status + ' (' + last.exit_code + ') ' + (last.timestamp || '') : '—';
	$('#rc_last').text(summary);
	var tbody = $('#rc_jobs_body');
	if (!Array.isArray(jobs) || jobs.length === 0) {
		tbody.html('<tr><td colspan="7" class="mg-muted">' + escHtml(tr('No rclone jobs configured.', 'Задания rclone не настроены.')) + '</td></tr>');
		return;
	}
	var html = '';
	for (var i = 0; i < jobs.length; i++) {
		var j = jobs[i] || {};
		var id = j.id || '';
		var latest = last && last.job_id === id ? last : null;
		var statusTxt = latest ? latest.status : '—';
		var errTxt = latest && latest.error;
		var statusHtml = escHtml(statusTxt);
		if (errTxt) {
			statusHtml += '<div class="mg-danger mg-mono">' + escHtml(errTxt) + '</div>';
		}
		var bw = (j.bwlimit_kbps && String(j.bwlimit_kbps) !== '0') ? (String(j.bwlimit_kbps) + ' KB/s') : tr('Unlimited', 'Без лимита');
		html += '<tr>' +
			'<td class="mg-mono">' + escHtml(id) + '</td>' +
			'<td class="mg-mono">' + escHtml(j.source_path || '') + '</td>' +
			'<td class="mg-mono">' + escHtml(j.remote_dest || '') + '</td>' +
			'<td class="mg-mono">' + escHtml(j.schedule_cron || '') + '</td>' +
			'<td>' + escHtml(bw) + '</td>' +
			'<td>' + statusHtml + '</td>' +
			'<td><div class="mg-inline-row">' +
				'<button type="button" class="mg-btn mg-btn-sm rc-run-job" data-id="' + escHtml(id) + '">' + escHtml(tr('Run Now', 'Запустить')) + '</button>' +
				'<button type="button" class="mg-btn mg-btn-sm mg-btn-danger rc-del-job" data-id="' + escHtml(id) + '">' + escHtml(tr('Delete', 'Удалить')) + '</button>' +
			'</div></td>' +
			'</tr>';
	}
	tbody.html(html);
	setRunBusy(!!mgState.runJob || !!mgState.inFlight.sync_job);
}

function renderSyncErrors(errs) {
	if (!Array.isArray(errs) || errs.length === 0) {
		$('#sync_errors_wrap').hide();
		return;
	}
	$('#sync_errors_wrap').show();
	var lines = [];
	for (var i = 0; i < errs.length; i++) {
		lines.push(typeof errs[i] === 'string' ? errs[i] : JSON.stringify(errs[i]));
	}
	$('#sync_errors').text(lines.join('\n'));
}

function onSyncStartStop(action) {
	clearMsg('sync_msg');
	apiPost('sync_act', { action: action }, function(err, data) {
		if (err || (data && data.ok === false)) {
			showMsg('sync_msg', 'err', (data && data.error) || err || tr('Operation failed.', 'Операция не выполнена.'));
			return;
		}
		showMsg('sync_msg', 'ok', action === 'sync_start'
			? tr('Syncthing started.', 'Syncthing запущен.')
			: tr('Syncthing stopped.', 'Syncthing остановлен.'));
		loadSyncStatus();
	});
}

function onSyncSavePort() {
	clearMsg('sync_msg');
	var p = parseInt($.trim($('#sync_port_input').val()), 10);
	if (isNaN(p) || p < 1024 || p > 65535) {
		showMsg('sync_msg', 'err', tr('Port must be between 1024 and 65535.', 'Порт должен быть в диапазоне 1024–65535.'));
		return;
	}
	apiPost('sync_cfg', { action: 'sync_set_port', port: String(p) }, function(err, data) {
		if (err || (data && data.ok === false)) {
			showMsg('sync_msg', 'err', (data && data.error) || err || tr('Failed to save port.', 'Не удалось сохранить порт.'));
			return;
		}
		showMsg('sync_msg', 'ok', tr('Syncthing GUI port saved.', 'Порт GUI Syncthing сохранён.'));
		loadSyncStatus();
	});
}

function validRemote(dest) {
	if (!/^[A-Za-z0-9_.][A-Za-z0-9_.-]*:/.test(dest) || dest.length > 256 ||
		/[\x00-\x1f\x7f|;&\x60$"']/.test(dest)) return false;
	return !/(^|\/)\.\.(\/|$)/.test(dest.slice(dest.indexOf(':') + 1));
}

function onAddJob() {
	if (mgState.runJob) return;
	clearMsg('sync_msg');
	var id = $.trim($('#rc_job_id').val());
	var source = $.trim($('#rc_job_src').val());
	var remote = $.trim($('#rc_job_remote').val());
	var cron = $.trim($('#rc_job_cron').val());
	var bw = $.trim($('#rc_job_bw').val() || '0');
	if (!/^[A-Za-z0-9_-]{1,32}$/.test(id)) {
		showMsg('sync_msg', 'err', tr('Job ID must be 1–32 letters, digits, _ or -.', 'ID задания: 1–32 символа (латиница, цифры, _ или -).'));
		return;
	}
	if (!validSharePath(source)) {
		showMsg('sync_msg', 'err', tr('Source path must be under /tmp/mnt/VOLUME/FOLDER.', 'Путь источника должен начинаться с /tmp/mnt/VOLUME/FOLDER.'));
		return;
	}
	if (!validRemote(remote)) {
		showMsg('sync_msg', 'err', tr('Enter a valid remote destination (e.g. remote:bucket/path).', 'Укажите корректный удалённый путь (например, remote:bucket/path).'));
		return;
	}
	if (cron.split(/ +/).length !== 5 || !/^[0-9*\/,\- ]{1,64}$/.test(cron)) {
		showMsg('sync_msg', 'err', tr('Enter five cron fields, e.g. 0 3 * * *.', 'Укажите пять полей cron, например 0 3 * * *.'));
		return;
	}
	var bwNum = parseInt(bw, 10);
	if (!/^[0-9]+$/.test(bw) || bwNum < 0 || bwNum > 1048576) {
		showMsg('sync_msg', 'err', tr('Bandwidth limit must be 0–1048576 KB/s.', 'Лимит скорости: 0–1048576 КБ/с.'));
		return;
	}
	apiPost('sync_job', {
		action: 'sync_add_job',
		id: id,
		source: source,
		remote: remote,
		cron: cron,
		bwlimit: String(bwNum)
	}, function(err, data) {
		if (err || (data && data.ok === false)) {
			showMsg('sync_msg', 'err', (data && data.error) || err || tr('Failed to add job.', 'Не удалось добавить задание.'));
			return;
		}
		$('#rc_job_id').val('');
		$('#rc_job_src').val('');
		$('#rc_job_remote').val('');
		$('#rc_job_bw').val('0');
		showMsg('sync_msg', 'ok', tr('Backup job added.', 'Задание резервного копирования добавлено.'));
		loadSyncStatus();
	});
}

function setRunBusy(active) {
	$('.rc-run-job, .rc-del-job, #rc_add_job_btn').prop('disabled', active);
}

function scheduleRunPoll() {
	clearTimeout(mgState.runTimer);
	if (!mgState.runJob || mgState.activeTab !== 'sync' || mgState.destroyed || document.hidden) return;
	mgState.runTimer = setTimeout(function() {
		var job = mgState.runJob;
		if (!job || mgState.activeTab !== 'sync' || mgState.destroyed || document.hidden) return;
		apiGet('rc_job_status', { action: 'job_status', job_id: job.id }, function(err, d) {
			if (job !== mgState.runJob) return;
			if (err) {
				job.delay = Math.min(job.delay * 2, 30000);
				showMsg('sync_msg', 'warn', tr('Waiting for job status: ', 'Ожидание результата задания: ') + job.name);
				scheduleRunPoll();
				return;
			}
			job.delay = 3000;
			if (d && d.ok !== false && d.state === 'running') { scheduleRunPoll(); return; }
			mgState.runJob = null;
			setRunBusy(false);
			if (!d || d.ok === false || d.state !== 'ok') {
				showMsg('sync_msg', 'err', tr('Job failed: ', 'Ошибка задания: ') + job.name + ' ' + ((d && (d.error || d.log)) || ''));
			} else {
				showMsg('sync_msg', 'ok', tr('Job completed: ', 'Задание выполнено: ') + job.name);
			}
			if (mgState.activeTab === 'sync' && !document.hidden) {
				loadSyncStatus();
				loadSyncLogs();
			}
		});
	}, mgState.runJob.delay);
}

function onRunJob(id) {
	if (mgState.runJob || mgState.inFlight.sync_job || !/^[A-Za-z0-9_-]{1,32}$/.test(id)) return;
	setRunBusy(true);
	showMsg('sync_msg', 'warn', tr('Starting job: ', 'Запуск задания: ') + id);
	apiPost('sync_job', { action: 'sync_run_job_start', id: id }, function(err, data) {
		if (err || !data || data.ok !== true || !data.job_id) {
			setRunBusy(false);
			showMsg('sync_msg', 'err', (data && data.error) || err || tr('Failed to start job.', 'Не удалось запустить задание.'));
			return;
		}
		mgState.runJob = { id: data.job_id, name: id, delay: 3000 };
		showMsg('sync_msg', 'warn', tr('Job in progress: ', 'Задание выполняется: ') + id);
		scheduleRunPoll();
	});
}

function onDelJob(id) {
	if (mgState.runJob || !/^[A-Za-z0-9_-]{1,32}$/.test(id)) return;
	if (!confirm(tr('Delete rclone job "', 'Удалить задание rclone "') + id + '"?')) return;
	clearMsg('sync_msg');
	apiPost('sync_job', { action: 'sync_del_job', id: id }, function(err, data) {
		if (err || (data && data.ok === false)) {
			showMsg('sync_msg', 'err', (data && data.error) || err || tr('Failed to delete job.', 'Не удалось удалить задание.'));
			return;
		}
		showMsg('sync_msg', 'ok', tr('Job deleted.', 'Задание удалено.'));
		loadSyncStatus();
	});
}

function refreshSync() {
	loadSyncStatus();
	loadSyncRemotes();
	loadSyncLogs();
}

function schedulePoll() {
	if (mgState.pollTimer) {
		clearTimeout(mgState.pollTimer);
		mgState.pollTimer = null;
	}
	if (mgState.destroyed || document.hidden) return;
	var delay = mgState.backoffMs > 0 ? mgState.backoffMs : 10000;
	mgState.pollTimer = setTimeout(function() {
		if (mgState.destroyed || document.hidden) return;
		if (mgState.activeTab === 'webdav') {
			loadWebdavStatus();
		} else {
			loadSyncStatus();
		}
	}, delay);
}

function cleanup() {
	mgState.destroyed = true;
	allowWebdavStart(false);
	clearTimeout(mgState.runTimer);
	hideOneTimePassword();
	$('#wd_new_pass').val('');
	if (mgState.pollTimer) {
		clearTimeout(mgState.pollTimer);
		mgState.pollTimer = null;
	}
	for (var k in mgState.xhrs) {
		if (Object.prototype.hasOwnProperty.call(mgState.xhrs, k)) {
			try { mgState.xhrs[k].abort(); } catch (e) {}
		}
	}
}

function bindEvents() {
	$('.mg-tab').on('click', function() { switchTab($(this).attr('data-tab')); });
	$('#wd_volume').on('change', updateSharePreview);
	$('#wd_folder').on('input', updateSharePreview);
	$('#wd_enable_btn').on('click', onWebdavEnable);
	$('#wd_start_btn').on('click', function() { onWebdavSimpleAction('webdav_start', tr('WebDAV started.', 'WebDAV запущен.')); });
	$('#wd_stop_btn').on('click', function() { onWebdavSimpleAction('webdav_stop', tr('WebDAV stopped.', 'WebDAV остановлен.')); });
	$('#wd_disable_btn').on('click', function() {
		if (confirm(tr('Disable WebDAV and stop the server?', 'Отключить WebDAV и остановить сервер?'))) {
			onWebdavSimpleAction('webdav_disable', tr('WebDAV disabled.', 'WebDAV отключён.'));
		}
	});
	$('#wd_copy_url_btn').on('click', function() { copyText(mgState.webdavUrl, 'wd_msg'); });
	$('#wd_onetime_copy').on('click', function() { copyText(mgState.oneTimePass, 'wd_msg'); });
	$('#wd_onetime_hide').on('click', hideOneTimePassword);
	$('#wd_save_port_btn').on('click', onWebdavSavePort);
	$('#wd_regen_cert_btn').on('click', function() {
		if (confirm(tr('Regenerate the TLS certificate? Existing clients must re-trust the new fingerprint.', 'Перевыпустить TLS-сертификат? Клиентам потребуется подтвердить новый отпечаток.'))) {
			onWebdavSimpleAction('webdav_regen_cert', tr('TLS certificate regenerated.', 'TLS-сертификат перевыпущен.'));
		}
	});
	$('#wd_add_user_btn').on('click', onWebdavAddUser);
	$('#wd_refresh_btn').on('click', refreshWebdav);
	$('#wd_logs_btn').on('click', loadWebdavLogs);
	$('#wd_users_body').on('click', '.wd-del-user', function() { onWebdavDelUser($(this).attr('data-user')); });

	$('#st_start_btn').on('click', function() { onSyncStartStop('sync_start'); });
	$('#st_stop_btn').on('click', function() { onSyncStartStop('sync_stop'); });
	$('#st_save_port_btn').on('click', onSyncSavePort);
	$('#rc_cron_preset').on('change', function() {
		var v = $(this).val();
		if (v) $('#rc_job_cron').val(v);
	});
	$('#rc_add_job_btn').on('click', onAddJob);
	$('#rc_jobs_body').on('click', '.rc-run-job', function() { onRunJob($(this).attr('data-id')); });
	$('#rc_jobs_body').on('click', '.rc-del-job', function() { onDelJob($(this).attr('data-id')); });
	$('#sync_refresh_btn').on('click', refreshSync);
	$('#sync_logs_btn').on('click', loadSyncLogs);
	$('#sync_log_target').on('change', loadSyncLogs);

	document.addEventListener('visibilitychange', function() {
		if (document.hidden) {
			clearTimeout(mgState.pollTimer);
			clearTimeout(mgState.runTimer);
		} else if (!mgState.destroyed) {
			if (mgState.activeTab === 'webdav') loadWebdavStatus();
			else loadSyncStatus();
			scheduleRunPoll();
		}
	});
	window.addEventListener('pagehide', cleanup);
	window.addEventListener('pageshow', function(event) {
		if (!event.persisted) return;
		mgState.destroyed = false;
		setRunBusy(!!mgState.runJob);
		if (mgState.activeTab === 'webdav') refreshWebdav();
		else refreshSync();
		scheduleRunPoll();
	});
}

function initial() {
	show_menu();
	applyI18n();
	bindEvents();
	refreshWebdav();
}
</script>
</head>
<body onload="initial();" onunload="return unload_body();" class="bg">
<div id="TopBanner"></div>
<div id="Loading" class="popup_bg"></div>
<iframe name="hidden_frame" id="hidden_frame" src="" width="0" height="0" frameborder="0"></iframe>
<form method="post" name="form" id="ruleForm" action="/start_apply.htm" target="hidden_frame">
<input type="hidden" name="current_page" value="Tools_USBWebDAV.asp">
<input type="hidden" name="next_page" value="Tools_USBWebDAV.asp">
<input type="hidden" name="preferred_lang" id="preferred_lang" value="<% nvram_get("preferred_lang"); %>">
<table class="content" align="center" cellpadding="0" cellspacing="0">
  <tr>
    <td width="17">&nbsp;</td>
    <td valign="top" width="202">
      <div id="mainMenu"></div>
      <div id="subMenu"></div>
    </td>
    <td valign="top">
      <div id="tabMenu" class="submenuBlock"></div>
      <table width="98%" border="0" align="left" cellpadding="0" cellspacing="0">
        <tr>
          <td valign="top">
            <table width="760px" border="0" cellpadding="4" cellspacing="0" bordercolor="#6b8fa3" class="FormTitle" id="FormTitle">
              <tbody>
                <tr bgcolor="#4D595D">
                  <td valign="top">
                    <div class="mg-wrap">
                      <div>&nbsp;</div>
                      <div class="formfonttitle" data-en="USB WebDAV &amp; File Sync" data-ru="USB WebDAV и синхронизация">USB WebDAV &amp; File Sync</div>
                      <div style="margin:10px 0 10px 5px;" class="splitLine"></div>

                      <div class="mg-tabs" role="tablist">
                        <button type="button" class="mg-tab active" data-tab="webdav" data-en="HTTPS WebDAV (Dufs 0.47.0)" data-ru="HTTPS WebDAV (Dufs 0.47.0)">HTTPS WebDAV (Dufs 0.47.0)</button>
                        <button type="button" class="mg-tab" data-tab="sync" data-en="Syncthing &amp; rclone Backup" data-ru="Syncthing и резервное копирование rclone">Syncthing &amp; rclone Backup</button>
                      </div>

                      <!-- ==================== TAB 1: WEBDAV ==================== -->
                      <div id="panel_webdav" class="mg-panel active">
                        <div class="mg-banner">
                          <strong data-en="LAN-only access:" data-ru="Только из локальной сети (LAN):">LAN-only access:</strong>
                          <span data-en="Dufs 0.47.0 binds strictly to the router LAN IP. Never forward this port from WAN — use a VPN (WireGuard, AmneziaWG, Tailscale, or NetBird) for remote access." data-ru="Dufs 0.47.0 привязан только к LAN IP роутера. Никогда не пробрасывайте этот порт из WAN — используйте VPN (WireGuard, AmneziaWG, Tailscale или NetBird) для удалённого доступа.">Dufs 0.47.0 binds strictly to the router LAN IP. Never forward this port from WAN — use a VPN (WireGuard, AmneziaWG, Tailscale, or NetBird) for remote access.</span>
                        </div>

                        <div id="wd_msg" class="mg-msg" role="status" aria-live="polite"></div>

                        <div id="wd_onetime_box" class="mg-secret-box" style="display:none;">
                          <div><strong class="mg-ok" data-en="One-time generated password — save it now!" data-ru="Одноразовый пароль создан — сохраните его сейчас!">One-time generated password — save it now!</strong></div>
                          <div class="mg-secret-row">
                            <span data-en="User:" data-ru="Пользователь:">User:</span>
                            <code id="wd_onetime_user" class="mg-code mg-mono">dav</code>
                            <span data-en="Password:" data-ru="Пароль:">Password:</span>
                            <code id="wd_onetime_pass" class="mg-code mg-mono"></code>
                            <button type="button" id="wd_onetime_copy" class="mg-btn mg-btn-primary mg-btn-sm" data-en="Copy Password" data-ru="Копировать пароль">Copy Password</button>
                            <button type="button" id="wd_onetime_hide" class="mg-btn mg-btn-sm" data-en="I Saved It (Clear)" data-ru="Сохранено (скрыть)">I Saved It (Clear)</button>
                          </div>
                          <div class="mg-muted" data-en="This password will not be displayed again after closing or refreshing this page." data-ru="Этот пароль больше не будет показан после закрытия или обновления страницы.">This password will not be displayed again after closing or refreshing this page.</div>
                        </div>

                        <div class="mg-card">
                          <div class="mg-card-title">
                            <span data-en="WebDAV Status" data-ru="Состояние WebDAV">WebDAV Status</span>
                            <button type="button" id="wd_refresh_btn" class="mg-btn mg-btn-sm" data-en="Refresh" data-ru="Обновить">Refresh</button>
                          </div>
                          <div class="mg-grid">
                            <div class="mg-stat">
                              <div class="mg-stat-label" data-en="Service" data-ru="Сервис">Service</div>
                              <div class="mg-stat-val" id="wd_running">—</div>
                            </div>
                            <div class="mg-stat">
                              <div class="mg-stat-label" data-en="Configuration" data-ru="Конфигурация">Configuration</div>
                              <div class="mg-stat-val" id="wd_enabled">—</div>
                            </div>
                            <div class="mg-stat">
                              <div class="mg-stat-label" data-en="Access Mode" data-ru="Режим доступа">Access Mode</div>
                              <div class="mg-stat-val" id="wd_mode_val">—</div>
                            </div>
                            <div class="mg-stat">
                              <div class="mg-stat-label" data-en="Port" data-ru="Порт">Port</div>
                              <div class="mg-stat-val mg-mono" id="wd_port_val">9443</div>
                            </div>
                          </div>
                          <div class="mg-subdivider"></div>
                          <div class="mg-form-grid">
                            <div class="mg-muted" data-en="LAN URL" data-ru="LAN URL">LAN URL</div>
                            <div class="mg-inline-row">
                              <span id="wd_url_val" class="mg-mono">—</span>
                              <button type="button" id="wd_copy_url_btn" class="mg-btn mg-btn-sm" disabled="disabled" data-en="Copy URL" data-ru="Копировать URL">Copy URL</button>
                            </div>
                            <div class="mg-muted" data-en="Shared Folder" data-ru="Общая папка">Shared Folder</div>
                            <div id="wd_share" class="mg-mono">—</div>
                            <div class="mg-muted" data-en="TLS SHA-256" data-ru="Отпечаток TLS SHA-256">TLS SHA-256</div>
                            <div id="wd_cert_fp" class="mg-mono">—</div>
                            <div class="mg-muted" data-en="Cert Expires" data-ru="Истечение сертификата">Cert Expires</div>
                            <div id="wd_cert_exp" class="mg-mono">—</div>
                          </div>
                        </div>

                        <div class="mg-card">
                          <div class="mg-card-title" data-en="USB Folder Setup &amp; Controls" data-ru="Настройка USB-папки и управление">USB Folder Setup &amp; Controls</div>
                          <div class="mg-form-grid">
                            <label for="wd_volume" data-en="USB Volume" data-ru="USB-раздел">USB Volume</label>
                            <select id="wd_volume" class="mg-select">
                              <option value="">—</option>
                            </select>

                            <label for="wd_folder" data-en="Folder Name" data-ru="Имя папки">Folder Name</label>
                            <div>
                              <input type="text" id="wd_folder" class="mg-input" list="wd_folder_list" maxlength="128" data-ph-en="e.g. webdav-share" data-ph-ru="например, webdav-share" placeholder="e.g. webdav-share" />
                              <datalist id="wd_folder_list"></datalist>
                              <div class="mg-muted" style="margin-top:4px;">
                                <span data-en="Target path (restricted to /tmp/mnt/VOLUME/FOLDER — root / is never shared):" data-ru="Целевой путь (строго /tmp/mnt/VOLUME/FOLDER — корень / никогда не публикуется):">Target path (restricted to /tmp/mnt/VOLUME/FOLDER — root / is never shared):</span>
                                <span id="wd_share_preview" class="mg-mono">/tmp/mnt/VOLUME/FOLDER</span>
                              </div>
                            </div>

                            <label for="wd_mode_select" data-en="Access Mode" data-ru="Режим доступа">Access Mode</label>
                            <select id="wd_mode_select" class="mg-select mg-input-sm">
                              <option value="ro" data-en="Read-only (ro)" data-ru="Только чтение (ro)">Read-only (ro)</option>
                              <option value="rw" data-en="Read/Write (rw)" data-ru="Чтение/запись (rw)">Read/Write (rw)</option>
                            </select>
                          </div>
                          <div class="mg-btn-row">
                            <button type="button" id="wd_enable_btn" class="mg-btn mg-btn-primary" data-en="Enable &amp; Generate Password" data-ru="Включить и создать пароль">Enable &amp; Generate Password</button>
                            <button type="button" id="wd_start_btn" disabled="disabled" class="mg-btn" data-en="Start" data-ru="Запустить">Start</button>
                            <button type="button" id="wd_stop_btn" class="mg-btn" data-en="Stop" data-ru="Остановить">Stop</button>
                            <button type="button" id="wd_disable_btn" class="mg-btn mg-btn-danger" data-en="Disable" data-ru="Отключить">Disable</button>
                          </div>
                        </div>

                        <details class="mg-details">
                          <summary data-en="Advanced Settings, Certificate, Users &amp; Logs" data-ru="Расширенные настройки, сертификат, пользователи и журнал">Advanced Settings, Certificate, Users &amp; Logs</summary>
                          <div class="mg-details-body">
                            <div class="mg-form-grid">
                              <label for="wd_port_input" data-en="HTTPS Port (1024–65535)" data-ru="HTTPS-порт (1024–65535)">HTTPS Port (1024–65535)</label>
                              <div class="mg-inline-row">
                                <input type="number" id="wd_port_input" class="mg-input mg-input-sm" min="1024" max="65535" value="9443" />
                                <button type="button" id="wd_save_port_btn" class="mg-btn" data-en="Save Port" data-ru="Сохранить порт">Save Port</button>
                                <button type="button" id="wd_regen_cert_btn" class="mg-btn" data-en="Regenerate TLS Cert" data-ru="Перевыпустить TLS-сертификат">Regenerate TLS Cert</button>
                              </div>
                            </div>

                            <div class="mg-subdivider"></div>
                            <div style="font-weight:700;margin-bottom:8px;" data-en="Additional Users" data-ru="Дополнительные пользователи">Additional Users</div>
                            <div class="mg-inline-row" style="margin-bottom:8px;">
                              <input type="text" id="wd_new_user" class="mg-input" maxlength="32" data-ph-en="Username" data-ph-ru="Имя пользователя" placeholder="Username" />
                              <input type="password" id="wd_new_pass" class="mg-input" maxlength="128" autocomplete="new-password" data-ph-en="Password (8+ chars)" data-ph-ru="Пароль (8+ символов)" placeholder="Password (8+ chars)" />
                              <select id="wd_new_mode" class="mg-select mg-input-sm">
                                <option value="ro" data-en="ro" data-ru="ro">ro</option>
                                <option value="rw" data-en="rw" data-ru="rw">rw</option>
                              </select>
                              <button type="button" id="wd_add_user_btn" class="mg-btn mg-btn-primary" data-en="Add User" data-ru="Добавить">Add User</button>
                            </div>
                            <div class="mg-table-wrap">
                              <table class="mg-table">
                                <thead>
                                  <tr>
                                    <th data-en="Username" data-ru="Пользователь">Username</th>
                                    <th data-en="Access" data-ru="Доступ">Access</th>
                                    <th data-en="Action" data-ru="Действие">Action</th>
                                  </tr>
                                </thead>
                                <tbody id="wd_users_body">
                                  <tr><td colspan="3" class="mg-muted">—</td></tr>
                                </tbody>
                              </table>
                            </div>

                            <div class="mg-subdivider"></div>
                            <div class="mg-card-title">
                              <span data-en="WebDAV Logs" data-ru="Журнал WebDAV">WebDAV Logs</span>
                              <button type="button" id="wd_logs_btn" class="mg-btn mg-btn-sm" data-en="Refresh Logs" data-ru="Обновить журнал">Refresh Logs</button>
                            </div>
                            <pre id="wd_logs" class="mg-log mg-mono">—</pre>
                          </div>
                        </details>
                      </div>

                      <!-- ==================== TAB 2: SYNCTHING & RCLONE ==================== -->
                      <div id="panel_sync" class="mg-panel">
                        <div class="mg-banner">
                          <strong data-en="Optional USB packages:" data-ru="Опциональные USB-пакеты:">Optional USB packages:</strong>
                          <span data-en="Syncthing and rclone are installed via Service Center on a USB drive. Syncthing DB and rclone logs stay on USB/tmpfs (never on JFFS) to conserve RT-BE58U flash. Syncthing GUI binds strictly to LAN." data-ru="Syncthing и rclone устанавливаются через Центр сервисов на USB-накопитель. База данных Syncthing и журналы rclone хранятся на USB/tmpfs (не на JFFS) для экономии flash-памяти RT-BE58U. Веб-интерфейс Syncthing доступен только в LAN.">Syncthing and rclone are installed via Service Center on a USB drive. Syncthing DB and rclone logs stay on USB/tmpfs (never on JFFS) to conserve RT-BE58U flash. Syncthing GUI binds strictly to LAN.</span>
                        </div>

                        <div id="sync_msg" class="mg-msg" role="status" aria-live="polite"></div>

                        <div class="mg-card">
                          <div class="mg-card-title">
                            <span data-en="Syncthing" data-ru="Syncthing">Syncthing</span>
                            <button type="button" id="sync_refresh_btn" class="mg-btn mg-btn-sm" data-en="Refresh" data-ru="Обновить">Refresh</button>
                          </div>
                          <div class="mg-grid">
                            <div class="mg-stat">
                              <div class="mg-stat-label" data-en="Syncthing Package" data-ru="Пакет Syncthing">Syncthing Package</div>
                              <div class="mg-stat-val" id="st_installed">—</div>
                            </div>
                            <div class="mg-stat">
                              <div class="mg-stat-label" data-en="Status" data-ru="Состояние">Status</div>
                              <div class="mg-stat-val" id="st_running">—</div>
                            </div>
                            <div class="mg-stat">
                              <div class="mg-stat-label" data-en="LAN Web GUI" data-ru="LAN веб-интерфейс">LAN Web GUI</div>
                              <div class="mg-stat-val" id="st_url_wrap">—</div>
                            </div>
                            <div class="mg-stat">
                              <div class="mg-stat-label" data-en="rclone Package" data-ru="Пакет rclone">rclone Package</div>
                              <div class="mg-stat-val" id="rc_installed">—</div>
                            </div>
                          </div>
                          <div id="st_install_hint" class="mg-muted" style="margin-top:8px;display:none;">
                            <span data-en="Syncthing is not installed." data-ru="Syncthing не установлен.">Syncthing is not installed.</span>
                            <a class="mg-link" href="Tools_ServiceCenter.asp" data-en="Install via Service Center" data-ru="Установить через Центр сервисов">Install via Service Center</a>
                          </div>
                          <div id="rc_install_hint" class="mg-muted" style="margin-top:4px;display:none;">
                            <span data-en="rclone is not installed." data-ru="rclone не установлен.">rclone is not installed.</span>
                            <a class="mg-link" href="Tools_ServiceCenter.asp" data-en="Install via Service Center" data-ru="Установить через Центр сервисов">Install via Service Center</a>
                          </div>
                          <div class="mg-subdivider"></div>
                          <div class="mg-inline-row">
                            <button type="button" id="st_start_btn" class="mg-btn mg-btn-primary" data-en="Start Syncthing" data-ru="Запустить Syncthing">Start Syncthing</button>
                            <button type="button" id="st_stop_btn" class="mg-btn" data-en="Stop Syncthing" data-ru="Остановить Syncthing">Stop Syncthing</button>
                            <label for="sync_port_input" class="mg-muted" data-en="GUI Port:" data-ru="Порт GUI:">GUI Port:</label>
                            <input type="number" id="sync_port_input" class="mg-input mg-input-sm" min="1024" max="65535" value="8384" />
                            <button type="button" id="st_save_port_btn" class="mg-btn" data-en="Save Port" data-ru="Сохранить порт">Save Port</button>
                          </div>
                        </div>

                        <div class="mg-card">
                          <div class="mg-card-title" data-en="rclone Scheduled Backup Jobs" data-ru="Задания резервного копирования rclone">rclone Scheduled Backup Jobs</div>
                          <div class="mg-muted"><span data-en="Last run:" data-ru="Последний запуск:">Last run:</span> <span id="rc_last" class="mg-mono">—</span></div>
                          <div class="mg-table-wrap">
                            <table class="mg-table">
                              <thead>
                                <tr>
                                  <th data-en="ID" data-ru="ID">ID</th>
                                  <th data-en="Source" data-ru="Источник">Source</th>
                                  <th data-en="Remote" data-ru="Назначение">Remote</th>
                                  <th data-en="Cron" data-ru="Расписание">Cron</th>
                                  <th data-en="Limit" data-ru="Лимит">Limit</th>
                                  <th data-en="Last Status / Error" data-ru="Статус / ошибка">Last Status / Error</th>
                                  <th data-en="Actions" data-ru="Действия">Actions</th>
                                </tr>
                              </thead>
                              <tbody id="rc_jobs_body">
                                <tr><td colspan="7" class="mg-muted">—</td></tr>
                              </tbody>
                            </table>
                          </div>

                          <div class="mg-subdivider"></div>
                          <div style="font-weight:700;margin-bottom:8px;" data-en="Add rclone Job" data-ru="Добавить задание rclone">Add rclone Job</div>
                          <div class="mg-form-grid">
                            <label for="rc_job_id" data-en="Job ID" data-ru="ID задания">Job ID</label>
                            <input type="text" id="rc_job_id" class="mg-input mg-input-sm" maxlength="32" data-ph-en="photos_daily" data-ph-ru="photos_daily" placeholder="photos_daily" />

                            <label for="rc_job_src" data-en="Source (/tmp/mnt/...)" data-ru="Источник (/tmp/mnt/...)">Source (/tmp/mnt/...)</label>
                            <input type="text" id="rc_job_src" class="mg-input" maxlength="255" data-ph-en="/tmp/mnt/USB/Photos" data-ph-ru="/tmp/mnt/USB/Photos" placeholder="/tmp/mnt/USB/Photos" />

                            <label for="rc_job_remote" data-en="Remote Destination" data-ru="Удалённое назначение">Remote Destination</label>
                            <div>
                              <input type="text" id="rc_job_remote" class="mg-input" list="rc_remote_list" maxlength="256" data-ph-en="remote:bucket/folder" data-ph-ru="remote:bucket/folder" placeholder="remote:bucket/folder" />
                              <datalist id="rc_remote_list"></datalist>
                            </div>

                            <label for="rc_job_cron" data-en="Cron Schedule" data-ru="Расписание (cron)">Cron Schedule</label>
                            <div class="mg-inline-row">
                              <input type="text" id="rc_job_cron" class="mg-input mg-input-sm" maxlength="64" value="0 3 * * *" />
                              <select id="rc_cron_preset" class="mg-select mg-input-sm">
                                <option value="" data-en="Preset…" data-ru="Шаблон…">Preset…</option>
                                <option value="0 3 * * *" data-en="Daily 03:00" data-ru="Ежедневно 03:00">Daily 03:00</option>
                                <option value="0 */6 * * *" data-en="Every 6h" data-ru="Каждые 6 ч">Every 6h</option>
                                <option value="0 4 * * 0" data-en="Weekly Sun 04:00" data-ru="Еженедельно Вс 04:00">Weekly Sun 04:00</option>
                              </select>
                            </div>

                            <label for="rc_job_bw" data-en="Bandwidth Limit (KB/s, 0=none)" data-ru="Лимит скорости (КБ/с, 0=без лимита)">Bandwidth Limit (KB/s, 0=none)</label>
                            <input type="number" id="rc_job_bw" class="mg-input mg-input-sm" min="0" max="1048576" value="0" />
                          </div>
                          <div class="mg-btn-row">
                            <button type="button" id="rc_add_job_btn" class="mg-btn mg-btn-primary" data-en="Add Job" data-ru="Добавить задание">Add Job</button>
                          </div>
                        </div>

                        <div id="sync_errors_wrap" class="mg-card-alt" style="display:none;">
                          <div class="mg-card-title mg-danger" data-en="Recent Error History" data-ru="История последних ошибок">Recent Error History</div>
                          <pre id="sync_errors" class="mg-log mg-mono"></pre>
                        </div>

                        <div class="mg-card">
                          <div class="mg-card-title">
                            <span data-en="Sync Logs" data-ru="Журнал синхронизации">Sync Logs</span>
                            <label for="sync_log_target" data-en="Log:" data-ru="Журнал:">Log:</label>
                            <select class="mg-select" id="sync_log_target">
                              <option value="rclone">rclone</option>
                              <option value="syncthing">Syncthing</option>
                              <option value="errors" data-en="rclone errors" data-ru="Ошибки rclone">rclone errors</option>
                            </select>
                            <button type="button" id="sync_logs_btn" class="mg-btn mg-btn-sm" data-en="Refresh Logs" data-ru="Обновить журнал">Refresh Logs</button>
                          </div>
                          <pre id="sync_logs" class="mg-log mg-mono">—</pre>
                        </div>
                      </div>
                    </div>
                  </td>
                </tr>
              </tbody>
            </table>
          </td>
        </tr>
      </table>
    </td>
    <td width="10" align="center" valign="top">&nbsp;</td>
  </tr>
</table>
<div id="footer"></div>
</form>
</body>
</html>
