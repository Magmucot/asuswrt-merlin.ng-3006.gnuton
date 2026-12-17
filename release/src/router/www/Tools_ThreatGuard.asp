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
	border-radius: var(--mag-radius);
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
	grid-template-columns: 200px 1fr;
	gap: 8px 12px;
	align-items: center;
}
.mg-input, .mg-select, .mg-textarea {
	width: 100%;
	padding: 6px 8px;
	border: 1px solid var(--mg-border);
	border-radius: var(--mag-radius);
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
	border-radius: var(--mag-radius);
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
.mg-details {
	background: var(--mg-surface);
	border: 1px solid var(--mg-border);
	border-radius: var(--mag-radius-lg);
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
	configLoaded: false,
	listsLoaded: false,
	urlhausClear: false,
	busy: false,
	jobId: '',
	jobTimer: null,
	jobDelay: 3000,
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

function updateButtons() {
	var locked = tgState.busy || Boolean(tgState.jobId);
	$('#tg_enable_btn, #tg_disable_btn, #tg_update_btn').prop('disabled', locked);
	$('#tg_refresh_btn').prop('disabled', tgState.busy);
	$('#tg_save_cfg_btn').prop('disabled', locked || !tgState.configLoaded);
	$('#tg_save_lists_btn').prop('disabled', locked || !tgState.listsLoaded);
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

function apiPost(params, cb) {
	if (tgState.destroyed || tgState.busy || tgState.jobId) return;
	if ($.param(params).length > 32768) {
		showMsg('err', tr('Request exceeds 32 KiB. Shorten the lists.', 'Запрос превышает 32 КиБ. Сократите списки.'));
		return;
	}
	tgState.busy = true;
	updateButtons();
	// Aborting a POST cannot undo a mutation. Keep the job ID across bfcache.
	$.ajax({
		url: '/magmucot_api.cgi', type: 'POST', data: params, cache: false,
		timeout: 25000, dataType: 'json'
	}).done(function(data) {
		if (!data || data.ok !== true) {
			showMsg('err', (data && data.error) || tr('Operation failed.', 'Операция не выполнена.'));
			return;
		}
		cb(data);
	}).fail(function() {
		showMsg('err', tr('Could not confirm the operation. Refresh before retrying.', 'Не удалось подтвердить результат. Обновите статус перед повтором.'));
	}).always(function() {
		tgState.busy = false;
		updateButtons();
	});
}

function setBadge(elId, cls, text) {
	$('#' + elId).html('<span class="mg-badge ' + escHtml(cls) + '">' + escHtml(text) + '</span>');
}

function isTruthy(v) {
	return v === true || v === 1 || v === '1' || v === 'true' || v === 'yes';
}

function loadStatus() {
	if (document.hidden) return;
	apiGet('tg_status', { action: 'threat_status' }, function(err, data) {
		if (err || !data || data.ok !== true) {
			tgState.backoffMs = Math.min((tgState.backoffMs || 10000) * 2, 60000);
			showMsg('err', (data && data.error) || tr('Could not read status. Retrying…', 'Не удалось получить статус. Повтор…'));
		} else {
			tgState.backoffMs = 0;
			var active = isTruthy(data.active);
			var enabled = isTruthy(data.enabled);
			setBadge('tg_enabled', active ? 'mg-ok' : 'mg-warn', active ? tr('Active', 'Активна') :
				(enabled ? tr('Enabled, inactive', 'Включена, но не работает') : tr('Disabled', 'Отключена')));
			var updated = Number(data.last_update);
			$('#tg_last_update').text(updated > 0 ? new Date(updated * 1000).toLocaleString(IS_RU ? 'ru-RU' : 'en-US') : tr('Never', 'Не выполнялось'));
			$('#tg_count_v4').text(String(data.entries_v4));
			$('#tg_count_v6').text(String(data.entries_v6));
			$('#tg_custom_counts').text((Number(data.allow_v4) + Number(data.allow_v6)) + ' / ' + (Number(data.deny_v4) + Number(data.deny_v6)));
			setBadge('tg_update_state', data.error ? 'mg-danger' : (data.note || !updated ? 'mg-warn' : 'mg-ok'),
				data.error ? tr('Failed', 'Ошибка') : (data.note ? tr('See note', 'См. примечание') : (updated ? tr('OK', 'Успешно') : '—')));
			$('#tg_update_error').text(data.error || '').toggle(Boolean(data.error));
			$('#tg_note').text(data.note || '').toggle(Boolean(data.note));
		}
		schedulePoll();
	});
}

function loadConfig(onlyLists) {
	if (tgState.destroyed || tgState.inFlight.tg_config) return;
	if (!onlyLists) tgState.configLoaded = false;
	tgState.listsLoaded = false;
	updateButtons();
	apiGet('tg_config', { action: 'threat_config' }, function(err, cfg) {
		if (err || !cfg || cfg.ok !== true) {
			showMsg('err', (cfg && cfg.error) || tr('Could not read settings. Refresh to retry.', 'Не удалось прочитать настройки. Нажмите «Обновить».'));
			return;
		}
		if (!onlyLists) {
			$('#fd_spamhaus_drop').prop('checked', isTruthy(cfg.spamhaus_drop));
			$('#fd_ipv6').prop('checked', isTruthy(cfg.ipv6));
			$('#fd_log_drops').prop('checked', isTruthy(cfg.log_drops));
			$('#fd_firehol_l1').prop('checked', isTruthy(cfg.firehol_l1));
			$('#fd_feodo').prop('checked', isTruthy(cfg.abusech_feodo));
			var available = isTruthy(cfg.urlhaus_available);
			$('#fd_urlhaus').prop('checked', isTruthy(cfg.abusech_urlhaus)).prop('disabled', !available && !isTruthy(cfg.abusech_urlhaus));
			$('#fd_urlhaus_unavailable').toggle(!available);
			$('#fd_urlhaus_key').toggle(available);
			keyStatus(isTruthy(cfg.urlhaus_key_set));
			$('#tg_maxelem_v4').val(cfg.maxelem4);
			$('#tg_maxelem_v6').val(cfg.maxelem6);
			tgState.configLoaded = true;
		}
		tgState.listsLoaded = !cfg.lists_omitted && typeof cfg.allowlist === 'string' && typeof cfg.denylist === 'string';
		$('#tg_allowlist').prop('disabled', !tgState.listsLoaded).val(tgState.listsLoaded ? cfg.allowlist : '');
		$('#tg_denylist').prop('disabled', !tgState.listsLoaded).val(tgState.listsLoaded ? cfg.denylist : '');
		$('#tg_lists_unavailable').toggle(!tgState.listsLoaded);
		updateButtons();
	});
}

function keyStatus(saved) {
	tgState.urlhausClear = false;
	$('#fd_urlhaus_key').val('').attr('placeholder', saved ?
		tr('Saved. Leave blank to keep.', 'Сохранён. Пустое поле оставит ключ без изменений.') : 'Abuse.ch Auth-Key');
	$('#fd_urlhaus_clear').toggle(saved);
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

function validCidrList(raw, prefix) {
	var lines = String(raw || '').split(/\r?\n/);
	var types = { 4: [], 6: [] };
	for (var i = 0; i < lines.length; i++) {
		var ln = $.trim(lines[i].replace(/[;#].*$/, ''));
		if (!ln) continue;
		var parts = ln.split('/');
		var ip = parts[0];
		var v6 = ip.indexOf(':') !== -1;
		var valid = parts.length === 1 || (parts.length === 2 && /^\d{1,3}$/.test(parts[1]) &&
			Number(parts[1]) >= (v6 ? 16 : 8) && Number(parts[1]) <= (v6 ? 128 : 32));
		if (v6) {
			var halves = ip.split('::');
			var groups = halves.filter(Boolean).join(':').split(':');
			valid = valid && halves.length <= 2 && (halves.length === 2 ? groups.length < 8 : groups.length === 8) &&
				groups.every(function (s) { return /^[0-9a-f]{1,4}$/i.test(s); });
		} else {
			var octets = ip.split('.');
			valid = valid && octets.length === 4 && octets.every(function (s) { return /^\d{1,3}$/.test(s) && Number(s) <= 255; }) &&
				(parts.length === 1 || parts[1].length <= 2);
		}
		if (!valid) return { ok: false, bad: ln };
		types[v6 ? 6 : 4].push(ln);
	}
	// Every family must be present: a bare prefix clears a previously saved list.
	var result = [];
	[4, 6].forEach(function(family) {
		var values = types[family];
		if (!values.length) values.push('');
		values.forEach(function (value) { result.push(prefix + family + ':' + value); });
	});
	return { ok: true, lines: result };
}

function onSimpleAction(action, okMsg) {
	clearMsg();
	apiPost({ action: action }, function() {
		showMsg('ok', okMsg);
		loadStatus();
	});
}

function onSaveConfig() {
	if (!tgState.configLoaded) return;
	clearMsg();
	var mv4 = $('#tg_maxelem_v4').val();
	var mv6 = $('#tg_maxelem_v6').val();
	if (!/^\d+$/.test(mv4) || Number(mv4) < 1024 || Number(mv4) > 262144) {
		showMsg('err', tr('IPv4 max elements must be 1024–262144.', 'Лимит IPv4: 1024–262144 элементов.'));
		return;
	}
	if (!/^\d+$/.test(mv6) || Number(mv6) < 256 || Number(mv6) > 65536) {
		showMsg('err', tr('IPv6 max elements must be 256–65536.', 'Лимит IPv6: 256–65536 элементов.'));
		return;
	}
	var keyVal = $('#fd_urlhaus_key').val() || '';
	if (keyVal && !/^[A-Za-z0-9_-]{1,128}$/.test(keyVal)) {
		showMsg('err', tr('Invalid Auth-Key.', 'Неверный формат Auth-Key.'));
		return;
	}
	// Enable and disable have separate actions that also change live state.
	var lines = [
		'spamhaus_drop=' + Number($('#fd_spamhaus_drop').prop('checked')),
		'firehol_l1=' + Number($('#fd_firehol_l1').prop('checked')),
		'abusech_feodo=' + Number($('#fd_feodo').prop('checked')),
		'abusech_urlhaus=' + Number($('#fd_urlhaus').prop('checked')),
		'ipv6=' + Number($('#fd_ipv6').prop('checked')),
		'log_drops=' + Number($('#fd_log_drops').prop('checked')),
		'maxelem4=' + Number(mv4),
		'maxelem6=' + Number(mv6)
	];
	var keyChanged = Boolean(keyVal || tgState.urlhausClear);
	if (keyChanged) lines.push('urlhaus_key=' + keyVal);
	apiPost({ action: 'threat_set_config', config: lines.join('\n') + '\n' }, function() {
		if (keyChanged && $('#fd_urlhaus_key').val() === keyVal) keyStatus(Boolean(keyVal));
		showMsg('ok', tr('Settings saved. Update now to apply feed changes.', 'Настройки сохранены. Обновите списки, чтобы применить изменения источников.'));
		loadStatus();
	});
}

function onSaveLists() {
	if (!tgState.listsLoaded) return;
	clearMsg();
	var allowRes = validCidrList($('#tg_allowlist').val(), 'allow');
	var denyRes = validCidrList($('#tg_denylist').val(), 'deny');
	if (!allowRes.ok || !denyRes.ok) {
		showMsg('err', tr('Invalid IP/CIDR: ', 'Некорректный IP/CIDR: ') + (allowRes.bad || denyRes.bad));
		return;
	}
	var payload = allowRes.lines.concat(denyRes.lines).join('\n') + '\n';
	apiPost({ action: 'threat_set_lists', config: payload }, function(data) {
		var all = data.accepted === data.submitted;
		showMsg(all ? 'ok' : 'warn', tr('Saved entries: ', 'Сохранено записей: ') + data.accepted + ' / ' + data.submitted +
			(all ? '' : tr('. Duplicates, protected or invalid ranges are omitted.', '. Дубли, защищённые и некорректные сети исключены.')));
		loadConfig(true);
		loadStatus();
	});
}

function startUpdate() {
	clearMsg();
	apiPost({ action: 'threat_update_start' }, function(data) {
		if (!data.job_id) {
			showMsg('err', tr('No update ID received. Refresh status.', 'Номер задания не получен. Обновите статус.'));
			return;
		}
		tgState.jobId = data.job_id;
		tgState.jobDelay = 3000;
		showMsg('ok', tr('Updating blocklists…', 'Обновление списков…'));
		scheduleJob();
	});
}

function scheduleJob() {
	if (tgState.jobTimer) clearTimeout(tgState.jobTimer);
	if (!tgState.jobId || document.hidden || tgState.destroyed) return;
	tgState.jobTimer = setTimeout(function() {
		tgState.jobTimer = null;
		if (document.hidden || tgState.destroyed) return;
		apiGet('tg_job', { action: 'job_status', job_id: tgState.jobId }, function(err, data) {
			if (err || !data) {
				tgState.jobDelay = Math.min(30000, tgState.jobDelay * 2);
				showMsg('warn', tr('Update status unknown. Retrying…', 'Статус обновления неизвестен. Повтор…'));
				scheduleJob();
				return;
			}
			if (data.ok !== false && data.state === 'running') {
				tgState.jobDelay = 3000;
				showMsg('ok', tr('Updating blocklists…', 'Обновление списков…'));
				scheduleJob();
				return;
			}
			tgState.jobId = '';
			updateButtons();
			if (data.ok !== false && data.state === 'ok') {
				showMsg('ok', tr('Blocklist update complete. Check notes below.', 'Обновление завершено. Проверьте примечания ниже.'));
			} else {
				showMsg('err', data.log || data.error || tr('Blocklist update failed.', 'Ошибка обновления списков.'));
			}
			loadStatus();
			loadLogs();
		});
	}, tgState.jobDelay);
}

function refreshAll() {
	loadStatus();
	loadConfig(false);
	loadLogs();
}

function schedulePoll() {
	if (tgState.pollTimer) { clearTimeout(tgState.pollTimer); tgState.pollTimer = null; }
	if (tgState.destroyed || document.hidden) return;
	var delay = tgState.backoffMs > 0 ? tgState.backoffMs : 10000;
	tgState.pollTimer = setTimeout(function() {
		tgState.pollTimer = null;
		if (tgState.destroyed || document.hidden) return;
		loadStatus();
	}, delay);
}

function cleanup() {
	tgState.destroyed = true;
	if (tgState.jobTimer) { clearTimeout(tgState.jobTimer); tgState.jobTimer = null; }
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
	$('#tg_update_btn').on('click', startUpdate);
	$('#tg_refresh_btn').on('click', refreshAll);
	$('#tg_save_cfg_btn').on('click', onSaveConfig);
	$('#tg_save_lists_btn').on('click', onSaveLists);
	$('#tg_logs_btn').on('click', loadLogs);
	$('#fd_urlhaus_clear').on('click', function() {
		tgState.urlhausClear = true;
		$('#fd_urlhaus_key').val('').attr('placeholder', tr('Will be cleared on Save', 'Будет очищен при сохранении'));
		$(this).hide();
	});
	$('#fd_urlhaus_key').on('input', function() {
		if ($(this).val() !== '') tgState.urlhausClear = false;
	});

	function visibility() {
		if (document.hidden) {
			if (tgState.pollTimer) { clearTimeout(tgState.pollTimer); tgState.pollTimer = null; }
			if (tgState.jobTimer) { clearTimeout(tgState.jobTimer); tgState.jobTimer = null; }
		} else if (!tgState.destroyed) {
			loadStatus();
			scheduleJob();
		}
	}
	document.addEventListener('visibilitychange', visibility);
	window.addEventListener('pagehide', cleanup);
	window.addEventListener('pageshow', function(event) {
		if (!event.persisted) return;
		tgState.destroyed = false;
		if (!tgState.configLoaded || !tgState.listsLoaded) loadConfig(tgState.configLoaded);
		visibility();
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
	updateButtons();
	refreshAll();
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

                      <div id="tg_update_error" class="mg-banner mg-banner-danger" style="display:none;"></div>
                      <div id="tg_note" class="mg-banner" style="display:none;"></div>
                      <div id="tg_msg" class="mg-msg" role="status" aria-live="polite"></div>

                      <div class="mg-card">
                        <div class="mg-card-title">
                          <span data-en="Protection Status" data-ru="Состояние защиты">Protection Status</span>
                          <a href="Tools_ServiceCenter.asp#threat-guard" class="mg-btn mg-btn-sm" data-en="Service Center" data-ru="Центр сервисов">Service Center</a>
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
                            <div class="mg-stat-label" data-en="Custom allow / deny" data-ru="Разрешено / запрещено вручную">Custom allow / deny</div>
                            <div class="mg-stat-val mg-mono" id="tg_custom_counts">—</div>
                          </div>
                          <div class="mg-stat">
                            <div class="mg-stat-label" data-en="Last update result" data-ru="Результат обновления">Last update result</div>
                            <div class="mg-stat-val" id="tg_update_state">—</div>
                          </div>
                        </div>
                        <div class="mg-btn-row">
                          <button type="button" id="tg_enable_btn" class="mg-btn mg-btn-primary" data-en="Enable" data-ru="Включить">Enable</button>
                          <button type="button" id="tg_disable_btn" class="mg-btn mg-btn-danger" data-en="Disable" data-ru="Отключить">Disable</button>
                          <button type="button" id="tg_update_btn" class="mg-btn" data-en="Update Now" data-ru="Обновить сейчас">Update Now</button>
                        </div>
                      </div>

                      <details class="mg-details">
                        <summary data-en="Feed Sources, Attribution &amp; Limits" data-ru="Источники списков, лицензии и лимиты памяти">Feed Sources, Attribution &amp; Limits</summary>
                        <div class="mg-details-body">
                          <div class="mg-feed-item">
                            <input type="checkbox" id="fd_spamhaus_drop" />
                            <div class="mg-feed-meta">
                              <div class="mg-feed-name">Spamhaus DROP / DROPv6</div>
                              <div class="mg-feed-note" data-en="Free for use with attribution to Spamhaus (spamhaus.org/drop). Blocks hijacked/malicious netblocks." data-ru="Бесплатно с указанием авторства Spamhaus (spamhaus.org/drop). Блокирует скомпрометированные сети.">Free for use with attribution to Spamhaus (spamhaus.org/drop). Blocks hijacked/malicious netblocks.</div>
                            </div>
                          </div>
                          <div class="mg-feed-item">
                            <input type="checkbox" id="fd_ipv6" />
                            <div class="mg-feed-meta">
                              <label for="fd_ipv6" class="mg-feed-name" data-en="IPv6 protection" data-ru="Защита IPv6">IPv6 protection</label>
                              <div class="mg-feed-note" data-en="Includes DROPv6 when Spamhaus is enabled. To apply an IPv6 change while active, save, then disable and re-enable Threat Guard. Protection pauses briefly." data-ru="Включает DROPv6, если выбран Spamhaus. Если защита активна, после изменения IPv6 сохраните настройки, отключите и снова включите Threat Guard. Защита ненадолго прервётся.">Includes DROPv6 when Spamhaus is enabled. To apply an IPv6 change while active, save, then disable and re-enable Threat Guard. Protection pauses briefly.</div>
                            </div>
                          </div>
                          <div class="mg-feed-item">
                            <input type="checkbox" id="fd_log_drops" />
                            <label for="fd_log_drops" class="mg-feed-name" data-en="Log dropped packets" data-ru="Записывать заблокированные пакеты в журнал">Log dropped packets</label>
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
                              <div class="mg-feed-note" data-en="Requires a configured IP feed and an Auth-Key." data-ru="Нужны настроенный источник IP-адресов и Auth-Key.">Requires a configured IP feed and an Auth-Key.</div>
                              <div id="fd_urlhaus_unavailable" class="mg-feed-note" style="display:none;" data-en="No URLhaus IP feed is configured on this router." data-ru="Источник IP-адресов URLhaus на роутере не настроен."></div>
                              <div style="margin-top:6px;display:flex;flex-wrap:wrap;gap:6px;align-items:center;">
                                <input type="password" id="fd_urlhaus_key" class="mg-input" maxlength="128" autocomplete="off" placeholder="Abuse.ch Auth-Key" />
                                <button type="button" id="fd_urlhaus_clear" class="mg-btn mg-btn-sm mg-btn-danger" style="display:none;" data-en="Clear Key" data-ru="Очистить ключ">Clear Key</button>
                              </div>
                            </div>
                          </div>

                          <div class="mg-subdivider"></div>
                          <div class="mg-form-grid">
                            <label for="tg_maxelem_v4" data-en="Max Elements (IPv4)" data-ru="Лимит элементов (IPv4)">Max Elements (IPv4)</label>
                            <input type="number" id="tg_maxelem_v4" class="mg-input mg-input-sm" min="1024" max="262144" value="16384" />

                            <label for="tg_maxelem_v6" data-en="Max Elements (IPv6)" data-ru="Лимит элементов (IPv6)">Max Elements (IPv6)</label>
                            <input type="number" id="tg_maxelem_v6" class="mg-input mg-input-sm" min="256" max="65536" value="4096" />
                          </div>
                          <div class="mg-muted" style="margin-top:8px;" data-en="Conservative defaults (16384 IPv4 / 4096 IPv6) protect RT-BE58U kernel RAM (1 GB RAM / 256 MB NAND). Rollback backups are compressed and kept minimal." data-ru="Консервативные лимиты (16384 IPv4 / 4096 IPv6) берегут оперативную память ядра RT-BE58U (1 ГБ RAM / 256 МБ NAND). Резервные копии для отката сжаты и минимальны по объёму.">Conservative defaults (16384 IPv4 / 4096 IPv6) protect RT-BE58U kernel RAM (1 GB RAM / 256 MB NAND). Rollback backups are compressed and kept minimal.</div>
                          <div class="mg-btn-row">
                            <button type="button" id="tg_save_cfg_btn" class="mg-btn mg-btn-primary" data-en="Save Settings" data-ru="Сохранить настройки">Save Settings</button>
                          </div>
                        </div>
                      </details>

                      <div class="mg-card">
                        <div class="mg-card-title" data-en="Custom Allowlist &amp; Denylist (IP / CIDR)" data-ru="Свои списки разрешённых и заблокированных IP / CIDR">Custom Allowlist &amp; Denylist (IP / CIDR)</div>
                        <div class="mg-muted" style="margin-bottom:8px;" data-en="One IPv4/IPv6 address or CIDR per line (# comments allowed). RFC1918, loopback, the router’s LAN and WAN addresses are automatically protected against lockout." data-ru="По одному IPv4/IPv6 или CIDR на строку (допустимы комментарии #). RFC1918, loopback, адреса LAN и WAN роутера автоматически защищены от блокировки.">One IPv4/IPv6 address or CIDR per line (# comments allowed). RFC1918, loopback, the router’s LAN and WAN addresses are automatically protected against lockout.</div>
                        <div id="tg_lists_unavailable" class="mg-banner" style="display:none;" data-en="Lists not returned or too large to edit. Existing lists are preserved." data-ru="Списки не получены или слишком велики. Ваши записи сохранены."></div>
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
