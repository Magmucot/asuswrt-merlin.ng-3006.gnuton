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
<title><#Web_Title#> - rclone</title>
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
.mg-wrap *, .mg-wrap *::before, .mg-wrap *::after {
	box-sizing: border-box;
}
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
	color: var(--mg-text);
}
.mg-banner strong { color: var(--mg-warn); }
.mg-mono {
	font-family: ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, monospace;
	font-size: 12px;
	word-break: break-all;
}
.mg-grid {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(170px, 1fr));
	gap: 10px;
}
.mg-stat {
	background: var(--mg-surface-alt);
	border: 1px solid var(--mg-border);
	border-radius: var(--mag-radius);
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
	border-radius: var(--mag-radius-lg);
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
	grid-template-columns: 180px minmax(0, 1fr);
	gap: 8px 12px;
	align-items: center;
}
.mg-input, .mg-select {
	width: 100%;
	max-width: 360px;
	padding: 6px 8px;
	border: 1px solid var(--mg-border);
	border-radius: var(--mag-radius);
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
.mg-table-wrap {
	width: 100%;
	overflow-x: auto;
	max-width: 720px;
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
.mg-link { color: var(--mg-text); text-decoration: underline; text-underline-offset: 3px; }
.mg-related { display: flex; flex-wrap: wrap; gap: 8px 18px; margin-bottom: 14px; }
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
}
.mg-help { margin-top: 8px; color: var(--mg-muted); overflow-wrap: anywhere; }
.mg-table { min-width: 570px; table-layout: fixed; }
.mg-table th { white-space: normal; }
.mg-table td .mg-btn { width: 100%; margin: 2px 0; white-space: normal; overflow-wrap: anywhere; }
#rc_fields { margin: 12px 0 0; padding: 0; border: 0; min-width: 0; }
</style>
<script type="text/javascript" src="/js/magmucot-sync.js"></script>
<script>
function initial() {
	'use strict';
	if (typeof based_modelid === 'undefined' || based_modelid !== 'RT-BE58U' ||
		typeof usb_support === 'undefined' || !usb_support || typeof re_mode === 'undefined' || re_mode == '1') {
		location.replace('/index.asp');
		return;
	}
	show_menu();
	var ui = createSyncPage('rclone', '<% nvram_get("preferred_lang"); %>' === 'RU');
	var tr = ui.tr, run = null, runTimer, remotes = null;

	function validId(id) { return typeof id === 'string' && /^[A-Za-z0-9_-]{1,32}$/.test(id); }
	function hasJob(id) {
		return validId(id) && ui.state && ui.state.jobs.some(function(j) { return j.id === id; });
	}
	function idle() { return !!(ui.active && ui.state && !ui.busy && !run && !ui.state.running); }
	function ready() { return idle() && ui.usb && ui.state.installed && ui.state.configured; }
	function controls() {
		$('.rc-run-job').prop('disabled', !ready());
		$('.rc-del-job').prop('disabled', !idle());
		$('#rc_add_job_btn').prop('disabled', !ready() || !remotes || !remotes.length);
		$('#rc_fields').prop('disabled', ui.busy);
	}
	function loadRemotes() {
		remotes = null;
		$('#rc_remote_list').empty();
		$('#rc_remote_hint').text('');
		controls();
		ui.get('remotes', { action: 'sync_remotes' }, function(err, data) {
			var list = !err && data && data.ok !== false && data.installed && data.configured && data.remotes;
			remotes = [];
			if (Array.isArray(list)) list.forEach(function(value) {
				if (typeof value !== 'string' || !/^[A-Za-z0-9_.][A-Za-z0-9_.-]*:?$/.test(value)) return;
				var remote = value.replace(/:$/, '') + ':';
				remotes.push(remote);
				var option = document.createElement('option');
				option.value = remote;
				$('#rc_remote_list').append(option);
			});
			if (!remotes.length) $('#rc_remote_hint').text(tr('No usable remotes found. Check rclone.conf and refresh.', 'Нет доступных хранилищ. Проверьте rclone.conf и обновите страницу.'));
			controls();
		});
	}
	function render(rc) {
		ui.badge('rc_configured', rc ? rc.configured : null, tr('Present', 'Есть'), tr('Missing', 'Нет'));
		ui.badge('rc_running', rc ? rc.running : null, tr('Running', 'Выполняется'), tr('Idle', 'Нет передачи'));
		$('#rc_config_hint').toggle(!!rc && !rc.configured);
		$('#rc_remote_hint').toggle(!!rc && rc.configured);
		var last = rc && rc.last_status, jobs = rc && rc.jobs;
		// Logs are available on request; do not print raw helper errors here.
		if (!last || !validId(last.job_id) || (last.status !== 'ok' && last.status !== 'error') ||
			typeof last.exit_code !== 'number') last = null;
		var result = last ? last.status + ' (' + last.exit_code + ')' : '—';
		var timestamp = last && /^\d{4}-\d\d-\d\dT\d\d:\d\d:\d\dZ$/.test(last.timestamp) ? ' ' + last.timestamp : '';
		$('#rc_last').text(last ? last.job_id + ': ' + result + timestamp : '—');
		var body = $('#rc_jobs_body').empty();
		if (!jobs || !jobs.length) {
			var empty = document.createElement('td');
			empty.colSpan = 7;
			empty.textContent = !jobs ? '—' : tr('No rclone jobs configured.', 'Задания rclone не настроены.');
			var placeholder = document.createElement('tr');
			placeholder.appendChild(empty);
			body.append(placeholder);
			return;
		}
		jobs.forEach(function(job) {
			var row = document.createElement('tr');
			function cell(text) {
				var td = document.createElement('td');
				td.className = 'mg-mono';
				td.textContent = ui.clean(text);
				row.appendChild(td);
				return td;
			}
			function button(parent, css, label) {
				var btn = document.createElement('button');
				btn.type = 'button';
				btn.className = 'mg-btn mg-btn-sm ' + css;
				btn.setAttribute('data-id', job.id);
				btn.textContent = label;
				parent.appendChild(btn);
			}
			cell(job.id);
			cell(job.source_path);
			cell(job.remote_dest);
			cell(job.enabled === false ? tr('Disabled', 'Отключено') : job.schedule_cron);
			cell(+job.bwlimit_kbps ? job.bwlimit_kbps + tr(' KB/s', ' КБ/с') : tr('Unlimited', 'Без лимита'));
			// last_status is global, not the result of every configured job.
			cell(last && last.job_id === job.id ? result : '—');
			var actions = cell('');
			button(actions, 'rc-run-job', tr('Run now', 'Запустить'));
			button(actions, 'rc-del-job mg-btn-danger', tr('Delete', 'Удалить'));
			body.append(row);
		});
	}
	function fits(value, size) {
		try { return encodeURIComponent(value).replace(/%../g, '_').length <= size; }
		catch (err) { return false; }
	}
	function validCron(value) {
		var fields = value.split(/ +/);
		var min = [0, 0, 1, 1, 0], max = [59, 23, 31, 12, 7];
		return fields.length === 5 && value.length <= 64 && fields.every(function(field, i) {
			return field.split(',').every(function(item) {
				var m = /^(\*|(\d+)(?:-(\d+))?)(?:\/(\d+))?$/.exec(item);
				if (!m || (m[4] && (+m[4] < 1 || +m[4] > max[i] - min[i] + 1))) return false;
				return m[1] === '*' || (+m[2] >= min[i] && +m[2] <= max[i] &&
					(!m[3] || (+m[3] >= +m[2] && +m[3] <= max[i])));
			});
		});
	}
	function addJob() {
		if (!ready() || !remotes || !remotes.length) return;
		var id = $.trim($('#rc_job_id').val()), src = $.trim($('#rc_job_src').val());
		var dest = $.trim($('#rc_job_remote').val()), cron = $.trim($('#rc_job_cron').val());
		var bw = $.trim($('#rc_job_bw').val() || '0');
		if (!validId(id)) {
			ui.message('err', tr('Use 1–32 letters, digits, _ or - for the ID.', 'ID задания: 1–32 символа (латиница, цифры, _ или -).'));
			return;
		}
		if (!/^\/tmp\/mnt\/[^/]+\/[^/]+/.test(src) || /[\x00-\x1f\x7f|\\]|\.\.|\/\.(?:\/|$)|\/\//.test(src) || !fits(src, 255)) {
			ui.message('err', tr('Use a folder under /tmp/mnt/VOLUME/FOLDER.', 'Укажите папку на USB: /tmp/mnt/VOLUME/FOLDER.'));
			return;
		}
		var colon = dest.indexOf(':');
		if (remotes.indexOf(dest.slice(0, colon + 1)) < 0 || /[\x00-\x1f\x7f|;&\x60$"']|:\/\//.test(dest) ||
			/(^|\/)\.\.(\/|$)/.test(dest.slice(colon + 1)) || !fits(dest, 256) || /(?:token|pass(?:word|wd)?|secret|api[_-]?key|authorization)\s*[:=]/i.test(dest.slice(colon + 1))) {
			ui.message('err', tr('Choose an existing remote and path, e.g. remote:bucket/folder.', 'Выберите настроенное хранилище и путь, например remote:bucket/folder.'));
			return;
		}
		if (!validCron(cron)) {
			ui.message('err', tr('Enter five valid cron fields, e.g. 0 3 * * *.', 'Укажите пять корректных полей cron, например 0 3 * * *.'));
			return;
		}
		if (!/^\d+$/.test(bw) || +bw > 1048576) {
			ui.message('err', tr('Bandwidth limit: 0–1048576 KB/s.', 'Лимит скорости: 0–1048576 КБ/с.'));
			return;
		}
		if (hasJob(id) && !confirm(tr('Replace this job? ', 'Заменить это задание? ') + id)) return;
		ui.post({ action: 'sync_add_job', id: id, source: src, remote: dest, cron: cron, bwlimit: String(+bw) }, function(data) {
			if (!data || data.ok !== true || data.id !== id || data.enabled !== true) {
				ui.message('err', tr('Save not confirmed. Check the source folder and job list.', 'Сохранение не подтверждено. Проверьте папку и список заданий.'));
				return;
			}
			$('#rc_job_id, #rc_job_src, #rc_job_remote').val('');
			$('#rc_job_bw').val('0');
			ui.message('ok', tr('Job saved: ', 'Задание сохранено: ') + id);
		});
	}
	function deleteJob(id) {
		if (!idle() || !hasJob(id) || !confirm(tr('Delete rclone job "', 'Удалить задание rclone "') + id + '"?')) return;
		ui.post({ action: 'sync_del_job', id: id }, function(data) {
			if (data && data.ok === true && data.deleted === id) ui.message('ok', tr('Job deleted: ', 'Задание удалено: ') + id);
			else ui.message('err', tr('Deletion not confirmed. Check the job list.', 'Удаление не подтверждено. Проверьте список заданий.'));
		});
	}

	function pauseRun() { clearTimeout(runTimer); }
	function scheduleRun() {
		pauseRun();
		if (!run || !ui.active || document.hidden) return;
		runTimer = setTimeout(pollRun, run.delay);
	}
	function pollRun() {
		var job = run;
		if (!job || !ui.active || document.hidden) return;
		ui.get('job', { action: 'job_status', job_id: job.id }, function(err, data) {
			if (run !== job) return;
			if (err && ++job.failures < 4) {
				job.delay = Math.min(job.delay * 2, 30000);
				ui.message('warn', tr('Waiting for job status: ', 'Ожидание результата задания: ') + job.name);
				scheduleRun();
				return;
			}
			var match = !err && data && data.ok === true && data.job_id === job.id && data.action === 'rclone-run' && data.id === 'rclone';
			if (match && data.state === 'running') {
				job.delay = 3000;
				job.failures = 0;
				scheduleRun();
				return;
			}
			run = null;
			if (match && data.state === 'ok' && data.exit_code === 0) {
				ui.message('ok', tr('Job completed: ', 'Задание выполнено: ') + job.name);
			} else if (match && data.state === 'error') {
				ui.message('err', tr('Job failed. Check the error log: ', 'Задание завершилось с ошибкой. Проверьте журнал ошибок: ') + job.name);
			} else {
				ui.message('warn', tr('Result unknown. Check the last run before retrying: ', 'Результат неизвестен. Перед повтором проверьте последний запуск: ') + job.name);
			}
			ui.state = null;
			controls();
			ui.status();
			ui.clearLog();
		});
	}
	function runJob(id) {
		if (!ready() || !hasJob(id)) return;
		ui.post({ action: 'sync_run_job_start', id: id }, function(data) {
			if (!data || data.ok !== true || typeof data.job_id !== 'string' || !/^[a-z0-9_-]{1,96}$/.test(data.job_id)) {
				ui.message('err', tr('Start not confirmed. Check the last run before retrying.', 'Запуск не подтверждён. Перед повтором проверьте последний запуск.'));
				return;
			}
			run = { id: data.job_id, name: id, delay: 3000, failures: 0 };
			ui.message('warn', tr('Job in progress: ', 'Задание выполняется: ') + id);
			scheduleRun();
		});
	}
	ui.init({
		valid: function(rc) {
			return typeof rc.configured === 'boolean' && Array.isArray(rc.jobs) &&
				rc.jobs.every(function(j) { return j && validId(j.id); });
		},
		render: render, controls: controls, extra: loadRemotes, pause: pauseRun, resume: scheduleRun,
		bind: function() {
			$('#rc_cron_preset').on('change', function() { if (this.value) $('#rc_job_cron').val(this.value); });
			$('#rc_add_job_btn').on('click', addJob);
			$('#rc_jobs_body').on('click', '.rc-run-job', function() { runJob(this.getAttribute('data-id')); });
			$('#rc_jobs_body').on('click', '.rc-del-job', function() { deleteJob(this.getAttribute('data-id')); });
			$('#sync_log_target').on('change', ui.logs);
		}
	});
}
</script>
</head>
<body onload="initial();" onunload="return unload_body();" class="bg">
<div id="TopBanner"></div>
<div id="Loading" class="popup_bg"></div>
<iframe name="hidden_frame" id="hidden_frame" src="" width="0" height="0" frameborder="0"></iframe>
<form method="post" name="form" id="ruleForm" onsubmit="return false;" action="/start_apply.htm" target="hidden_frame">
<input type="hidden" name="current_page" value="Tools_Rclone.asp">
<input type="hidden" name="next_page" value="Tools_Rclone.asp">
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
                      <div class="formfonttitle">rclone</div>
                      <div style="margin:10px 0 10px 5px;" class="splitLine"></div>
                      <div id="sync_msg" class="mg-msg" role="status" aria-live="polite"></div>
                      <div id="sync_content" style="display:none;">
                        <div class="mg-related">
                          <a class="mg-link" href="Tools_USBWebDAV.asp">USB WebDAV (Dufs)</a>
                          <a class="mg-link" href="Tools_Syncthing.asp">Syncthing</a>
                          <a class="mg-link" href="Tools_ServiceCenter.asp#rclone" data-en="Service Center" data-ru="Центр сервисов">Service Center</a>
                        </div>
                        <div id="sync_unavailable" role="status" class="mg-banner" style="display:none;" data-en="Status unavailable. Check your login and refresh." data-ru="Статус недоступен. Проверьте авторизацию и обновите данные.">Status unavailable. Check your login and refresh.</div>
                        <div class="mg-card">
                          <div class="mg-card-title">
                            <span data-en="Status" data-ru="Состояние">Status</span>
                            <button type="button" id="sync_refresh_btn" class="mg-btn mg-btn-sm" data-en="Refresh" data-ru="Обновить">Refresh</button>
                          </div>
                          <div class="mg-grid">
                            <div class="mg-stat"><div class="mg-stat-label" data-en="USB storage" data-ru="USB-накопитель">USB storage</div><div class="mg-stat-val" id="sync_usb">—</div></div>
                            <div class="mg-stat"><div class="mg-stat-label" data-en="rclone package" data-ru="Пакет rclone">rclone package</div><div class="mg-stat-val" id="sync_package">—</div></div>
                            <div class="mg-stat"><div class="mg-stat-label" data-en="rclone.conf" data-ru="rclone.conf">rclone.conf</div><div class="mg-stat-val" id="rc_configured">—</div></div>
                            <div class="mg-stat"><div class="mg-stat-label" data-en="Transfer" data-ru="Передача">Transfer</div><div class="mg-stat-val" id="rc_running">—</div></div>
                          </div>
                          <div id="sync_mount_hint" class="mg-help" style="display:none;" data-en="Connect a writable USB drive." data-ru="Подключите USB-накопитель с доступом на запись.">Connect a writable USB drive.</div>
                          <div id="sync_install_hint" class="mg-help" style="display:none;"><a class="mg-link" href="Tools_ServiceCenter.asp#rclone" data-en="Install rclone through Service Center" data-ru="Установить rclone через Центр сервисов">Install rclone through Service Center</a></div>
                          <div id="rc_config_hint" class="mg-help" style="display:none;" data-en="Set up remotes separately in /jffs/configs/magmucot/rclone/rclone.conf, then refresh. Never enter credentials here." data-ru="Отдельно настройте хранилища в /jffs/configs/magmucot/rclone/rclone.conf и обновите данные. Не вводите здесь пароли или ключи.">Set up remotes separately in /jffs/configs/magmucot/rclone/rclone.conf, then refresh. Never enter credentials here.</div>
                          <div id="rc_remote_hint" class="mg-help"></div>
                          <div class="mg-help" data-en="Copy files from USB to an existing remote. Matching files may be overwritten. Use a new ID to keep an existing job." data-ru="Копирование с USB в настроенное хранилище. Одноимённые файлы могут перезаписаться. Новый ID сохраняет прежнее задание.">Copy files from USB to an existing remote. Matching files may be overwritten. Use a new ID to keep an existing job.</div>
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
                                  <th data-en="Last status / code" data-ru="Статус / код">Last Status / Error</th>
                                  <th data-en="Actions" data-ru="Действия">Actions</th>
                                </tr>
                              </thead>
                              <tbody id="rc_jobs_body">
                                <tr><td colspan="7" class="mg-muted">—</td></tr>
                              </tbody>
                            </table>
                          </div>

                          <div class="mg-subdivider"></div>
                          <fieldset id="rc_fields">
                            <div style="font-weight:700;margin-bottom:8px;" data-en="Save a backup job" data-ru="Настройка задания">Save a backup job</div>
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

                              <label for="rc_job_cron" id="rc_schedule_label" data-en="Cron Schedule" data-ru="Расписание (cron)">Cron Schedule</label>
                              <div class="mg-inline-row">
                                <input type="text" id="rc_job_cron" class="mg-input mg-input-sm" maxlength="64" value="0 3 * * *" />
                                <select id="rc_cron_preset" aria-labelledby="rc_schedule_label" class="mg-select mg-input-sm">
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
                              <button type="button" id="rc_add_job_btn" disabled="disabled" class="mg-btn mg-btn-primary" data-en="Save job" data-ru="Сохранить задание">Save job</button>
                            </div>
                          </fieldset>
                        </div>
                        <div class="mg-card">
                          <div class="mg-card-title">
                            <span data-en="rclone log" data-ru="Журнал rclone">rclone log</span>
                            <label for="sync_log_target" data-en="Log:" data-ru="Журнал:">Log:</label>
                            <select class="mg-select" id="sync_log_target">
                              <option value="rclone">rclone</option>
                              <option value="errors" data-en="rclone errors" data-ru="Ошибки rclone">rclone errors</option>
                            </select>
                            <button type="button" id="sync_logs_btn" class="mg-btn mg-btn-sm" data-en="Refresh logs" data-ru="Обновить журнал">Refresh Logs</button>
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
