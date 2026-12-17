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
<title><#Web_Title#> - Syncthing</title>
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
	var ui = createSyncPage('syncthing', '<% nvram_get("preferred_lang"); %>' === 'RU');
	var lan = '<% nvram_get("lan_ipaddr"); %>';
	var tr = ui.tr, edited = false;

	function validPort(port) {
		return /^[0-9]{1,5}$/.test(String(port)) && +port >= 1024 && +port <= 65535;
	}
	function hasLan(st) {
		if (!st || st.lan_ip !== lan || !/^[1-9]\d{0,2}(\.(0|[1-9]\d{0,2})){3}$/.test(lan)) return false;
		var parts = lan.split('.');
		return +parts[0] < 224 && +parts[0] !== 127 && parts.every(function(n) { return +n <= 255; });
	}
	function controls() {
		var st = ui.state, ready = ui.active && !ui.busy && st;
		var canStart = !!(ready && st.installed && ui.usb && hasLan(st));
		$('#st_start_btn').prop('disabled', !canStart || st.running);
		$('#st_stop_btn').prop('disabled', !ready || !st.running);
		$('#st_save_port_btn, #sync_port_input').prop('disabled', !ready || !ui.usb || (st.running && !canStart));
	}
	function render(st) {
		ui.badge('st_running', st ? st.running : null, tr('Running', 'Запущен'), tr('Stopped', 'Остановлен'));
		$('#st_lan_hint').toggle(!!st && ui.usb && !hasLan(st));
		$('#st_url_wrap').text('—');
		// Never trust the helper URL. Build the link from the router's own LAN IPv4.
		if (st && st.running && ui.usb && hasLan(st)) {
			var url = 'http://' + lan + ':' + st.port + '/';
			var link = document.createElement('a');
			link.href = url;
			link.target = '_blank';
			link.rel = 'noopener noreferrer';
			link.className = 'mg-link mg-mono';
			link.textContent = url;
			$('#st_url_wrap').empty().append(link);
		}
		if (!edited) $('#sync_port_input').val(st && ui.usb ? String(st.port) : '');
	}
	function startStop(start) {
		var st = ui.state;
		if (!st || st.running === start || (start && (!ui.usb || !st.installed || !hasLan(st)))) return;
		ui.post({ action: start ? 'sync_start' : 'sync_stop' }, function(data) {
			if (!data || data.running !== start) {
				ui.message('err', tr('Could not confirm the change. Check status and logs.', 'Изменение не подтверждено. Проверьте состояние и журнал.'));
			} else {
				ui.message('ok', start ? tr('Syncthing started.', 'Syncthing запущен.') : tr('Syncthing stopped.', 'Syncthing остановлен.'));
			}
		});
	}
	function savePort() {
		var st = ui.state, port = $.trim($('#sync_port_input').val());
		if (!st || ui.busy || !ui.usb || (st.running && (!st.installed || !hasLan(st)))) return;
		if (!validPort(port)) {
			ui.message('err', tr('Use an integer port from 1024 to 65535.', 'Укажите целый номер порта от 1024 до 65535.'));
			return;
		}
		if (+port === st.port) {
			edited = false;
			render(st);
			ui.message('ok', tr('This port is already set.', 'Этот порт уже задан.'));
			return;
		}
		if (st.running && !confirm(tr('Changing the port will restart Syncthing. Continue?', 'Смена порта перезапустит Syncthing. Продолжить?'))) return;
		ui.post({ action: 'sync_set_port', port: String(+port) }, function(data) {
			if (!data || data.port !== +port || data.running !== st.running) {
				ui.message('err', tr('Could not confirm the port or service state. Check status and logs.', 'Не удалось подтвердить порт или состояние сервиса. Проверьте состояние и журнал.'));
			} else {
				edited = false;
				ui.message('ok', tr('Syncthing GUI port saved.', 'Порт веб-интерфейса Syncthing сохранён.'));
			}
		});
	}
	ui.init({
		valid: function(st, data) {
			return typeof st.port === 'number' && validPort(st.port) && st.usb_mounted === data.usb_mounted;
		},
		render: render, controls: controls,
		bind: function() {
			$('#sync_port_input').on('input', function() { edited = true; });
			$('#st_save_port_btn').on('click', savePort);
			$('#st_start_btn').on('click', function() { startStop(true); });
			$('#st_stop_btn').on('click', function() { startStop(false); });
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
<input type="hidden" name="current_page" value="Tools_Syncthing.asp">
<input type="hidden" name="next_page" value="Tools_Syncthing.asp">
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
                      <div class="formfonttitle">Syncthing</div>
                      <div style="margin:10px 0 10px 5px;" class="splitLine"></div>
                      <div id="sync_msg" class="mg-msg" role="status" aria-live="polite"></div>
                      <div id="sync_content" style="display:none;">
                        <div class="mg-related">
                          <a class="mg-link" href="Tools_USBWebDAV.asp">USB WebDAV (Dufs)</a>
                          <a class="mg-link" href="Tools_Rclone.asp">rclone</a>
                          <a class="mg-link" href="Tools_ServiceCenter.asp#syncthing" data-en="Service Center" data-ru="Центр сервисов">Service Center</a>
                        </div>
                        <div id="sync_unavailable" role="status" class="mg-banner" style="display:none;" data-en="Status unavailable. Check your login and refresh." data-ru="Статус недоступен. Проверьте авторизацию и обновите данные.">Status unavailable. Check your login and refresh.</div>
                        <div class="mg-card">
                          <div class="mg-card-title">
                            <span data-en="Status" data-ru="Состояние">Status</span>
                            <button type="button" id="sync_refresh_btn" class="mg-btn mg-btn-sm" data-en="Refresh" data-ru="Обновить">Refresh</button>
                          </div>
                          <div class="mg-grid">
                            <div class="mg-stat"><div class="mg-stat-label" data-en="USB storage" data-ru="USB-накопитель">USB storage</div><div class="mg-stat-val" id="sync_usb">—</div></div>
                            <div class="mg-stat"><div class="mg-stat-label" data-en="Syncthing package" data-ru="Пакет Syncthing">Syncthing package</div><div class="mg-stat-val" id="sync_package">—</div></div>
                            <div class="mg-stat"><div class="mg-stat-label" data-en="Service" data-ru="Сервис">Service</div><div class="mg-stat-val" id="st_running">—</div></div>
                            <div class="mg-stat"><div class="mg-stat-label" data-en="LAN web interface" data-ru="Веб-интерфейс в LAN">LAN web interface</div><div class="mg-stat-val" id="st_url_wrap">—</div></div>
                          </div>
                          <div id="sync_mount_hint" class="mg-help" style="display:none;" data-en="Connect a writable USB drive." data-ru="Подключите USB-накопитель с доступом на запись.">Connect a writable USB drive.</div>
                          <div id="sync_install_hint" class="mg-help" style="display:none;"><a class="mg-link" href="Tools_ServiceCenter.asp#syncthing" data-en="Install Syncthing through Service Center" data-ru="Установить Syncthing через Центр сервисов">Install Syncthing through Service Center</a></div>
                          <div id="st_lan_hint" class="mg-help" style="display:none;" data-en="LAN address unavailable or changed. Reload this page." data-ru="Адрес LAN недоступен или изменился. Перезагрузите страницу.">LAN address unavailable or changed. Reload this page.</div>
                          <div class="mg-help" data-en="Syncthing stores settings and its database on USB. Start it, then open the LAN web interface to add devices and folders. Never forward this port to the internet." data-ru="Настройки и база Syncthing хранятся на USB. Запустите сервис и откройте его веб-интерфейс в LAN, чтобы добавить устройства и папки. Не открывайте порт в интернет.">Syncthing stores settings and its database on USB. Start it, then open the LAN web interface to add devices and folders. Never forward this port to the internet.</div>
                          <div class="mg-subdivider"></div>
                          <div class="mg-inline-row">
                            <button type="button" id="st_start_btn" disabled="disabled" class="mg-btn mg-btn-primary" data-en="Start Syncthing" data-ru="Запустить Syncthing">Start Syncthing</button>
                            <button type="button" id="st_stop_btn" disabled="disabled" class="mg-btn" data-en="Stop Syncthing" data-ru="Остановить Syncthing">Stop Syncthing</button>
                            <label for="sync_port_input" class="mg-muted" data-en="GUI Port:" data-ru="Порт GUI:">GUI Port:</label>
                            <input type="number" id="sync_port_input" disabled="disabled" class="mg-input mg-input-sm" min="1024" max="65535" value="8384" />
                            <button type="button" id="st_save_port_btn" disabled="disabled" class="mg-btn" data-en="Save Port" data-ru="Сохранить порт">Save Port</button>
                          </div>
                        </div>

                        <div class="mg-card">
                          <div class="mg-card-title">
                            <span data-en="Syncthing log" data-ru="Журнал Syncthing">Syncthing log</span>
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
