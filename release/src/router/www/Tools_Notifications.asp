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
	--mag-radius: var(--wm-radius-sm, 2px);
	--mag-radius-lg: var(--wm-radius, 4px);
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
	border-radius: var(--mag-radius-lg);
	padding: 14px;
	margin-bottom: 12px;
}
.mg-channel {
	background: var(--mg-surface);
	border: 1px solid var(--mg-border);
	border-radius: var(--mag-radius-lg);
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
	border-radius: var(--mag-radius);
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
	border-radius: var(--mag-radius);
	background: var(--mg-surface-alt);
	cursor: pointer;
}
.mg-stat {
	background: var(--mg-surface-alt);
	border: 1px solid var(--mg-border);
	border-radius: var(--mag-radius);
	padding: 8px 10px;
}
.mg-stat-label { font-size: 11px; color: var(--mg-muted); margin-bottom: 4px; }
.mg-stat-val { font-size: 13px; font-weight: 600; word-break: break-word; }
.mg-badge {
	display: inline-block;
	padding: 2px 8px;
	border-radius: var(--mag-radius-lg);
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
	border-radius: var(--mag-radius);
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
	border-radius: var(--mag-radius);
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
	border-radius: var(--mag-radius);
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
	border-radius: var(--mag-radius);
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
	configReady: false,
	webhookUrl: '',
	savedSecrets: {},
	testJob: null,
	testTimer: null,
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
	if (s.length > 512 || /[\s"'@$\x60;|&\\<>\x00-\x1f\x7f]/.test(s)) return false;
	if (/^https:\/\/[^/?#]+/.test(s)) return true;
	var m = /^http:\/\/([0-9]+(?:\.[0-9]+){3})(?::[0-9]+)?(?:[/?]|$)/.exec(s);
	if (!m) return false;
	var ip = m[1].split('.');
	for (var i = 0; i < ip.length; i++) {
		if (Number(ip[i]) > 255 || (ip[i].length > 1 && ip[i][0] === '0')) return false;
	}
	return ip[0] === '10' || (ip[0] === '172' && +ip[1] >= 16 && +ip[1] <= 31) ||
		(ip[0] === '192' && ip[1] === '168');
}

function noCtl(s) {
	return !/[\r\n\x00-\x1f\x7f]/.test(String(s || ''));
}

function loadStatus() {
	apiGet('nf_status', { action: 'notify_status' }, function(err, data) {
		var cfg = data && data.config;
		if (err || !cfg || data.ok === false) {
			nfState.backoffMs = Math.min(Math.max(nfState.backoffMs * 2, 12000), 60000);
			schedulePoll();
			showMsg('err', (data && data.error) || tr('Failed to read notification status.', 'Не удалось получить статус уведомлений.'));
			return;
		}
		nfState.backoffMs = 0;
		schedulePoll();
		var enabled = isTruthy(cfg.enabled);
		setBadge('nf_status_enabled', enabled ? 'mg-ok' : 'mg-warn', enabled ? tr('Enabled', 'Включены') : tr('Disabled', 'Отключены'));
		var channels = ['syslog', 'ntfy', 'gotify', 'webhook', 'smtp'].filter(function(k) {
			return enabled && cfg[k] && isTruthy(cfg[k].enabled);
		});
		$('#nf_active_channels').text(channels.length ? channels.join(', ') : tr('None', 'Нет'));
		var last = data.last_sent || {}, latest = 0, eventName = '';
		for (var i = 0; i < EVENT_KEYS.length; i++) {
			var key = EVENT_KEYS[i], ts = Number(last[key]);
			if (isFinite(ts) && ts > latest) { latest = ts; eventName = key; }
		}
		$('#nf_last_sent').text(latest ? eventName + ': ' + new Date(latest * 1000).toLocaleString() : tr('Never', 'Не отправлялось'));
		$('#nf_cooldown').text(cfg.cooldown_sec + tr(' s', ' с'));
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

function setConfigReady(ready) {
	nfState.configReady = ready;
	$('#nf_save_btn').prop('disabled', !ready);
}

function renderConfig(data) {
	var cfg = data && (data.config || data);
	if (!cfg || data.ok === false || !cfg.events || !cfg.syslog || !cfg.ntfy ||
		!cfg.gotify || !cfg.webhook || !cfg.smtp) return false;
	$('#nf_enabled').prop('checked', isTruthy(cfg.enabled));
	$('#cooldown_sec').val(String(cfg.cooldown_sec === undefined ? 300 : cfg.cooldown_sec));
	$('#syslog_enabled').prop('checked', isTruthy(cfg.syslog.enabled));
	$('#ntfy_enabled').prop('checked', isTruthy(cfg.ntfy.enabled));
	$('#ntfy_url').val(cfg.ntfy.url || '');
	$('#ntfy_topic').val(cfg.ntfy.topic || '');
	$('#gotify_enabled').prop('checked', isTruthy(cfg.gotify.enabled));
	$('#gotify_url').val(cfg.gotify.url || '');
	$('#webhook_enabled').prop('checked', isTruthy(cfg.webhook.enabled));
	nfState.webhookUrl = cfg.webhook.url || '';
	$('#webhook_url').val(nfState.webhookUrl);
	$('#smtp_enabled').prop('checked', isTruthy(cfg.smtp.enabled));
	$('#smtp_server').val(cfg.smtp.server || '');
	$('#smtp_port').val(String(cfg.smtp.port || 465));
	$('#smtp_user').val(cfg.smtp.user || '');
	$('#smtp_from').val(cfg.smtp.from || '');
	$('#smtp_to').val(cfg.smtp.to || '');
	nfState.savedSecrets = {
		ntfy_token: isTruthy(cfg.ntfy.token_configured),
		gotify_token: isTruthy(cfg.gotify.token_configured),
		webhook_secret: isTruthy(cfg.webhook.secret_configured),
		smtp_pass: isTruthy(cfg.smtp.pass_configured)
	};
	for (var i = 0; i < SECRET_FIELDS.length; i++) {
		var k = SECRET_FIELDS[i];
		nfState.clearSecrets[k] = false;
		$('#' + k).val('');
		updateSecretPlaceholder(k);
	}
	for (var j = 0; j < EVENT_KEYS.length; j++) {
		var key = EVENT_KEYS[j];
		$('#ev_' + key).prop('checked', isTruthy(cfg.events[key]));
	}
	setConfigReady(true);
	return true;
}

function loadConfig() {
	if (nfState.inFlight.nf_cfg) return;
	setConfigReady(false);
	apiGet('nf_config', { action: 'notify_config' }, function(err, data) {
		if (err || !renderConfig(data)) {
			showMsg('err', tr('Unable to load settings. Refresh before saving.', 'Не удалось загрузить настройки. Обновите их перед сохранением.'));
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
	return '__KEEP__';
}

function onSaveConfig() {
	if (!nfState.configReady || nfState.inFlight.nf_cfg) return;
	clearMsg();
	var cd = $.trim($('#cooldown_sec').val());
	if (!/^\d+$/.test(cd) || +cd > 86400) {
		showMsg('err', tr('Cooldown must be 0–86400 seconds.', 'Период подавления повторов: 0–86400 сек.'));
		return;
	}
	var ntfyUrl = $.trim($('#ntfy_url').val());
	var gotifyUrl = $.trim($('#gotify_url').val());
	var webhookUrl = $.trim($('#webhook_url').val());
	var keepWebhook = webhookUrl === nfState.webhookUrl;
	if (!validOptionalUrl(ntfyUrl) || !validOptionalUrl(gotifyUrl) || (!keepWebhook && !validOptionalUrl(webhookUrl))) {
		showMsg('err', tr('Use an HTTPS URL without @. HTTP is allowed only for a private LAN IPv4 address.',
			'Используйте HTTPS без @. HTTP разрешён только для частного IPv4-адреса локальной сети.'));
		return;
	}
	if (!keepWebhook && /\?\*\*\*$/.test(webhookUrl)) {
		showMsg('err', tr('Enter the complete webhook URL including its query.', 'Введите полный URL вебхука с параметрами запроса.'));
		return;
	}
	var topic = $.trim($('#ntfy_topic').val());
	if (!/^[A-Za-z0-9._-]{0,64}$/.test(topic)) {
		showMsg('err', tr('ntfy topic: up to 64 letters, digits, dot, _ or -.', 'Топик ntfy: до 64 символов (латиница, цифры, точка, _ или -).'));
		return;
	}
	var smtpPort = $.trim($('#smtp_port').val() || '465');
	if (!/^\d+$/.test(smtpPort) || +smtpPort < 1 || +smtpPort > 65535) {
		showMsg('err', tr('SMTP port must be 1–65535.', 'Порт SMTP должен быть в диапазоне 1–65535.'));
		return;
	}

	var pairs = [
		['enabled', $('#nf_enabled').is(':checked') ? '1' : '0'],
		['cooldown_sec', String(cd)],
		['syslog_enabled', $('#syslog_enabled').is(':checked') ? '1' : '0'],
		['ntfy_enabled', $('#ntfy_enabled').is(':checked') ? '1' : '0'],
		['ntfy_url', ntfyUrl],
		['ntfy_topic', topic],
		['ntfy_token', secretValueForSubmit('ntfy_token')],
		['gotify_enabled', $('#gotify_enabled').is(':checked') ? '1' : '0'],
		['gotify_url', gotifyUrl],
		['gotify_token', secretValueForSubmit('gotify_token')],
		['webhook_enabled', $('#webhook_enabled').is(':checked') ? '1' : '0'],
		['webhook_url', keepWebhook ? '__KEEP__' : webhookUrl],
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
		pairs.push(['ev_' + ek, $('#ev_' + ek).is(':checked') ? '1' : '0']);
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

	setConfigReady(false);
	apiPost('nf_cfg', { action: 'notify_set_config', config: lines.join('\n') }, function(err, data) {
		if (err || !renderConfig(data)) {
			setConfigReady(true);
			showMsg('err', (data && data.error) || err || tr('Failed to save notification settings.', 'Не удалось сохранить настройки уведомлений.'));
			return;
		}
		showMsg('ok', tr('Notification settings saved.', 'Настройки уведомлений сохранены.'));
		loadStatus();
	});
}

function testBusy(active) {
	$('.nf-test-btn, #nf_test_all_btn').prop('disabled', active);
}

function scheduleTestPoll() {
	clearTimeout(nfState.testTimer);
	if (!nfState.testJob || nfState.destroyed || document.hidden) return;
	nfState.testTimer = setTimeout(function() {
		var job = nfState.testJob;
		if (!job || nfState.destroyed || document.hidden) return;
		apiGet('nf_job', { action: 'job_status', job_id: job.id }, function(err, d) {
			if (job !== nfState.testJob) return;
			if (err) {
				job.delay = Math.min(job.delay * 2, 30000);
				showMsg('warn', tr('Waiting for test status…', 'Ожидание результата теста…'));
				scheduleTestPoll();
				return;
			}
			job.delay = 3000;
			if (d && d.ok !== false && d.state === 'running') { scheduleTestPoll(); return; }
			nfState.testJob = null;
			testBusy(false);
			var log = $.trim(String((d && d.log) || ''));
			var result = parseJsonSafe(log.split(/\r?\n/).pop());
			if (!d || d.ok === false || d.state !== 'ok' || !result ||
				!(result.sent > 0) || !Array.isArray(result.errors) || result.errors.length) {
				var reason = (d && d.error) || (result && Array.isArray(result.errors) && result.errors.join(', ')) ||
					(result && result.sent === 0 ? tr('No channel sent a message.', 'Ни один канал не отправил сообщение.') : log);
				showMsg('err', tr('Test failed: ', 'Ошибка теста: ') + (reason || job.channel));
			} else {
				showMsg('ok', tr('Test sent. Channels: ', 'Тест отправлен. Каналов: ') + result.sent);
			}
			loadLogs();
			loadStatus();
		});
	}, nfState.testJob.delay);
}

function onTestChannel(channel) {
	if (nfState.testJob || nfState.inFlight.nf_test) return;
	testBusy(true);
	showMsg('warn', tr('Testing saved settings…', 'Тест сохранённых настроек…'));
	apiPost('nf_test', { action: 'notify_test_start', channel: channel }, function(err, data) {
		if (err || !data || data.ok !== true || !data.job_id) {
			testBusy(false);
			showMsg('err', tr('Test failed (', 'Ошибка теста (') + channel + '): ' + ((data && data.error) || err || tr('No job ID.', 'Нет ID задания.')));
			return;
		}
		nfState.testJob = { id: data.job_id, channel: channel, delay: 3000 };
		scheduleTestPoll();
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
	}, delay);
}

function cleanup() {
	nfState.destroyed = true;
	clearTimeout(nfState.testTimer);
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
			clearTimeout(nfState.pollTimer);
			clearTimeout(nfState.testTimer);
		} else if (!nfState.destroyed) {
			loadStatus();
			scheduleTestPoll();
		}
	});
	window.addEventListener('pagehide', cleanup);
	window.addEventListener('pageshow', function(event) {
		if (!event.persisted) return;
		nfState.destroyed = false;
		testBusy(!!nfState.testJob);
		if (!nfState.configReady) loadConfig();
		loadStatus();
		scheduleTestPoll();
	});
}

function initial() {
	if (based_modelid != 'RT-BE58U' || re_mode == '1') {
		location.replace('/index.asp');
		return;
	}
	show_menu();
	applyI18n();
	bindEvents();
	refreshAll();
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
                          <a href="Tools_ServiceCenter.asp#notify-hub" class="mg-btn mg-btn-sm" data-en="Service Center" data-ru="Центр сервисов">Service Center</a>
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
                            <div class="mg-stat-label" data-en="Active cooldown" data-ru="Текущая пауза">Active cooldown</div>
                            <div class="mg-stat-val mg-mono" id="nf_cooldown">—</div>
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
                          <input type="text" id="ntfy_topic" class="mg-input" maxlength="64" data-ph-en="my-router-alerts" data-ph-ru="my-router-alerts" placeholder="my-router-alerts" />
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
                          <input type="number" id="smtp_port" class="mg-input mg-input-sm" min="1" max="65535" value="465" />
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
                          <button type="button" id="nf_save_btn" disabled="disabled" class="mg-btn mg-btn-primary" data-en="Save Settings" data-ru="Сохранить настройки">Save Settings</button>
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
