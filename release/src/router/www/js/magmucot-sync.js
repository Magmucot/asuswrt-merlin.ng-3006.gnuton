/* Shared transport and lifecycle for the two optional USB sync packages.
 * API responses differ: sync_status and Syncthing writes have no "ok" flag. */
function createSyncPage(service, ru) {
	'use strict';
	var ui = { active: false, state: null, usb: false, busy: false };
	var requests = {}, pollTimer, retry = 0, hooks;

	function tr(en, russian) { return ru ? russian : en; }
	function message(kind, text) {
		var m = document.getElementById('sync_msg');
		m.className = 'mg-msg' + (text ? ' show ' + kind : '');
		m.textContent = text || '';
	}
	function badge(id, ok, yes, no) {
		var el = document.getElementById(id);
		el.className = ok == null ? 'mg-muted' : 'mg-badge ' + (ok ? 'mg-ok' : 'mg-warn');
		el.textContent = ok == null ? '—' : (ok ? yes : no);
	}
	// The helper already redacts logs. Suppress entire potentially sensitive
	// lines here as well (including quoted keys), and never render as HTML.
	function clean(text) {
		var value = String(text || '');
		if (/-----BEGIN .*PRIVATE KEY-----/i.test(value)) return '[REDACTED]';
		return value.split(/\r?\n/).map(function(line) {
			return /(?:bearer\s|authorization|token|password|passwd|secret|api[_-]?key|auth[_-]?key|access[_-]?key|cookie|credentials?|pass["']?\s*[:=]|:\/\/\S+@|[?&]\S+=)/i.test(line)
				? '[REDACTED]' : line;
		}).join('\n');
	}
	function cancel(key) {
		var xhr = requests[key];
		delete requests[key];
		if (xhr) xhr.abort();
	}
	function request(key, method, params, done) {
		if (!ui.active || requests[key]) return;
		var xhr = $.ajax({
			url: '/magmucot_api.cgi', type: method, data: params,
			contentType: 'application/x-www-form-urlencoded; charset=UTF-8',
			cache: false, timeout: method === 'POST' ? 20000 : 15000, dataType: 'text'
		});
		requests[key] = xhr;
		function finish(err, raw) {
			if (!ui.active || xhr !== requests[key]) return;
			delete requests[key];
			var data = null;
			if (!err) {
				try { data = typeof raw === 'string' ? JSON.parse(raw) : raw; } catch (ignore) {}
			}
			done(err, data, raw);
		}
		xhr.done(function(raw) { finish(false, raw); }).fail(function() { finish(true); });
	}
	function get(key, params, done) { request(key, 'GET', params, done); }
	function clearLog() {
		cancel('logs');
		$('#sync_logs').text(tr('Choose “Refresh logs” to view recent entries.', 'Нажмите «Обновить журнал», чтобы увидеть последние записи.'));
	}
	function loadLogs() {
		if (!ui.active || document.hidden) return;
		var target = service === 'syncthing' ? service : $('#sync_log_target').val();
		if (target !== service && !(service === 'rclone' && target === 'errors')) return;
		cancel('logs');
		$('#sync_logs').text('…');
		get('logs', { action: 'sync_logs', target: target }, function(err, data, raw) {
			var text;
			if (err || (data && data.ok === false) || /^\s*</.test(raw || '')) {
				text = tr('Could not read the log.', 'Не удалось прочитать журнал.');
			} else if (data && Array.isArray(data.logs)) text = data.logs.join('\n');
			else if (data && typeof data.logs === 'string') text = data.logs;
			else if (data && typeof data.output === 'string') text = data.output;
			else if (!data || data.ok !== true) text = raw;
			$('#sync_logs').text(clean(text) || tr('(no log entries)', '(записей журнала нет)'));
		});
	}
	function status() {
		if (!ui.active || ui.busy || document.hidden) return;
		clearTimeout(pollTimer);
		get('status', { action: 'sync_status' }, function(err, data) {
			var st = data && data[service];
			var valid = !err && st && data.ok !== false && typeof data.usb_mounted === 'boolean' &&
				typeof st.installed === 'boolean' && typeof st.running === 'boolean' && hooks.valid(st, data);
			if (!valid && document.getElementById('sync_msg').className === 'mg-msg show ok') message('', '');
			ui.state = valid ? st : null;
			ui.usb = !!(valid && data.usb_mounted);
			$('#sync_unavailable').toggle(!valid);
			$('#sync_mount_hint').toggle(!!valid && !ui.usb);
			$('#sync_install_hint').toggle(ui.usb && !st.installed);
			badge('sync_usb', valid ? ui.usb : null, tr('Mounted', 'Подключён'), tr('Not mounted', 'Не подключён'));
			badge('sync_package', valid ? st.installed : null, tr('Installed', 'Установлен'), tr('Not installed', 'Не установлен'));
			hooks.render(ui.state);
			hooks.controls();
			retry = valid ? 0 : Math.min(Math.max(10000, retry * 2), 60000);
			if (!document.hidden && ui.active) pollTimer = setTimeout(status, retry || 10000);
		});
	}
	function refresh() {
		if (!ui.active || ui.busy || document.hidden) return;
		status();
		if (hooks.extra) hooks.extra();
	}
	function post(params, done) {
		if (!ui.active || !ui.state || ui.busy) return;
		// Invalidate any read started before this mutation; never retry a POST.
		clearTimeout(pollTimer);
		cancel('status');
		clearLog();
		ui.busy = true;
		hooks.controls();
		message('warn', tr('Request in progress…', 'Выполняется запрос…'));
		request('write', 'POST', params, function(err, data) {
			ui.busy = false;
			ui.state = null;
			done(!err && data && data.ok !== false ? data : null);
			hooks.controls();
			status();
		});
	}
	function pause() {
		clearTimeout(pollTimer);
		// Invalidate outstanding reads and controls, not the action or its job ID.
		['status', 'remotes', 'job'].forEach(cancel);
		clearLog();
		ui.state = null;
		ui.usb = false;
		hooks.render(null);
		hooks.controls();
		if (hooks.pause) hooks.pause();
	}
	function resume() {
		if (!ui.active || document.hidden) return;
		refresh();
		if (hooks.resume) hooks.resume();
	}
	function init(callbacks) {
		hooks = callbacks;
		var nodes = document.querySelectorAll('[data-en]');
		for (var i = 0; i < nodes.length; i++) nodes[i].textContent = nodes[i].getAttribute(ru ? 'data-ru' : 'data-en');
		ui.active = true;
		$('#sync_content').show();
		$('#sync_refresh_btn').on('click', refresh);
		$('#sync_logs_btn').on('click', loadLogs);
		clearLog();
		hooks.bind();
		hooks.controls();
		document.addEventListener('visibilitychange', function() {
			if (document.hidden) pause();
			else resume();
		});
		window.addEventListener('pagehide', function() {
			ui.active = false;
			pause();
			Object.keys(requests).forEach(cancel);
			if (ui.busy) message('warn', tr('Request outcome unknown. Check the refreshed status.', 'Результат запроса неизвестен. Проверьте обновлённый статус.'));
			ui.busy = false;
			ui.state = null;
			hooks.controls();
		});
		window.addEventListener('pageshow', function(event) {
			if (!event.persisted) return;
			ui.active = true;
			resume();
		});
		refresh();
	}
	ui.tr = tr;
	ui.message = message;
	ui.badge = badge;
	ui.clean = clean;
	ui.init = init;
	ui.get = get;
	ui.post = post;
	ui.status = status;
	ui.logs = loadLogs;
	ui.clearLog = clearLog;
	return ui;
}
