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
<title><#Web_Title#> - Notification Hub</title>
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
.mg-channel {
	background: var(--mg-surface);
	border: 1px solid var(--mg-border);
	border-radius: 8px;
	padding: 12px 14px;
	margin-bottom: 10px;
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
.mg-channel-head {
	display: flex;
	flex-wrap: wrap;
	align-items: center;
	justify-content: space-between;
	gap: 8px;
	margin-bottom: 8px;
}
.mg-channel-head label {
	display: flex;
	align-items: center;
	gap: 8px;
	font-size: 14px;
	font-weight: 700;
	cursor: pointer;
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
.mg-grid {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(170px, 1fr));
	gap: 10px;
}
.mg-event-grid {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(210px, 1fr));
	gap: 8px;
}
.mg-event-item {
	display: flex;
	align-items: center;
	gap: 8px;
	padding: 8px 10px;
	border: 1px solid var(--mg-border);
	border-radius: 6px;
	background: var(--mg-surface-alt);
	cursor: pointer;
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
	grid-template-columns: 180px 1fr;
	gap: 8px 12px;
	align-items: center;
}
.mg-input {
	width: 100%;
	max-width: 380px;
	padding: 6px 8px;
	border: 1px solid var(--mg-border);
	border-radius: 4px;
	background: var(--mg-surface-alt);
	color: var(--mg-text);
	font-size: 13px;
}
.mg-input-sm { max-width: 140px; }
.mg-secret-row {
	display: flex;
	flex-wrap: wrap;
	align-items: center;
	gap: 6px;
}
.mg-secret-row .mg-input { flex: 1 1 200px; }
.mg-btn-row {
	display: flex;
	flex-wrap: wrap;
	gap: 8px;
	margin-top: 12px;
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
	.mg-event-grid { grid-template-columns: 1fr; }
	.mg-input { max-width: 100%; }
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

var SECRET_FIELDS = ['ntfy_token', 'gotify_token', 'webhook_secret', 'smtp_pass'];
var EVENT_KEYS = ['wan_down', 'wan_up', 'vpn_down', 'dns_error', 'service_error', 'usb_event', 'overheat', 'update_available'];

var nfState = {
	savedSecrets: {},
	clearSecrets: {},
	inFlight: {},
	xhrs: {},
	pollTimer: null,
	backoffMs: 0,
	destroyed: false
};

function applyI18n() {
	document.title = tr('Notification Hub', 'Центр уведомлений');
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
	var el = document.getElementById('nf_msg');
	if (!el) return;
	el.className = 'mg-msg show ' + (kind || 'ok');
	el.textContent = String(text || '');
}

function clearMsg() {
	var el = document.getElementById('nf_msg');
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

function isTruthy(v) {
	return v === true || v === 1 || v === '1' || v === 'true' || v === 'yes';
}

function setBadge(elId, cls, text) {
	$('#' + elId).html('<span class="mg-badge ' + escHtml(cls) + '">' + escHtml(text) + '</span>');
}

function apiGet(key, params, cb) {
	if (nfState.destroyed || nfState.inFlight[key]) return;
	nfState.inFlight[key] = true;
	var xhr = $.ajax({
		url: '/magmucot_api.cgi',
		type: 'GET',
		data: params,
		cache: false,
		timeout: 15000,
		dataType: 'text'
	});
	nfState.xhrs[key] = xhr;
	xhr.done(function(raw) {
		cb(null, parseJsonSafe(raw), raw);
	}).fail(function(jqXHR, textStatus) {
		if (textStatus === 'abort' || nfState.destroyed) return;
		cb(textStatus || 'request failed', null, jqXHR ? jqXHR.responseText : '');
	}).always(function() {
		delete nfState.inFlight[key];
		delete nfState.xhrs[key];
	});
}

function apiPost(key, params, cb) {
	if (nfState.destroyed || nfState.inFlight[key]) return;
	nfState.inFlight[key] = true;
	var xhr = $.ajax({
		url: '/magmucot_api.cgi',
		type: 'POST',
		data: params,
		contentType: 'application/x-www-form-urlencoded; charset=UTF-8',
		cache: false,
		timeout: 20000,
		dataType: 'text'
	});
	nfState.xhrs[key] = xhr;
	xhr.done(function(raw) {
		cb(null, parseJsonSafe(raw), raw);
	}).fail(function(jqXHR, textStatus) {
		if (textStatus === 'abort' || nfState.destroyed) return;
		cb(textStatus || 'request failed', null, jqXHR ? jqXHR.responseText : '');
	}).always(function() {
		delete nfState.inFlight[key];
		delete nfState.xhrs[key];
	});
}

function validOptionalUrl(u) {
	var s = $.trim(u || '');
	if (!s) return true;
	if (s.length > 512) return false;
	if (!/^https?:\/\//i.test(s)) return false;
	return !/[\s"'`$;|&\\<>]/.test(s);
}

function noCtl(s) {
	return !/[\r\n\x00-\x1f\x7f]/.test(String(s || ''));
}

function loadStatus() {
	apiGet('nf_status', { action: 'notify_status' }, function(err, data) {
		if (err) {
			nfState.backoffMs = Math.min(Math.max(nfState.backoffMs * 2, 4000), 30000);
			showMsg('err', tr('Failed to read notification status: ', 'Не удалось получить статус уведомлений: ') + err);
			return;
		}
		nfState.backoffMs = 0;
		if (!data || data.ok === false) {
			showMsg('warn', (data && data.error) || tr('Notification helper unavailable.', 'Сервис уведомлений недоступен.'));
			return;
		}
		var enabled = isTruthy(data.enabled);
		setBadge('nf_status_enabled', enabled ? 'mg-ok' : 'mg-warn', enabled ? tr('Enabled', 'Включены') : tr('Disabled', 'Отключены'));
		var chList = [];
		if (Array.isArray(data.active_channels)) {
			chList = data.active_channels;
		} else {
			if (isTruthy(data.syslog_enabled)) chList.push('syslog');
			if (isTruthy(data.ntfy_enabled)) chList.push('ntfy');
			if (isTruthy(data.gotify_enabled)) chList.push('gotify');
			if (isTruthy(data.webhook_enabled)) chList.push('webhook');
			if (isTruthy(data.smtp_enabled)) chList.push('smtp');
		}
		$('#nf_active_channels').text(chList.length ? chList.join(', ') : tr('None', 'Нет'));
		$('#nf_last_sent').text(data.last_sent || tr('Never', 'Не отправлялось'));
		$('#nf_sent_count').text(String(data.sent_count !== undefined ? data.sent_count : 0));
	});
}

function updateSecretPlaceholder(field) {
	var inp = $('#' + field);
	var clr = $('#' + field + '_clear');
	if (nfState.savedSecrets[field] && !nfState.clearSecrets[field]) {
		inp.attr('placeholder', tr('(saved — leave unchanged)', '(сохранено — оставить без изменений)'));
		clr.show();
	} else if (nfState.clearSecrets[field]) {
		inp.attr('placeholder', tr('Will be cleared on Save', 'Будет очищено при сохранении'));
		clr.hide();
	} else {
		var defEn = inp.attr('data-ph-en') || '';
		var defRu = inp.attr('data-ph-ru') || defEn;
		inp.attr('placeholder', IS_RU ? defRu : defEn);
		clr.hide();
	}
}

function loadConfig() {
	apiGet('nf_config', { action: 'notify_config' }, function(err, data, raw) {
		if (err) return;
		var cfg = {};
		if (data && data.ok !== false) {
			cfg = data.config || data;
		} else if (raw && !data) {
			cfg = parseKvLines(raw);
		} else {
			return;
		}
		$('#nf_enabled').prop('checked', isTruthy(cfg.enabled));
		var cd = parseInt(cfg.cooldown_sec !== undefined ? cfg.cooldown_sec : 300, 10);
		$('#cooldown_sec').val(String(isNaN(cd) ? 300 : cd));

		$('#syslog_enabled').prop('checked', isTruthy(cfg.syslog_enabled));
		$('#ntfy_enabled').prop('checked', isTruthy(cfg.ntfy_enabled));
		$('#ntfy_url').val(cfg.ntfy_url || '');
		$('#ntfy_topic').val(cfg.ntfy_topic || '');

		$('#gotify_enabled').prop('checked', isTruthy(cfg.gotify_enabled));
		$('#gotify_url').val(cfg.gotify_url || '');

		$('#webhook_enabled').prop('checked', isTruthy(cfg.webhook_enabled));
		$('#webhook_url').val(cfg.webhook_url || '');

		$('#smtp_enabled').prop('checked', isTruthy(cfg.smtp_enabled));
		$('#smtp_server').val(cfg.smtp_server || '');
		var sp = parseInt(cfg.smtp_port || 587, 10);
		$('#smtp_port').val(String(isNaN(sp) ? 587 : sp));
		$('#smtp_user').val(cfg.smtp_user || '');
		$('#smtp_from').val(cfg.smtp_from || '');
		$('#smtp_to').val(cfg.smtp_to || '');

		for (var i = 0; i < SECRET_FIELDS.length; i++) {
			var k = SECRET_FIELDS[i];
			var rawVal = cfg[k];
			var isSaved = isTruthy(cfg[k + '_set']) || (rawVal !== undefined && rawVal !== null && String(rawVal) !== '' && String(rawVal) !== '0');
			nfState.savedSecrets[k] = Boolean(isSaved);
			nfState.clearSecrets[k] = false;
			$('#' + k).val('');
			updateSecretPlaceholder(k);
		}

		var evMap = (cfg.events && typeof cfg.events === 'object') ? cfg.events : {};
		for (var j = 0; j < EVENT_KEYS.length; j++) {
			var ek = EVENT_KEYS[j];
			var ev = cfg[ek];
			if (ev === undefined) ev = cfg['event_' + ek];
			if (ev === undefined) ev = evMap[ek];
			$('#ev_' + ek).prop('checked', isTruthy(ev));
		}
	});
}

function loadLogs() {
	apiGet('nf_logs', { action: 'notify_logs' }, function(err, data, raw) {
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
		$('#nf_logs').text(txt || tr('(no log entries)', '(записей журнала нет)'));
	});
}

function secretValueForSubmit(field) {
	var entered = $('#' + field).val() || '';
	if (nfState.clearSecrets[field]) return '';
	if (entered !== '') return entered;
	if (nfState.savedSecrets[field]) return '__KEEP__';
	return '';
}

function onSaveConfig() {
	clearMsg();
	var cd = parseInt($.trim($('#cooldown_sec').val()), 10);
	if (isNaN(cd) || cd < 0 || cd > 86400) {
		showMsg('err', tr('Cooldown must be 0–86400 seconds.', 'Период подавления повторов: 0–86400 сек.'));
		return;
	}
	var ntfyUrl = $.trim($('#ntfy_url').val());
	var gotifyUrl = $.trim($('#gotify_url').val());
	var webhookUrl = $.trim($('#webhook_url').val());
	if (!validOptionalUrl(ntfyUrl)) {
		showMsg('err', tr('Invalid ntfy server URL (must start with http:// or https://).', 'Некорректный URL сервера ntfy (должен начинаться с http:// или https://).'));
		return;
	}
	if (!validOptionalUrl(gotifyUrl)) {
		showMsg('err', tr('Invalid Gotify server URL (must start with http:// or https://).', 'Некорректный URL сервера Gotify (должен начинаться с http:// или https://).'));
		return;
	}
	if (!validOptionalUrl(webhookUrl)) {
		showMsg('err', tr('Invalid Webhook URL (must start with http:// or https://).', 'Некорректный URL Webhook (должен начинаться с http:// или https://).'));
		return;
	}
	var smtpPortStr = $.trim($('#smtp_port').val() || '587');
	var smtpPort = parseInt(smtpPortStr, 10);
	if (isNaN(smtpPort) || smtpPort < 1 || smtpPort > 65535) {
		showMsg('err', tr('SMTP port must be 1–65535.', 'Порт SMTP должен быть в диапазоне 1–65535.'));
		return;
	}

	var pairs = [
		['enabled', $('#nf_enabled').is(':checked') ? '1' : '0'],
		['cooldown_sec', String(cd)],
		['syslog_enabled', $('#syslog_enabled').is(':checked') ? '1' : '0'],
		['ntfy_enabled', $('#ntfy_enabled').is(':checked') ? '1' : '0'],
		['ntfy_url', ntfyUrl],
		['ntfy_topic', $.trim($('#ntfy_topic').val())],
		['ntfy_token', secretValueForSubmit('ntfy_token')],
		['gotify_enabled', $('#gotify_enabled').is(':checked') ? '1' : '0'],
		['gotify_url', gotifyUrl],
		['gotify_token', secretValueForSubmit('gotify_token')],
		['webhook_enabled', $('#webhook_enabled').is(':checked') ? '1' : '0'],
		['webhook_url', webhookUrl],
		['webhook_secret', secretValueForSubmit('webhook_secret')],
		['smtp_enabled', $('#smtp_enabled').is(':checked') ? '1' : '0'],
		['smtp_server', $.trim($('#smtp_server').val())],
		['smtp_port', String(smtpPort)],
		['smtp_user', $.trim($('#smtp_user').val())],
		['smtp_pass', secretValueForSubmit('smtp_pass')],
		['smtp_from', $.trim($('#smtp_from').val())],
		['smtp_to', $.trim($('#smtp_to').val())]
	];

	for (var i = 0; i < EVENT_KEYS.length; i++) {
		var ek = EVENT_KEYS[i];
		pairs.push([ek, $('#ev_' + ek).is(':checked') ? '1' : '0']);
	}

	var lines = [];
	for (var j = 0; j < pairs.length; j++) {
		var k = pairs[j][0];
		var v = String(pairs[j][1] === undefined || pairs[j][1] === null ? '' : pairs[j][1]);
		if (!noCtl(v)) {
			showMsg('err', tr('Control characters or newlines are not allowed in field: ', 'Недопустимые символы в поле: ') + k);
			return;
		}
		lines.push(k + '=' + v);
	}

	apiPost('nf_cfg', { action: 'notify_set_config', config: lines.join('\n') }, function(err, data) {
		if (err || (data && data.ok === false)) {
			showMsg('err', (data && data.error) || err || tr('Failed to save notification settings.', 'Не удалось сохранить настройки уведомлений.'));
			return;
		}
		showMsg('ok', tr('Notification settings saved.', 'Настройки уведомлений сохранены.'));
		loadConfig();
		loadStatus();
	});
}

function onTestChannel(channel) {
	clearMsg();
	apiPost('nf_test', { action: 'notify_test', channel: channel }, function(err, data) {
		if (err || (data && data.ok === false)) {
			showMsg('err', tr('Test failed (', 'Ошибка теста (') + channel + '): ' + ((data && data.error) || err || 'failed'));
			return;
		}
		showMsg('ok', tr('Test sent to channel: ', 'Тест отправлен в канал: ') + channel);
		loadLogs();
		loadStatus();
	});
}

function refreshAll() {
	loadStatus();
	loadConfig();
	loadLogs();
}

function schedulePoll() {
	if (nfState.pollTimer) { clearTimeout(nfState.pollTimer); nfState.pollTimer = null; }
	if (nfState.destroyed || document.hidden) return;
	var delay = nfState.backoffMs > 0 ? nfState.backoffMs : 12000;
	nfState.pollTimer = setTimeout(function() {
		if (nfState.destroyed || document.hidden) return;
		loadStatus();
		schedulePoll();
	}, delay);
}

function cleanup() {
	nfState.destroyed = true;
	if (nfState.pollTimer) { clearTimeout(nfState.pollTimer); nfState.pollTimer = null; }
	for (var k in nfState.xhrs) {
		if (Object.prototype.hasOwnProperty.call(nfState.xhrs, k)) {
			try { nfState.xhrs[k].abort(); } catch (e) {}
		}
	}
}

function bindEvents() {
	$('#nf_refresh_btn').on('click', refreshAll);
	$('#nf_save_btn').on('click', onSaveConfig);
	$('#nf_test_all_btn').on('click', function() { onTestChannel('all'); });
	$('#nf_logs_btn').on('click', loadLogs);
	$('.nf-test-btn').on('click', function() { onTestChannel($(this).attr('data-channel')); });
	$('.nf-clear-secret').on('click', function() {
		var f = $(this).attr('data-field');
		nfState.clearSecrets[f] = true;
		$('#' + f).val('');
		updateSecretPlaceholder(f);
	});
	for (var i = 0; i < SECRET_FIELDS.length; i++) {
		(function(f) {
			$('#' + f).on('input', function() {
				if ($(this).val() !== '') nfState.clearSecrets[f] = false;
			});
		})(SECRET_FIELDS[i]);
	}

	document.addEventListener('visibilitychange', function() {
		if (document.hidden) {
			if (nfState.pollTimer) { clearTimeout(nfState.pollTimer); nfState.pollTimer = null; }
		} else if (!nfState.destroyed) {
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
<input type="hidden" name="current_page" value="Tools_Notifications.asp">
<input type="hidden" name="next_page" value="Tools_Notifications.asp">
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
                      <div class="formfonttitle" data-en="Notification Hub" data-ru="Центр уведомлений">Notification Hub</div>
                      <div style="margin:10px 0 10px 5px;" class="splitLine"></div>

                      <div class="mg-banner">
                        <strong data-en="Privacy first:" data-ru="Конфиденциальность:">Privacy first:</strong>
                        <span data-en="Disabled by default. Zero data leaves the router until you explicitly enable notifications and configure a channel. Stored tokens and passwords are never echoed back to the browser — leave saved fields empty to keep them unchanged." data-ru="Отключено по умолчанию. Никакие данные не покидают роутер, пока вы явно не включите уведомления и не настроите канал. Сохранённые токены и пароли никогда не отображаются обратно в браузере — оставьте поле пустым, чтобы не менять значение.">Disabled by default. Zero data leaves the router until you explicitly enable notifications and configure a channel. Stored tokens and passwords are never echoed back to the browser — leave saved fields empty to keep them unchanged.</span>
                      </div>

                      <div id="nf_msg" class="mg-msg" role="status" aria-live="polite"></div>

                      <div class="mg-card">
                        <div class="mg-card-title">
                          <span data-en="Global Settings &amp; Status" data-ru="Общие настройки и состояние">Global Settings &amp; Status</span>
                          <button type="button" id="nf_refresh_btn" class="mg-btn mg-btn-sm" data-en="Refresh" data-ru="Обновить">Refresh</button>
                        </div>
                        <div class="mg-grid" style="margin-bottom:12px;">
                          <div class="mg-stat">
                            <div class="mg-stat-label" data-en="Status" data-ru="Состояние">Status</div>
                            <div class="mg-stat-val" id="nf_status_enabled">—</div>
                          </div>
                          <div class="mg-stat">
                            <div class="mg-stat-label" data-en="Active Channels" data-ru="Активные каналы">Active Channels</div>
                            <div class="mg-stat-val mg-mono" id="nf_active_channels">—</div>
                          </div>
                          <div class="mg-stat">
                            <div class="mg-stat-label" data-en="Last Sent" data-ru="Последняя отправка">Last Sent</div>
                            <div class="mg-stat-val mg-mono" id="nf_last_sent">—</div>
                          </div>
                          <div class="mg-stat">
                            <div class="mg-stat-label" data-en="Sent Count" data-ru="Отправлено">Sent Count</div>
                            <div class="mg-stat-val mg-mono" id="nf_sent_count">0</div>
                          </div>
                        </div>
                        <div class="mg-form-grid">
                          <label for="nf_enabled" data-en="Enable Notifications" data-ru="Включить уведомления">Enable Notifications</label>
                          <div>
                            <input type="checkbox" id="nf_enabled" />
                            <span class="mg-muted" data-en="Master switch for all alert channels" data-ru="Главный переключатель всех каналов оповещения">Master switch for all alert channels</span>
                          </div>
                          <label for="cooldown_sec" data-en="Cooldown (seconds)" data-ru="Пауза повторов (сек)">Cooldown (seconds)</label>
                          <input type="number" id="cooldown_sec" class="mg-input mg-input-sm" min="0" max="86400" value="300" />
                        </div>
                      </div>

                      <!-- Channel 1: Local Syslog -->
                      <div class="mg-channel">
                        <div class="mg-channel-head">
                          <label><input type="checkbox" id="syslog_enabled" /> <span data-en="1. Local Syslog" data-ru="1. Локальный Syslog">1. Local Syslog</span></label>
                          <button type="button" class="mg-btn mg-btn-sm nf-test-btn" data-channel="syslog" data-en="Test" data-ru="Тест">Test</button>
                        </div>
                        <div class="mg-muted" data-en="Writes events locally to the router system log. No external traffic." data-ru="Записывает события локально в системный журнал роутера. Без внешнего трафика.">Writes events locally to the router system log. No external traffic.</div>
                      </div>

                      <!-- Channel 2: ntfy -->
                      <div class="mg-channel">
                        <div class="mg-channel-head">
                          <label><input type="checkbox" id="ntfy_enabled" /> <span>2. ntfy</span></label>
                          <button type="button" class="mg-btn mg-btn-sm nf-test-btn" data-channel="ntfy" data-en="Test" data-ru="Тест">Test</button>
                        </div>
                        <div class="mg-form-grid">
                          <label for="ntfy_url" data-en="Server URL" data-ru="URL сервера">Server URL</label>
                          <input type="text" id="ntfy_url" class="mg-input" maxlength="512" data-ph-en="https://ntfy.sh" data-ph-ru="https://ntfy.sh" placeholder="https://ntfy.sh" />
                          <label for="ntfy_topic" data-en="Topic" data-ru="Топик">Topic</label>
                          <input type="text" id="ntfy_topic" class="mg-input" maxlength="128" data-ph-en="my-router-alerts" data-ph-ru="my-router-alerts" placeholder="my-router-alerts" />
                          <label for="ntfy_token" data-en="Access Token (optional)" data-ru="Токен доступа (опц.)">Access Token (optional)</label>
                          <div class="mg-secret-row">
                            <input type="password" id="ntfy_token" class="mg-input" maxlength="256" autocomplete="new-password" data-ph-en="Optional Bearer token" data-ph-ru="Необязательный Bearer-токен" placeholder="Optional Bearer token" />
                            <button type="button" id="ntfy_token_clear" class="mg-btn mg-btn-sm mg-btn-danger nf-clear-secret" data-field="ntfy_token" style="display:none;" data-en="Clear" data-ru="Очистить">Clear</button>
                          </div>
                        </div>
                      </div>

                      <!-- Channel 3: Gotify -->
                      <div class="mg-channel">
                        <div class="mg-channel-head">
                          <label><input type="checkbox" id="gotify_enabled" /> <span>3. Gotify</span></label>
                          <button type="button" class="mg-btn mg-btn-sm nf-test-btn" data-channel="gotify" data-en="Test" data-ru="Тест">Test</button>
                        </div>
                        <div class="mg-form-grid">
                          <label for="gotify_url" data-en="Server URL" data-ru="URL сервера">Server URL</label>
                          <input type="text" id="gotify_url" class="mg-input" maxlength="512" data-ph-en="https://gotify.example.com" data-ph-ru="https://gotify.example.com" placeholder="https://gotify.example.com" />
                          <label for="gotify_token" data-en="App Token" data-ru="Токен приложения">App Token</label>
                          <div class="mg-secret-row">
                            <input type="password" id="gotify_token" class="mg-input" maxlength="256" autocomplete="new-password" data-ph-en="Gotify application token" data-ph-ru="Токен приложения Gotify" placeholder="Gotify application token" />
                            <button type="button" id="gotify_token_clear" class="mg-btn mg-btn-sm mg-btn-danger nf-clear-secret" data-field="gotify_token" style="display:none;" data-en="Clear" data-ru="Очистить">Clear</button>
                          </div>
                        </div>
                      </div>

                      <!-- Channel 4: Custom Webhook -->
                      <div class="mg-channel">
                        <div class="mg-channel-head">
                          <label><input type="checkbox" id="webhook_enabled" /> <span data-en="4. Custom Webhook" data-ru="4. Пользовательский Webhook">4. Custom Webhook</span></label>
                          <button type="button" class="mg-btn mg-btn-sm nf-test-btn" data-channel="webhook" data-en="Test" data-ru="Тест">Test</button>
                        </div>
                        <div class="mg-form-grid">
                          <label for="webhook_url" data-en="Webhook URL" data-ru="URL Webhook">Webhook URL</label>
                          <input type="text" id="webhook_url" class="mg-input" maxlength="512" data-ph-en="https://hooks.example.com/router" data-ph-ru="https://hooks.example.com/router" placeholder="https://hooks.example.com/router" />
                          <label for="webhook_secret" data-en="Signing Secret (optional)" data-ru="Секрет подписи (опц.)">Signing Secret (optional)</label>
                          <div class="mg-secret-row">
                            <input type="password" id="webhook_secret" class="mg-input" maxlength="256" autocomplete="new-password" data-ph-en="Optional HMAC/header secret" data-ph-ru="Необязательный секрет HMAC/заголовка" placeholder="Optional HMAC/header secret" />
                            <button type="button" id="webhook_secret_clear" class="mg-btn mg-btn-sm mg-btn-danger nf-clear-secret" data-field="webhook_secret" style="display:none;" data-en="Clear" data-ru="Очистить">Clear</button>
                          </div>
                        </div>
                      </div>

                      <!-- Channel 5: SMTP Email -->
                      <div class="mg-channel">
                        <div class="mg-channel-head">
                          <label><input type="checkbox" id="smtp_enabled" /> <span data-en="5. SMTP Email" data-ru="5. Электронная почта (SMTP)">5. SMTP Email</span></label>
                          <button type="button" class="mg-btn mg-btn-sm nf-test-btn" data-channel="smtp" data-en="Test" data-ru="Тест">Test</button>
                        </div>
                        <div class="mg-form-grid">
                          <label for="smtp_server" data-en="SMTP Server" data-ru="SMTP-сервер">SMTP Server</label>
                          <input type="text" id="smtp_server" class="mg-input" maxlength="255" data-ph-en="smtp.example.com" data-ph-ru="smtp.example.com" placeholder="smtp.example.com" />
                          <label for="smtp_port" data-en="SMTP Port" data-ru="Порт SMTP">SMTP Port</label>
                          <input type="number" id="smtp_port" class="mg-input mg-input-sm" min="1" max="65535" value="587" />
                          <label for="smtp_user" data-en="Username" data-ru="Имя пользователя">Username</label>
                          <input type="text" id="smtp_user" class="mg-input" maxlength="255" autocomplete="off" />
                          <label for="smtp_pass" data-en="Password" data-ru="Пароль">Password</label>
                          <div class="mg-secret-row">
                            <input type="password" id="smtp_pass" class="mg-input" maxlength="256" autocomplete="new-password" data-ph-en="SMTP password / app password" data-ph-ru="Пароль SMTP / пароль приложения" placeholder="SMTP password / app password" />
                            <button type="button" id="smtp_pass_clear" class="mg-btn mg-btn-sm mg-btn-danger nf-clear-secret" data-field="smtp_pass" style="display:none;" data-en="Clear" data-ru="Очистить">Clear</button>
                          </div>
                          <label for="smtp_from" data-en="From Address" data-ru="Адрес отправителя">From Address</label>
                          <input type="text" id="smtp_from" class="mg-input" maxlength="255" data-ph-en="router@example.com" data-ph-ru="router@example.com" placeholder="router@example.com" />
                          <label for="smtp_to" data-en="To Address" data-ru="Адрес получателя">To Address</label>
                          <input type="text" id="smtp_to" class="mg-input" maxlength="255" data-ph-en="admin@example.com" data-ph-ru="admin@example.com" placeholder="admin@example.com" />
                        </div>
                      </div>

                      <div class="mg-card">
                        <div class="mg-card-title" data-en="Event Triggers" data-ru="События для уведомлений">Event Triggers</div>
                        <div class="mg-event-grid">
                          <label class="mg-event-item"><input type="checkbox" id="ev_wan_down" /> <span data-en="WAN disconnected (wan_down)" data-ru="Отключение WAN (wan_down)">WAN disconnected (wan_down)</span></label>
                          <label class="mg-event-item"><input type="checkbox" id="ev_wan_up" /> <span data-en="WAN connected (wan_up)" data-ru="Подключение WAN (wan_up)">WAN connected (wan_up)</span></label>
                          <label class="mg-event-item"><input type="checkbox" id="ev_vpn_down" /> <span data-en="VPN down (vpn_down)" data-ru="Сбой VPN (vpn_down)">VPN down (vpn_down)</span></label>
                          <label class="mg-event-item"><input type="checkbox" id="ev_dns_error" /> <span data-en="DNS error (dns_error)" data-ru="Ошибка DNS (dns_error)">DNS error (dns_error)</span></label>
                          <label class="mg-event-item"><input type="checkbox" id="ev_service_error" /> <span data-en="Service error (service_error)" data-ru="Сбой сервиса (service_error)">Service error (service_error)</span></label>
                          <label class="mg-event-item"><input type="checkbox" id="ev_usb_event" /> <span data-en="USB event (usb_event)" data-ru="Событие USB (usb_event)">USB event (usb_event)</span></label>
                          <label class="mg-event-item"><input type="checkbox" id="ev_overheat" /> <span data-en="Overheat warning (overheat)" data-ru="Перегрев (overheat)">Overheat warning (overheat)</span></label>
                          <label class="mg-event-item"><input type="checkbox" id="ev_update_available" /> <span data-en="Update available (update_available)" data-ru="Доступно обновление (update_available)">Update available (update_available)</span></label>
                        </div>
                        <div class="mg-btn-row">
                          <button type="button" id="nf_save_btn" class="mg-btn mg-btn-primary" data-en="Save Settings" data-ru="Сохранить настройки">Save Settings</button>
                          <button type="button" id="nf_test_all_btn" class="mg-btn" data-en="Test All Channels" data-ru="Проверить все каналы">Test All Channels</button>
                        </div>
                      </div>

                      <div class="mg-card">
                        <div class="mg-card-title">
                          <span data-en="Notification Log (Redacted)" data-ru="Журнал уведомлений (без секретов)">Notification Log (Redacted)</span>
                          <button type="button" id="nf_logs_btn" class="mg-btn mg-btn-sm" data-en="Refresh Logs" data-ru="Обновить журнал">Refresh Logs</button>
                        </div>
                        <div class="mg-muted" style="margin-bottom:6px;" data-en="Logs are stored in RAM tmpfs and capped at 200 lines to conserve JFFS flash and memory." data-ru="Журнал хранится в RAM tmpfs и ограничен 200 строками для экономии flash-памяти JFFS и ОЗУ.">Logs are stored in RAM tmpfs and capped at 200 lines to conserve JFFS flash and memory.</div>
                        <pre id="nf_logs" class="mg-log mg-mono">—</pre>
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
