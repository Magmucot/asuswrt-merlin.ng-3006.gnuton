<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="X-UA-Compatible" content="IE=Edge">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<meta http-equiv="Pragma" content="no-cache">
<meta http-equiv="Expires" content="-1">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link rel="icon" href="images/favicon.png">
<title><#Web_Title#> - ZeroTier</title>
<link rel="stylesheet" type="text/css" href="index_style.css">
<link rel="stylesheet" type="text/css" href="form_style.css">
<style type="text/css">
#vpn-page { --mag-radius:var(--wm-radius-sm,2px); --mag-radius-lg:var(--wm-radius,4px); color:var(--wm-text,#fff); padding:0 8px 14px; font-size:13px; line-height:1.55; }
#vpn-page section { background:var(--wm-surface-alt,#3f4b4f); border:1px solid var(--wm-border,#6b8fa3); border-radius:var(--mag-radius-lg); padding:14px; margin-bottom:12px; }
#vpn-page h3 { margin:0 0 8px; font-size:15px; }
#vpn-page dl { display:grid; grid-template-columns:repeat(auto-fit,minmax(140px,1fr)); gap:10px; }
#vpn-page dt { color:var(--wm-text-muted,#ddd); }
#vpn-page dd { margin:0; font-weight:bold; overflow-wrap:anywhere; }
#vpn-page button { padding:7px 12px; margin:4px 5px 4px 0; cursor:pointer; font:inherit; border-radius:var(--mag-radius); background:var(--wm-surface,#4d595d); color:inherit; border:1px solid var(--wm-border,#9ab3bf); }
#vpn-page button:disabled { opacity:.55; cursor:default; }
#vpn-page a { color:var(--wm-accent,#9edfff); text-decoration:underline; }
#vpn-page .vpn-warning { color:var(--wm-warning,#ffdc70); }
#vpn-page [hidden] { display:none !important; }
@media (max-width:768px) { #FormTitle { width:100% !important; } }
</style>
<script src="/js/jquery.js"></script>
<script src="/js/httpApi.js"></script>
<script src="/state.js"></script>
<script src="/general.js"></script>
<script src="/popup.js"></script>
<script src="/help.js"></script>
<script src="/js/magmucot-vpn.js"></script>
<script>
function initial() {
	if (typeof based_modelid === 'undefined' || based_modelid !== 'RT-BE58U' ||
		typeof usb_support === 'undefined' || !usb_support ||
		(typeof re_mode !== 'undefined' && String(re_mode) === '1')) {
		location.replace('/index.asp');
		return;
	}
	show_menu();
	MagmucotVpn.open('zerotier');
}
</script>
</head>
<body class="bg" onload="initial();" onunload="return unload_body();">
<div id="TopBanner"></div>
<div id="Loading" class="popup_bg"></div>
<iframe name="hidden_frame" id="hidden_frame" width="0" height="0" frameborder="0"></iframe>
<form name="form" id="ruleForm" method="post" target="hidden_frame" onsubmit="return false;">
<input type="hidden" name="current_page" value="Tools_ZeroTier.asp">
<input type="hidden" name="next_page" value="Tools_ZeroTier.asp">
<input type="hidden" name="preferred_lang" id="preferred_lang" value="<% nvram_get("preferred_lang"); %>">
<input type="hidden" name="firmver" value="<% nvram_get("firmver"); %>">
<table class="content" align="center" cellpadding="0" cellspacing="0"><tr>
	<td width="17">&nbsp;</td>
	<td valign="top" width="202"><div id="mainMenu"></div><div id="subMenu"></div></td>
	<td valign="top">
		<div id="tabMenu" class="submenuBlock"></div>
		<table width="98%" align="left" cellpadding="0" cellspacing="0"><tr><td valign="top">
			<table width="760" cellpadding="4" cellspacing="0" class="FormTitle" id="FormTitle"><tr bgcolor="#4D595D"><td valign="top">
				<div class="formfonttitle">ZeroTier</div>
				<div class="splitLine"></div>
				<div id="vpn-page">
					<p data-ru="Подключение к частной P2P-сети через пакет ZeroTier из Entware. Версия может отличаться от каталога.">Join a private P2P virtual network using the ZeroTier package from Entware. Its version may differ from the catalog.</p>
					<section>
						<h3 id="vpn-state" role="status" data-ru="Проверка пакета…">Checking package…</h3>
						<dl>
							<div><dt data-ru="Установлено">Installed</dt><dd id="vpn-installed">—</dd></div>
							<div><dt data-ru="В каталоге">Catalog version</dt><dd id="vpn-catalog">—</dd></div>
							<div><dt data-ru="Процесс">Process</dt><dd id="vpn-process">—</dd></div>
							<div><dt data-ru="Автозапуск">Autostart</dt><dd id="vpn-boot">—</dd></div>
						</dl>
						<div id="vpn-requirements"></div>
						<div id="vpn-hint" class="vpn-warning"></div>
						<p data-ru="Статус процесса не подтверждает авторизацию узла или подключение к сети.">Process status does not verify node authorization or a virtual network connection.</p>
						<button type="button" id="vpn-install" disabled hidden data-ru="Установить">Install</button>
						<button type="button" id="vpn-start" disabled hidden data-ru="Запустить">Start</button>
						<button type="button" id="vpn-stop" disabled hidden data-ru="Остановить">Stop</button>
						<button type="button" id="vpn-autostart" disabled hidden></button>
						<button type="button" id="vpn-refresh" disabled data-ru="Проверить статус">Refresh status</button>
						<div id="vpn-result" role="status"></div>
					</section>
					<section>
						<h3 data-ru="Настройка подключения">Connection setup</h3>
						<p data-ru="Сначала установите Entware на USB через amtm. После запуска службы подключитесь к сети командой zerotier-cli join &lt;network_id&gt; по SSH и авторизуйте роутер в панели ZeroTier Central. Не запускайте NetBird одновременно.">Install Entware on USB using amtm first. After starting the service, run zerotier-cli join &lt;network_id&gt; over SSH and authorize the router in ZeroTier Central. Do not run NetBird at the same time.</p>
						<a href="https://docs.zerotier.com/" target="_blank" rel="noopener noreferrer" data-ru="Документация ZeroTier">ZeroTier documentation</a>
					</section>
					<a href="Tools_ServiceCenter.asp#zerotier" data-ru="Центр сервисов: журнал, обслуживание и установка из файла">Service Center: logs, maintenance and offline installation</a>
				</div>
			</td></tr></table>
		</td></tr></table>
	</td>
	<td width="10">&nbsp;</td>
</tr></table>
<div id="footer"></div>
</form>
</body>
</html>
