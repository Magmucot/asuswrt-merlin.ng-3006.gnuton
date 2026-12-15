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
<title><#Web_Title#> - Threat Guard</title>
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
.mg-wrap *, .mg-wrap *::before, .mg-wrap *::after { box-sizing: border-box; }
.mg-card {
	background: var(--mg-surface);
	border: 1px solid var(--mg-border);
	border-radius: 8px;
	padding: 14px;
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
}
.mg-banner strong { color: var(--mg-warn); }
.mg-banner-danger {
	border-color: var(--mg-danger);
	border-left-color: var(--mg-danger);
}
.mg-banner-danger strong { color: var(--mg-danger); }
.mg-grid {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
	gap: 10px;
}
.mg-stat {
	background: var(--mg-surface-alt);
	border: 1px solid var(--mg-border);
	border-radius: 6px;
	padding: 8px 10px;
}
.mg-stat-label { font-size: 11px; color: var(--mg-muted); margin-bottom: 4px; }
.mg-stat-val { font-size: 13px; font-weight: 600; word-break: break-word; }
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
.mg-mono {
	font-family: ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, monospace;
	font-size: 12px;
}
.mg-form-grid {
	display: grid;
	grid-template-columns: 200px 1fr;
	gap: 8px 12px;
	align-items: center;
}
.mg-input, .mg-select, .mg-textarea {
	width: 100%;
	padding: 6px 8px;
	border: 1px solid var(--mg-border);
	border-radius: 4px;
	background: var(--mg-surface-alt);
	color: var(--mg-text);
	font-size: 13px;
}
.mg-input, .mg-select { max-width: 320px; }
.mg-input-sm { max-width: 140px; }
.mg-textarea {
	min-height: 120px;
	resize: vertical;
	font-family: ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, monospace;
	font-size: 12px;
}
.mg-two-col {
	display: grid;
	grid-template-columns: 1fr 1fr;
	gap: 12px;
}
.mg-feed-item {
	display: flex;
	align-items: flex-start;
	gap: 8px;
	padding: 8px 10px;
	background: var(--mg-surface-alt);
	border: 1px solid var(--mg-border);
	border-radius: 6px;
	margin-bottom: 8px;
}
.mg-feed-item input[type="checkbox"] { margin-top: 3px; }
.mg-feed-meta { flex: 1; }
.mg-feed-name { font-weight: 700; }
.mg-feed-note { font-size: 12px; color: var(--mg-muted); margin-top: 2px; }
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
.mg-subdivider { border-top: 1px solid var(--mg-border); margin: 12px 0; }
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
@media (max-width: 768px) {
	.FormTitle { width: 100% !important; }
	.mg-form-grid { grid-template-columns: 1fr; }
	.mg-two-col { grid-template-columns: 1fr; }
	.mg-input, .mg-select { max-width: 100%; }
	.mg-btn-row .mg-btn { flex: 1 1 auto; text-align: center; }
}
</style>
<script>
var IS_RU = ('<% nvram_get("preferred_lang"); %>' === 'RU');
function tr(en, ru) { return IS_RU ? ru : en; }
function escHtml(s) {
	return String(s === null || s === undefined ? '' : s)
		.replace(/&/g, '&amp;')
		.replace(/</g, '&lt;')
		.replace(/>/g, '&gt;')
		.replace(/"/g, '&quot;')
		.replace(/'/g, '&#39;');
}

var tgState = {
	urlhausKeySaved: false,
	urlhausClear: false,
	inFlight: {},
	xhrs: {},
	pollTimer: null,
	backoffMs: 0,
	destroyed: false
};

function applyI18n() {
	document.title = tr('Threat Guard', 'Threat Guard (защита по IP-спискам)');
	var nodes = document.querySelectorAll('[data-en]');
	for (var i = 0; i < nodes.length; i++) {
		nodes[i].textContent = IS_RU ? nodes[i].getAttribute('data-ru') : nodes[i].getAttribute('data-en');
	}
	var phs = document.querySelectorAll('[data-ph-en]');
	for (var j = 0; j < phs.length; j++) {
		phs[j].setAttribute('placeholder', IS_RU ? phs[j].getAttribute('data-ph-ru') : phs[j].getAttribute('data-ph-en'));
	}
}

function showMsg(kind, text) {
	var el = document.getElementById('tg_msg');
	if (!el) return;
	el.className = 'mg-msg show ' + (kind || 'ok');
	el.textContent = String(text || '');
}

function clearMsg() {
	var el = document.getElementById('tg_msg');
	if (!el) return;
	el.className = 'mg-msg';
	el.textContent = '';
}

function parseJsonSafe(raw) {
	if (typeof raw !== 'string') return raw;
	var t = raw.trim();
	if (!t) return null;
	try { return JSON.parse(t); } catch (e) { return null; }
}

function parseKvLines(raw) {
	var out = {};
	var lines = String(raw || '').split(/\r?\n/);
	for (var i = 0; i < lines.length; i++) {
		var ln = $.trim(lines[i]);
		if (!ln || ln.charAt(0) === '#') continue;
		var eq = ln.indexOf('=');
		if (eq > 0) {
			out[$.trim(ln.slice(0, eq))] = $.trim(ln.slice(eq + 1));
		}
	}
	return out;
}

function apiGet(key, params, cb) {
	if (tgState.destroyed || tgState.inFlight[key]) return;
	tgState.inFlight[key] = true;
	var xhr = $.ajax({
		url: '/magmucot_api.cgi',
		type: 'GET',
		data: params,
		cache: false,
		timeout: 15000,
		dataType: 'text'
	});
	tgState.xhrs[key] = xhr;
	xhr.done(function(raw) {
		cb(null, parseJsonSafe(raw), raw);
	}).fail(function(jqXHR, textStatus) {
		if (textStatus === 'abort' || tgState.destroyed) return;
		cb(textStatus || 'request failed', null, jqXHR ? jqXHR.responseText : '');
	}).always(function() {
		delete tgState.inFlight[key];
		delete tgState.xhrs[key];
	});
}

function apiPost(key, params, cb) {
	if (tgState.destroyed || tgState.inFlight[key]) return;
	tgState.inFlight[key] = true;
	var xhr = $.ajax({
		url: '/magmucot_api.cgi',
		type: 'POST',
		data: params,
		contentType: 'application/x-www-form-urlencoded; charset=UTF-8',
		cache: false,
		timeout: 25000,
		dataType: 'text'
	});
	tgState.xhrs[key] = xhr;
	xhr.done(function(raw) {
		cb(null, parseJsonSafe(raw), raw);
	}).fail(function(jqXHR, textStatus) {
		if (textStatus === 'abort' || tgState.destroyed) return;
		cb(textStatus || 'request failed', null, jqXHR ? jqXHR.responseText : '');
	}).always(function() {
		delete tgState.inFlight[key];
		delete tgState.xhrs[key];
	});
}

function formatBytes(n) {
	var b = parseInt(n, 10);
	if (isNaN(b) || b < 0) return '0 B';
	if (b < 1024) return b + ' B';
	if (b < 1048576) return (b / 1024).toFixed(1) + ' KB';
	if (b < 1073741824) return (b / 1048576).toFixed(2) + ' MB';
	return (b / 1073741824).toFixed(2) + ' GB';
}

function setBadge(elId, cls, text) {
	$('#' + elId).html('<span class="mg-badge ' + escHtml(cls) + '">' + escHtml(text) + '</span>');
}

function isTruthy(v) {
	return v === true || v === 1 || v === '1' || v === 'true' || v === 'yes';
}

function loadStatus() {
	apiGet('tg_status', { action: 'threat_status' }, function(err, data) {
		if (err) {
			tgState.backoffMs = Math.min(Math.max(tgState.backoffMs * 2, 4000), 30000);
			showMsg('err', tr('Failed to read Threat Guard status: ', 'Не удалось получить статус Threat Guard: ') + err);
			return;
		}
		tgState.backoffMs = 0;
		if (!data || data.ok === false) {
			showMsg('warn', (data && data.error) || tr('Threat Guard helper unavailable.', 'Сервис Threat Guard недоступен.'));
			return;
		}
		var enabled = isTruthy(data.enabled);
		setBadge('tg_enabled', enabled ? 'mg-ok' : 'mg-warn', enabled ? tr('Enabled', 'Включён') : tr('Disabled', 'Отключён'));
		$('#tg_last_update').text(data.last_update || data.updated_at || tr('Never', 'Не выполнялось'));
		$('#tg_count_v4').text(String(data.count_v4 !== undefined ? data.count_v4 : (data.ipv4_count !== undefined ? data.ipv4_count : 0)));
		$('#tg_count_v6').text(String(data.count_v6 !== undefined ? data.count_v6 : (data.ipv6_count !== undefined ? data.ipv6_count : 0)));
		var pkts = data.dropped_packets !== undefined ? data.dropped_packets : (data.drops_packets || 0);
		var bytes = data.dropped_bytes !== undefined ? data.dropped_bytes : (data.drops_bytes || 0);
		$('#tg_drops').text(String(pkts) + ' / ' + formatBytes(bytes));

		var rolledBack = isTruthy(data.rollback || data.rolled_back || (data.rollback_status && data.rollback_status !== 'ok' && data.rollback_status !== 'none'));
		if (rolledBack) {
			setBadge('tg_rollback', 'mg-danger', tr('Rolled back', 'Откат к прошлому'));
			$('#tg_rollback_banner').show();
			$('#tg_rollback_reason').text(data.rollback_reason || data.last_error || tr('Previous working blocklist was preserved after update failure.', 'Предыдущий рабочий список сохранён после ошибки обновления.'));
		} else {
			setBadge('tg_rollback', 'mg-ok', tr('Healthy', 'В норме'));
			$('#tg_rollback_banner').hide();
		}
	});
}

function loadConfig() {
	apiGet('tg_config', { action: 'threat_config' }, function(err, data, raw) {
		if (err) return;
		var cfg = {};
		if (data && data.ok !== false) {
			cfg = data.config || data;
		} else if (raw && !data) {
			cfg = parseKvLines(raw);
		} else {
			return;
		}
		var feeds = (cfg.feeds && typeof cfg.feeds === 'object') ? cfg.feeds : cfg;
		$('#fd_spamhaus_drop').prop('checked', isTruthy(feeds.feed_spamhaus_drop !== undefined ? feeds.feed_spamhaus_drop : (feeds.spamhaus_drop !== undefined ? feeds.spamhaus_drop : true)));
		$('#fd_spamhaus_dropv6').prop('checked', isTruthy(feeds.feed_spamhaus_dropv6 !== undefined ? feeds.feed_spamhaus_dropv6 : (feeds.spamhaus_dropv6 !== undefined ? feeds.spamhaus_dropv6 : true)));
		$('#fd_firehol_l1').prop('checked', isTruthy(feeds.feed_firehol_l1 !== undefined ? feeds.feed_firehol_l1 : feeds.firehol_l1));
		$('#fd_feodo').prop('checked', isTruthy(feeds.feed_feodo !== undefined ? feeds.feed_feodo : (feeds.feodo !== undefined ? feeds.feodo : true)));
		$('#fd_urlhaus').prop('checked', isTruthy(feeds.feed_urlhaus !== undefined ? feeds.feed_urlhaus : feeds.urlhaus));

		var keySaved = isTruthy(cfg.urlhaus_auth_key_set || cfg.urlhaus_key_set) ||
			(cfg.urlhaus_auth_key && cfg.urlhaus_auth_key !== '' && cfg.urlhaus_auth_key !== '0');
		tgState.urlhausKeySaved = Boolean(keySaved);
		tgState.urlhausClear = false;
		$('#fd_urlhaus_key').val('').attr('placeholder',
			keySaved
				? tr('(saved — leave unchanged)', '(сохранено — оставить без изменений)')
				: tr('Optional Abuse.ch Auth-Key', 'Необязательный Auth-Key Abuse.ch')
		);
		$('#fd_urlhaus_clear').toggle(Boolean(keySaved));

		var mv4 = parseInt(cfg.maxelem_v4 || 16384, 10);
		var mv6 = parseInt(cfg.maxelem_v6 || 4096, 10);
		$('#tg_maxelem_v4').val(String(isNaN(mv4) ? 16384 : mv4));
		$('#tg_maxelem_v6').val(String(isNaN(mv6) ? 4096 : mv6));

		var sched = String(cfg.schedule || 'daily');
		if (sched !== 'daily' && sched !== '12h' && sched !== 'weekly') sched = 'daily';
		$('#tg_schedule').val(sched);

		if (data) {
			var allow = data.allowlist !== undefined ? data.allowlist : (cfg.allowlist || []);
			var deny = data.denylist !== undefined ? data.denylist : (cfg.denylist || []);
			$('#tg_allowlist').val(Array.isArray(allow) ? allow.join('\n') : String(allow || ''));
			$('#tg_denylist').val(Array.isArray(deny) ? deny.join('\n') : String(deny || ''));
		}
	});
}

function loadLogs() {
	apiGet('tg_logs', { action: 'threat_logs' }, function(err, data, raw) {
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
		$('#tg_logs').text(txt || tr('(no log entries)', '(записей журнала нет)'));
	});
}

function validCidrList(raw) {
	var lines = String(raw || '').split(/\r?\n/);
	var clean = [];
	for (var i = 0; i < lines.length; i++) {
		var ln = $.trim(lines[i]);
		if (!ln) continue;
		if (ln.charAt(0) === '#') {
			clean.push(ln);
			continue;
		}
		if (!/^[0-9a-fA-F.:\/]{3,45}$/.test(ln)) {
			return { ok: false, bad: ln };
		}
		clean.push(ln);
	}
	return { ok: true, lines: clean };
}

function onSimpleAction(action, okMsg) {
	clearMsg();
	apiPost('tg_act', { action: action }, function(err, data) {
		if (err || (data && data.ok === false)) {
			showMsg('err', (data && data.error) || err || tr('Operation failed.', 'Операция не выполнена.'));
			return;
		}
		showMsg('ok', okMsg);
		loadStatus();
		if (action === 'threat_update') loadLogs();
	});
}

function onSaveConfig() {
	clearMsg();
	var mv4 = parseInt($.trim($('#tg_maxelem_v4').val()), 10);
	var mv6 = parseInt($.trim($('#tg_maxelem_v6').val()), 10);
	if (isNaN(mv4) || mv4 < 1024 || mv4 > 524288) {
		showMsg('err', tr('IPv4 max elements must be 1024–524288.', 'Лимит IPv4: 1024–524288 элементов.'));
		return;
	}
	if (isNaN(mv6) || mv6 < 256 || mv6 > 131072) {
		showMsg('err', tr('IPv6 max elements must be 256–131072.', 'Лимит IPv6: 256–131072 элементов.'));
		return;
	}
	var sched = $('#tg_schedule').val();
	if (sched !== 'daily' && sched !== '12h' && sched !== 'weekly') sched = 'daily';
	var keyVal = $('#fd_urlhaus_key').val() || '';
	if (/[\r\n]/.test(keyVal)) {
		showMsg('err', tr('Invalid characters in Auth-Key.', 'Недопустимые символы в Auth-Key.'));
		return;
	}
	var sendKey = '';
	if (tgState.urlhausClear) sendKey = '';
	else if (keyVal !== '') sendKey = keyVal;
	else if (tgState.urlhausKeySaved) sendKey = '__KEEP__';

	var lines = [
		'feed_spamhaus_drop=' + ($('#fd_spamhaus_drop').is(':checked') ? '1' : '0'),
		'feed_spamhaus_dropv6=' + ($('#fd_spamhaus_dropv6').is(':checked') ? '1' : '0'),
		'feed_firehol_l1=' + ($('#fd_firehol_l1').is(':checked') ? '1' : '0'),
		'feed_feodo=' + ($('#fd_feodo').is(':checked') ? '1' : '0'),
		'feed_urlhaus=' + ($('#fd_urlhaus').is(':checked') ? '1' : '0'),
		'urlhaus_auth_key=' + sendKey,
		'maxelem_v4=' + String(mv4),
		'maxelem_v6=' + String(mv6),
		'schedule=' + sched
	];
	apiPost('tg_cfg', { action: 'threat_set_config', config: lines.join('\n') }, function(err, data) {
		if (err || (data && data.ok === false)) {
			showMsg('err', (data && data.error) || err || tr('Failed to save configuration.', 'Не удалось сохранить настройки.'));
			return;
		}
		showMsg('ok', tr('Threat Guard settings saved.', 'Настройки Threat Guard сохранены.'));
		loadConfig();
		loadStatus();
	});
}

function onSaveLists() {
	clearMsg();
	var allowRes = validCidrList($('#tg_allowlist').val());
	if (!allowRes.ok) {
		showMsg('err', tr('Invalid allowlist IP/CIDR: ', 'Некорректная запись в списке разрешённых: ') + allowRes.bad);
		return;
	}
	var denyRes = validCidrList($('#tg_denylist').val());
	if (!denyRes.ok) {
		showMsg('err', tr('Invalid denylist IP/CIDR: ', 'Некорректная запись в списке заблокированных: ') + denyRes.bad);
		return;
	}
	var payload = '[allow]\n' + allowRes.lines.join('\n') + '\n[deny]\n' + denyRes.lines.join('\n') + '\n';
	apiPost('tg_lists', { action: 'threat_set_lists', config: payload }, function(err, data) {
		if (err || (data && data.ok === false)) {
			showMsg('err', (data && data.error) || err || tr('Failed to save custom lists.', 'Не удалось сохранить пользовательские списки.'));
			return;
		}
		showMsg('ok', tr('Custom allowlist and denylist saved.', 'Списки исключений и блокировок сохранены.'));
		loadStatus();
	});
}

function refreshAll() {
	loadStatus();
	loadConfig();
	loadLogs();
}

function schedulePoll() {
	if (tgState.pollTimer) { clearTimeout(tgState.pollTimer); tgState.pollTimer = null; }
	if (tgState.destroyed || document.hidden) return;
	var delay = tgState.backoffMs > 0 ? tgState.backoffMs : 10000;
	tgState.pollTimer = setTimeout(function() {
		if (tgState.destroyed || document.hidden) return;
		loadStatus();
		schedulePoll();
	}, delay);
}

function cleanup() {
	tgState.destroyed = true;
	if (tgState.pollTimer) { clearTimeout(tgState.pollTimer); tgState.pollTimer = null; }
	for (var k in tgState.xhrs) {
		if (Object.prototype.hasOwnProperty.call(tgState.xhrs, k)) {
			try { tgState.xhrs[k].abort(); } catch (e) {}
		}
	}
}

function bindEvents() {
	$('#tg_enable_btn').on('click', function() { onSimpleAction('threat_enable', tr('Threat Guard enabled.', 'Threat Guard включён.')); });
	$('#tg_disable_btn').on('click', function() { onSimpleAction('threat_disable', tr('Threat Guard disabled.', 'Threat Guard отключён.')); });
	$('#tg_update_btn').on('click', function() { onSimpleAction('threat_update', tr('Blocklist update started/completed.', 'Обновление списков выполнено.')); });
	$('#tg_refresh_btn').on('click', refreshAll);
	$('#tg_save_cfg_btn').on('click', onSaveConfig);
	$('#tg_save_lists_btn').on('click', onSaveLists);
	$('#tg_logs_btn').on('click', loadLogs);
	$('#fd_urlhaus_clear').on('click', function() {
		tgState.urlhausClear = true;
		tgState.urlhausKeySaved = false;
		$('#fd_urlhaus_key').val('').attr('placeholder', tr('Will be cleared on Save', 'Будет очищен при сохранении'));
		$(this).hide();
	});
	$('#fd_urlhaus_key').on('input', function() {
		if ($(this).val() !== '') tgState.urlhausClear = false;
	});

	document.addEventListener('visibilitychange', function() {
		if (document.hidden) {
			if (tgState.pollTimer) { clearTimeout(tgState.pollTimer); tgState.pollTimer = null; }
		} else if (!tgState.destroyed) {
			loadStatus();
			schedulePoll();
		}
	});
	window.addEventListener('pagehide', cleanup);
	$(window).on('unload', cleanup);
}

function initial() {
	show_menu();
	applyI18n();
	bindEvents();
	refreshAll();
	schedulePoll();
}
</script>
</head>
<body onload="initial();" onunload="return unload_body();" class="bg">
<div id="TopBanner"></div>
<div id="Loading" class="popup_bg"></div>
<iframe name="hidden_frame" id="hidden_frame" src="" width="0" height="0" frameborder="0"></iframe>
<form method="post" name="form" id="ruleForm" action="/start_apply.htm" target="hidden_frame">
<input type="hidden" name="current_page" value="Tools_ThreatGuard.asp">
<input type="hidden" name="next_page" value="Tools_ThreatGuard.asp">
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
                      <div class="formfonttitle" data-en="Threat Guard" data-ru="Threat Guard">Threat Guard</div>
                      <div style="margin:10px 0 10px 5px;" class="splitLine"></div>

                      <div class="mg-banner">
                        <strong data-en="Scope disclaimer:" data-ru="Ограничения защиты:">Scope disclaimer:</strong>
                        <span data-en="Local IPSet blocklists block known malicious IP ranges in the kernel without disabling Broadcom Archer/Flow Cache hardware acceleration. This is NOT a replacement for endpoint antivirus or full DPI/IDS inspection." data-ru="Локальные IPSet-списки блокируют известные вредоносные диапазоны IP на уровне ядра без отключения аппаратного ускорения Broadcom Archer/Flow Cache. Это НЕ замена антивирусу или полноценной системе DPI/IDS.">Local IPSet blocklists block known malicious IP ranges in the kernel without disabling Broadcom Archer/Flow Cache hardware acceleration. This is NOT a replacement for endpoint antivirus or full DPI/IDS inspection.</span>
                      </div>

                      <div id="tg_rollback_banner" class="mg-banner mg-banner-danger" style="display:none;">
                        <strong data-en="Rollback active:" data-ru="Выполнен откат:">Rollback active:</strong>
                        <span id="tg_rollback_reason"></span>
                      </div>

                      <div id="tg_msg" class="mg-msg" role="status" aria-live="polite"></div>

                      <div class="mg-card">
                        <div class="mg-card-title">
                          <span data-en="Protection Status" data-ru="Состояние защиты">Protection Status</span>
                          <button type="button" id="tg_refresh_btn" class="mg-btn mg-btn-sm" data-en="Refresh" data-ru="Обновить">Refresh</button>
                        </div>
                        <div class="mg-grid">
                          <div class="mg-stat">
                            <div class="mg-stat-label" data-en="State" data-ru="Статус">State</div>
                            <div class="mg-stat-val" id="tg_enabled">—</div>
                          </div>
                          <div class="mg-stat">
                            <div class="mg-stat-label" data-en="Last Update" data-ru="Последнее обновление">Last Update</div>
                            <div class="mg-stat-val mg-mono" id="tg_last_update">—</div>
                          </div>
                          <div class="mg-stat">
                            <div class="mg-stat-label" data-en="IPv4 Entries" data-ru="Записи IPv4">IPv4 Entries</div>
                            <div class="mg-stat-val mg-mono" id="tg_count_v4">0</div>
                          </div>
                          <div class="mg-stat">
                            <div class="mg-stat-label" data-en="IPv6 Entries" data-ru="Записи IPv6">IPv6 Entries</div>
                            <div class="mg-stat-val mg-mono" id="tg_count_v6">0</div>
                          </div>
                          <div class="mg-stat">
                            <div class="mg-stat-label" data-en="Dropped (Packets / Bytes)" data-ru="Заблокировано (пакеты / байты)">Dropped (Packets / Bytes)</div>
                            <div class="mg-stat-val mg-mono" id="tg_drops">0 / 0 B</div>
                          </div>
                          <div class="mg-stat">
                            <div class="mg-stat-label" data-en="Rollback Status" data-ru="Статус отката">Rollback Status</div>
                            <div class="mg-stat-val" id="tg_rollback">—</div>
                          </div>
                        </div>
                        <div class="mg-btn-row">
                          <button type="button" id="tg_enable_btn" class="mg-btn mg-btn-primary" data-en="Enable" data-ru="Включить">Enable</button>
                          <button type="button" id="tg_disable_btn" class="mg-btn mg-btn-danger" data-en="Disable" data-ru="Отключить">Disable</button>
                          <button type="button" id="tg_update_btn" class="mg-btn" data-en="Update Now" data-ru="Обновить сейчас">Update Now</button>
                        </div>
                      </div>

                      <details class="mg-details">
                        <summary data-en="Feed Sources, Attribution, Memory Limits &amp; Schedule" data-ru="Источники списков, лицензии, лимиты памяти и расписание">Feed Sources, Attribution, Memory Limits &amp; Schedule</summary>
                        <div class="mg-details-body">
                          <div class="mg-feed-item">
                            <input type="checkbox" id="fd_spamhaus_drop" />
                            <div class="mg-feed-meta">
                              <div class="mg-feed-name">Spamhaus DROP (IPv4)</div>
                              <div class="mg-feed-note" data-en="Free for use with attribution to Spamhaus (spamhaus.org/drop). Blocks hijacked/malicious netblocks." data-ru="Бесплатно с указанием авторства Spamhaus (spamhaus.org/drop). Блокирует скомпрометированные сети.">Free for use with attribution to Spamhaus (spamhaus.org/drop). Blocks hijacked/malicious netblocks.</div>
                            </div>
                          </div>
                          <div class="mg-feed-item">
                            <input type="checkbox" id="fd_spamhaus_dropv6" />
                            <div class="mg-feed-meta">
                              <div class="mg-feed-name">Spamhaus DROPv6 (IPv6)</div>
                              <div class="mg-feed-note" data-en="Free for use with attribution to Spamhaus. IPv6 counterpart to DROP." data-ru="Бесплатно с указанием авторства Spamhaus. Версия DROP для IPv6.">Free for use with attribution to Spamhaus. IPv6 counterpart to DROP.</div>
                            </div>
                          </div>
                          <div class="mg-feed-item">
                            <input type="checkbox" id="fd_firehol_l1" />
                            <div class="mg-feed-meta">
                              <div class="mg-feed-name">FireHOL Level 1</div>
                              <div class="mg-feed-note" data-en="Aggregator list combining multiple upstream feeds. Verify individual sub-list license terms for your use case." data-ru="Агрегированный список из нескольких источников. Проверьте условия лицензий входящих подсписков.">Aggregator list combining multiple upstream feeds. Verify individual sub-list license terms for your use case.</div>
                            </div>
                          </div>
                          <div class="mg-feed-item">
                            <input type="checkbox" id="fd_feodo" />
                            <div class="mg-feed-meta">
                              <div class="mg-feed-name">Abuse.ch Feodo Tracker</div>
                              <div class="mg-feed-note" data-en="Fair use — botnet command-and-control (C2) IP blocklist maintained by abuse.ch." data-ru="Fair use — список IP-адресов командных серверов ботнетов (C2) от abuse.ch.">Fair use — botnet command-and-control (C2) IP blocklist maintained by abuse.ch.</div>
                            </div>
                          </div>
                          <div class="mg-feed-item">
                            <input type="checkbox" id="fd_urlhaus" />
                            <div class="mg-feed-meta">
                              <div class="mg-feed-name">Abuse.ch URLhaus</div>
                              <div class="mg-feed-note" data-en="Fair use — optional Auth-Key may be required by abuse.ch API policies." data-ru="Fair use — может потребоваться опциональный Auth-Key согласно политике API abuse.ch.">Fair use — optional Auth-Key may be required by abuse.ch API policies.</div>
                              <div style="margin-top:6px;display:flex;flex-wrap:wrap;gap:6px;align-items:center;">
                                <input type="password" id="fd_urlhaus_key" class="mg-input" maxlength="128" autocomplete="off" data-ph-en="Optional Abuse.ch Auth-Key" data-ph-ru="Необязательный Auth-Key Abuse.ch" placeholder="Optional Abuse.ch Auth-Key" />
                                <button type="button" id="fd_urlhaus_clear" class="mg-btn mg-btn-sm mg-btn-danger" style="display:none;" data-en="Clear Key" data-ru="Очистить ключ">Clear Key</button>
                              </div>
                            </div>
                          </div>

                          <div class="mg-subdivider"></div>
                          <div class="mg-form-grid">
                            <label for="tg_maxelem_v4" data-en="Max Elements (IPv4)" data-ru="Лимит элементов (IPv4)">Max Elements (IPv4)</label>
                            <input type="number" id="tg_maxelem_v4" class="mg-input mg-input-sm" min="1024" max="524288" value="16384" />

                            <label for="tg_maxelem_v6" data-en="Max Elements (IPv6)" data-ru="Лимит элементов (IPv6)">Max Elements (IPv6)</label>
                            <input type="number" id="tg_maxelem_v6" class="mg-input mg-input-sm" min="256" max="131072" value="4096" />

                            <label for="tg_schedule" data-en="Update Schedule" data-ru="Расписание обновлений">Update Schedule</label>
                            <select id="tg_schedule" class="mg-select mg-input-sm">
                              <option value="12h" data-en="Every 12 hours" data-ru="Каждые 12 часов">Every 12 hours</option>
                              <option value="daily" data-en="Daily" data-ru="Ежедневно">Daily</option>
                              <option value="weekly" data-en="Weekly" data-ru="Еженедельно">Weekly</option>
                            </select>
                          </div>
                          <div class="mg-muted" style="margin-top:8px;" data-en="Conservative defaults (16384 IPv4 / 4096 IPv6) protect RT-BE58U kernel RAM (1 GB RAM / 256 MB NAND). Rollback backups are compressed and kept minimal." data-ru="Консервативные лимиты (16384 IPv4 / 4096 IPv6) берегут оперативную память ядра RT-BE58U (1 ГБ RAM / 256 МБ NAND). Резервные копии для отката сжаты и минимальны по объёму.">Conservative defaults (16384 IPv4 / 4096 IPv6) protect RT-BE58U kernel RAM (1 GB RAM / 256 MB NAND). Rollback backups are compressed and kept minimal.</div>
                          <div class="mg-btn-row">
                            <button type="button" id="tg_save_cfg_btn" class="mg-btn mg-btn-primary" data-en="Save Settings" data-ru="Сохранить настройки">Save Settings</button>
                          </div>
                        </div>
                      </details>

                      <div class="mg-card">
                        <div class="mg-card-title" data-en="Custom Allowlist &amp; Denylist (IP / CIDR)" data-ru="Свои списки разрешённых и заблокированных IP / CIDR">Custom Allowlist &amp; Denylist (IP / CIDR)</div>
                        <div class="mg-muted" style="margin-bottom:8px;" data-en="One IPv4/IPv6 address or CIDR per line (# comments allowed). RFC1918, loopback, LAN subnet, and WAN gateway are automatically protected against lockout." data-ru="По одному IPv4/IPv6 или CIDR на строку (допустимы комментарии #). RFC1918, loopback, подсеть LAN и шлюз WAN автоматически защищены от блокировки.">One IPv4/IPv6 address or CIDR per line (# comments allowed). RFC1918, loopback, LAN subnet, and WAN gateway are automatically protected against lockout.</div>
                        <div class="mg-two-col">
                          <div>
                            <label for="tg_allowlist" style="font-weight:600;display:block;margin-bottom:4px;" data-en="Allowlist (never block)" data-ru="Белый список (не блокировать)">Allowlist (never block)</label>
                            <textarea id="tg_allowlist" class="mg-textarea" data-ph-en="203.0.113.10&#10;198.51.100.0/24" data-ph-ru="203.0.113.10&#10;198.51.100.0/24" placeholder="203.0.113.10"></textarea>
                          </div>
                          <div>
                            <label for="tg_denylist" style="font-weight:600;display:block;margin-bottom:4px;" data-en="Denylist (always block)" data-ru="Чёрный список (всегда блокировать)">Denylist (always block)</label>
                            <textarea id="tg_denylist" class="mg-textarea" data-ph-en="192.0.2.0/24" data-ph-ru="192.0.2.0/24" placeholder="192.0.2.0/24"></textarea>
                          </div>
                        </div>
                        <div class="mg-btn-row">
                          <button type="button" id="tg_save_lists_btn" class="mg-btn mg-btn-primary" data-en="Save Lists" data-ru="Сохранить списки">Save Lists</button>
                        </div>
                      </div>

                      <div class="mg-card">
                        <div class="mg-card-title">
                          <span data-en="Event Log" data-ru="Журнал событий">Event Log</span>
                          <button type="button" id="tg_logs_btn" class="mg-btn mg-btn-sm" data-en="Refresh Logs" data-ru="Обновить журнал">Refresh Logs</button>
                        </div>
                        <pre id="tg_logs" class="mg-log mg-mono">—</pre>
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
