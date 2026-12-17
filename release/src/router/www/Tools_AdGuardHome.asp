<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="X-UA-Compatible" content="IE=Edge"/>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<meta http-equiv="Pragma" content="no-cache">
<meta http-equiv="Expires" content="-1">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link rel="shortcut icon" href="images/favicon.png">
<link rel="icon" href="images/favicon.png">
<title><#Web_Title#> - AdGuard Home</title>
<link rel="stylesheet" type="text/css" href="index_style.css">
<link rel="stylesheet" type="text/css" href="form_style.css">
<style type="text/css">
.mag-page {
	--mag-radius: var(--wm-radius-sm, 2px);
	--mag-radius-lg: var(--wm-radius, 4px);
	--mag-ok: var(--wm-ok, #5CD685);
	--mag-ok-bg: rgba(92, 214, 133, 0.16);
	--mag-warn: var(--wm-warning, #FFCC00);
	--mag-warn-bg: rgba(255, 204, 0, 0.16);
	--mag-danger: var(--wm-danger, #FF6B6B);
	--mag-danger-bg: rgba(255, 107, 107, 0.16);
	--mag-info: var(--wm-accent, #4C9FFF);
	--mag-info-bg: var(--wm-accent-soft, rgba(0, 108, 225, 0.18));
	color: var(--wm-text, #FFFFFF);
	font-size: 13px;
	line-height: 1.45;
	box-sizing: border-box;
	padding: 4px 8px 16px;
}
html[data-webui-variant="light"] .mag-page {
	--mag-ok: var(--wm-ok, #146C38);
	--mag-ok-bg: rgba(20, 108, 56, 0.12);
	--mag-warn: var(--wm-warning, #8A5A00);
	--mag-warn-bg: rgba(138, 90, 0, 0.12);
	--mag-danger: var(--wm-danger, #B42318);
	--mag-danger-bg: rgba(180, 35, 24, 0.11);
	--mag-info: var(--wm-accent, #006CE1);
	--mag-info-bg: rgba(0, 108, 225, 0.10);
}
.mag-page *, .mag-page *::before, .mag-page *::after { box-sizing: border-box; }
.mag-page a { color: var(--mag-info); text-decoration: none; }
.mag-page a:hover { text-decoration: underline; }
.mag-intro { color: var(--wm-text-muted, #CCCCCC); margin: 0 0 12px; }
.mag-quick-links {
	display: flex;
	flex-wrap: wrap;
	gap: 8px;
	margin-bottom: 12px;
}
.mag-banner {
	display: none;
	border-radius: var(--mag-radius-lg);
	padding: 10px 12px;
	margin-bottom: 12px;
	border: 1px solid var(--wm-border, #6b8fa3);
	background: var(--wm-surface-alt, #3F4B4F);
}
.mag-banner.is-visible { display: block; }
.mag-banner.is-ok { border-color: var(--mag-ok); background: var(--mag-ok-bg); }
.mag-banner.is-warn { border-color: var(--mag-warn); background: var(--mag-warn-bg); }
.mag-banner.is-danger { border-color: var(--mag-danger); background: var(--mag-danger-bg); }
.mag-panel {
	background: var(--wm-surface-alt, #3F4B4F);
	border: 1px solid var(--wm-border, #6b8fa3);
	border-radius: var(--mag-radius-lg);
	padding: 12px;
	margin-bottom: 14px;
}
.mag-panel h3 {
	margin: 0 0 10px;
	font-size: 14px;
	color: var(--wm-text, #FFFFFF);
}
.mag-status-row {
	display: flex;
	flex-wrap: wrap;
	justify-content: space-between;
	align-items: center;
	gap: 10px;
}
.mag-badge {
	display: inline-block;
	padding: 3px 10px;
	border-radius: var(--mag-radius-lg);
	font-size: 12px;
	font-weight: 700;
	border: 1px solid transparent;
}
.mag-b-ok { color: var(--mag-ok); background: var(--mag-ok-bg); border-color: var(--mag-ok); }
.mag-b-warn { color: var(--mag-warn); background: var(--mag-warn-bg); border-color: var(--mag-warn); }
.mag-b-danger { color: var(--mag-danger); background: var(--mag-danger-bg); border-color: var(--mag-danger); }
.mag-b-muted { color: var(--wm-text-muted, #CCCCCC); background: rgba(127, 127, 127, 0.16); border-color: var(--wm-border, #6b8fa3); }
.mag-meta {
	display: flex;
	flex-wrap: wrap;
	gap: 8px 16px;
	font-size: 12px;
	color: var(--wm-text-muted, #CCCCCC);
	margin-top: 8px;
}
.mag-actions {
	display: flex;
	flex-wrap: wrap;
	gap: 8px;
	margin-top: 10px;
}
.mag-btn {
	appearance: none;
	border: 1px solid var(--wm-border, #6b8fa3);
	background: var(--wm-surface, #4D595D);
	color: var(--wm-text, #FFFFFF);
	border-radius: var(--mag-radius);
	padding: 6px 12px;
	font-size: 12.5px;
	font-weight: 600;
	cursor: pointer;
}
.mag-btn:hover:not(:disabled) { border-color: var(--wm-accent, #006CE1); }
.mag-btn:disabled { opacity: 0.45; cursor: not-allowed; }
.mag-btn-primary {
	background: var(--wm-accent, #006CE1);
	border-color: var(--wm-accent, #006CE1);
	color: var(--wm-on-accent, #FFFFFF);
}
.mag-btn-link {
	display: inline-block;
	padding: 5px 10px;
	border-radius: var(--mag-radius);
	font-size: 12px;
	font-weight: 600;
	border: 1px solid var(--mag-info);
	background: var(--mag-info-bg);
	color: var(--mag-info) !important;
	text-decoration: none !important;
}
.mag-kpi-grid {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
	gap: 10px;
	margin-bottom: 14px;
}
.mag-kpi {
	background: var(--wm-surface-alt, #3F4B4F);
	border: 1px solid var(--wm-border, #6b8fa3);
	border-radius: var(--mag-radius-lg);
	padding: 10px 12px;
}
.mag-kpi-label {
	font-size: 11px;
	text-transform: uppercase;
	color: var(--wm-text-muted, #CCCCCC);
	letter-spacing: 0.03em;
}
.mag-kpi-val {
	font-size: 22px;
	font-weight: 700;
	color: var(--wm-text, #FFFFFF);
	margin-top: 2px;
}
.mag-details {
	background: var(--wm-surface-alt, #3F4B4F);
	border: 1px solid var(--wm-border, #6b8fa3);
	border-radius: var(--mag-radius-lg);
	margin-bottom: 14px;
}
.mag-details summary {
	cursor: pointer;
	font-weight: 700;
	font-size: 14px;
	padding: 12px;
	list-style: none;
}
.mag-details summary::-webkit-details-marker { display: none; }
.mag-details summary::before { content: '▸ '; color: var(--mag-info); }
.mag-details[open] summary::before { content: '▾ '; }
.mag-details-body {
	padding: 0 12px 12px;
	border-top: 1px solid var(--wm-border, #6b8fa3);
}
.mag-field {
	display: grid;
	grid-template-columns: 190px 1fr;
	gap: 8px 12px;
	padding: 10px 0;
	border-bottom: 1px solid rgba(127, 127, 127, 0.22);
	align-items: start;
}
.mag-field:last-of-type { border-bottom: none; }
.mag-field label {
	font-weight: 600;
	color: var(--wm-text, #FFFFFF);
	padding-top: 4px;
}
.mag-field select,
.mag-field textarea,
.mag-field input[type="text"] {
	width: 100%;
	background: var(--wm-surface, #4D595D);
	color: var(--wm-text, #FFFFFF);
	border: 1px solid var(--wm-border, #6b8fa3);
	border-radius: var(--mag-radius);
	padding: 7px 9px;
	font-size: 12.5px;
	font-family: ui-monospace, SFMono-Regular, Menlo, Consolas, monospace;
}
.mag-field textarea { min-height: 84px; resize: vertical; }
.mag-checks {
	display: flex;
	flex-direction: column;
	gap: 6px;
}
.mag-check-item {
	display: flex;
	align-items: flex-start;
	gap: 8px;
	font-size: 12.5px;
	cursor: pointer;
}
.mag-table-wrap {
	overflow-x: auto;
	-webkit-overflow-scrolling: touch;
}
.mag-table {
	width: 100%;
	border-collapse: collapse;
	font-size: 12.5px;
}
.mag-table th, .mag-table td {
	padding: 7px 9px;
	border-bottom: 1px solid var(--wm-border, #6b8fa3);
	text-align: left;
}
.mag-table th {
	color: var(--wm-text-muted, #CCCCCC);
	font-weight: 600;
	background: rgba(127, 127, 127, 0.12);
}
.mag-table td.num, .mag-table th.num { text-align: right; white-space: nowrap; }
.mag-muted { color: var(--wm-text-muted, #CCCCCC); font-size: 12px; }
@media (max-width: 768px) {
	.FormTitle { width: 100% !important; max-width: 100% !important; }
	.mag-page { padding: 4px 4px 16px; }
	.mag-field { grid-template-columns: 1fr; }
	.mag-kpi-grid { grid-template-columns: repeat(2, minmax(0, 1fr)); }
}
</style>
<script language="JavaScript" type="text/javascript" src="/js/jquery.js"></script>
<script language="JavaScript" type="text/javascript" src="/js/httpApi.js"></script>
<script language="JavaScript" type="text/javascript" src="/state.js"></script>
<script language="JavaScript" type="text/javascript" src="/general.js"></script>
<script language="JavaScript" type="text/javascript" src="/popup.js"></script>
<script language="JavaScript" type="text/javascript" src="/help.js"></script>
<script type="text/javascript">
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
function isValidIpv4(ip) {
	var parts = String(ip || '').split('.');
	if (parts.length !== 4) return false;
	for (var i = 0; i < 4; i++) {
		if (!/^\d{1,3}$/.test(parts[i])) return false;
		var n = parseInt(parts[i], 10);
		if (n < 0 || n > 255) return false;
	}
	return true;
}
function fmtKb(kb) {
	var k = Number(kb);
	if (!isFinite(k) || k < 0) return '-';
	if (k >= 1048576) return (k / 1048576).toFixed(2) + ' GB';
	if (k >= 1024) return (k / 1024).toFixed(1) + ' MB';
	return k.toFixed(0) + ' KB';
}
function fmtNum(n) {
	var v = Number(n);
	if (!isFinite(v)) return '-';
	return v.toLocaleString(IS_RU ? 'ru-RU' : 'en-US');
}

var FILTER_PRESETS = [
	{ id: 'adguard', url: 'https://adguardteam.github.io/HostlistsRegistry/assets/filter_1.txt', en: 'AdGuard DNS Filter', ru: 'AdGuard DNS Filter' },
	{ id: 'oisd', url: 'https://small.oisd.nl/domainswild', en: 'OISD Blocklist Small', ru: 'OISD Blocklist Small' },
	{ id: 'stevenblack', url: 'https://raw.githubusercontent.com/StevenBlack/hosts/master/hosts', en: 'StevenBlack Hosts', ru: 'StevenBlack Hosts' },
	{ id: 'urlhaus', url: 'https://urlhaus.abuse.ch/downloads/hostfile/', en: 'Abuse.ch URLhaus domain list', ru: 'Abuse.ch URLhaus (список доменов)' }
];

var agState = {
	pollTimer: null,
	statusRequest: null,
	statsRequest: null,
	configRequest: null,
	configLoaded: false,
	busy: false,
	installed: false,
	running: false,
	backoffMs: 0,
	destroyed: false
};

function applyStaticI18n() {
	document.title = tr('AdGuard Home', 'AdGuard Home');
	$('#mag_page_title').text(tr('Tools - AdGuard Home', 'Инструменты — AdGuard Home'));
	$('#mag_intro').text(tr(
		'Network-wide DNS filtering and encrypted upstream resolver. Runs safely behind dnsmasq by default so router DNS policies remain intact.',
		'Сетевая фильтрация DNS и шифрованные upstream-серверы. По умолчанию работает безопасно за dnsmasq, сохраняя политики DNS роутера.'
	));
	$('#ag_link_sc').text(tr('Service Center (Install / Update / Backup / Rollback)', 'Центр сервисов (установка / обновление / бэкап / откат)'));
	$('#ag_link_dd').text(tr('DNS Director (port-53 enforcement & DoT block)', 'DNS Director (принудительный порт 53 и блокировка DoT)'));
	$('#ag_svc_title').text(tr('Service Status', 'Статус сервиса'));
	$('#ag_btn_start').text(tr('Start', 'Запустить'));
	$('#ag_btn_stop').text(tr('Stop', 'Остановить'));
	$('#ag_btn_restart').text(tr('Restart', 'Перезапустить'));
	$('#ag_btn_refresh').text(tr('Refresh', 'Обновить'));
	$('#ag_btn_cleanup').text(tr('Cleanup Logs', 'Очистить логи'));
	$('#ag_kpi_total_l').text(tr('Total Queries', 'Всего запросов'));
	$('#ag_kpi_blocked_l').text(tr('Blocked Queries', 'Заблокировано'));
	$('#ag_kpi_pct_l').text(tr('Block Rate', 'Доля блокировки'));
	$('#ag_kpi_ms_l').text(tr('Avg Processing', 'Среднее время'));
	$('#ag_settings_summary').text(tr('Configuration & Filter Lists', 'Настройки и списки фильтров'));
	$('#ag_lbl_mode').text(tr('DNS Mode', 'Режим DNS'));
	$('#ag_opt_upstream').text(tr('upstream (default safe: dnsmasq:53 → AGH:127.0.0.1:5353)', 'upstream (безопасный по умолчанию: dnsmasq:53 → AGH:127.0.0.1:5353)'));
	$('#ag_opt_direct').text(tr('direct (AGH:53 / dnsmasq:5354)', 'direct (AGH:53 / dnsmasq:5354)'));
	$('#ag_lbl_upstream').text(tr('Upstream DNS (DoH / DoT / plain)', 'Upstream DNS (DoH / DoT / обычный)'));
	$('#ag_hint_upstream').text(tr('One server per line, e.g. https://dns.quad9.net/dns-query or tls://dns.quad9.net', 'По одному серверу в строке, например https://dns.quad9.net/dns-query или tls://dns.quad9.net'));
	$('#ag_lbl_port').text(tr('WebUI port', 'Порт веб-интерфейса'));
	$('#ag_lbl_protection').text(tr('Protection', 'Защита'));
	$('#ag_protection_text').text(tr('Enable filtering', 'Включить фильтрацию'));
	$('#ag_ipv6_text').text(tr('Use the IPv6 loopback in upstream mode', 'Использовать ::1 в режиме upstream'));
	$('#ag_lbl_dnssec').text('DNSSEC');
	$('#ag_dnssec_text').text(tr('Enable DNSSEC validation', 'Включить проверку DNSSEC'));
	$('#ag_lbl_filters').text(tr('Filter Lists', 'Списки фильтров'));
	$('#ag_lbl_rules').text(tr('Custom Allow / Deny Rules', 'Пользовательские правила'));
	$('#ag_hint_rules').text(tr('AdGuard syntax, one rule per line (e.g. ||example.com^ or @@||trusted.example^)', 'Синтаксис AdGuard, по одному правилу в строке (например ||example.com^ или @@||trusted.example^)'));
	$('#ag_lbl_retention').text(tr('Query Log Retention', 'Хранение журнала запросов'));
	$('#ag_ret_24h').text(tr('24 hours', '24 часа'));
	$('#ag_ret_168h').text(tr('7 days (168h)', '7 дней (168ч)'));
	$('#ag_ret_720h').text(tr('30 days (720h)', '30 дней (720ч)'));
	$('#ag_ret_1h').text(tr('1 hour', '1 час'));
	$('#ag_ret_6h').text(tr('6 hours', '6 часов'));
	$('#ag_lbl_stats').text(tr('Statistics retention', 'Хранение статистики'));
	$('#ag_stats_retention option').each(function () {
		$(this).text($('#ag_ret_' + this.value).text());
	});
	$('#ag_btn_save').text(tr('Save Configuration', 'Сохранить настройки'));
	$('#ag_top_title').text(tr('Top Blocked Domains', 'Чаще всего блокируемые домены'));
	$('#ag_th_domain').text(tr('Domain', 'Домен'));
	$('#ag_th_count').text(tr('Blocked Count', 'Блокировок'));
	$('#ag_storage_note').text(tr(
		'Flash & RAM conservation: AdGuard Home query logs and statistics are stored on USB storage (not JFFS), with a 4 MiB DNS cache by default.',
		'Экономия флеш-памяти и ОЗУ: журнал запросов и статистика AdGuard Home хранятся на USB-накопителе (не в JFFS), размер DNS-кэша по умолчанию — 4 МиБ.'
	));
	$('#ag_webui_note').text(tr(
		'The AdGuard Home native dashboard listens on LAN only and should never be exposed to WAN.',
		'Встроенная панель AdGuard Home доступна только в LAN и не должна открываться из WAN.'
	));
	var fhtml = '';
	for (var i = 0; i < FILTER_PRESETS.length; i++) {
		var f = FILTER_PRESETS[i];
		fhtml += '<label class="mag-check-item"><input type="checkbox" class="ag-filter-cb" value="' + escHtml(f.id) + '" data-url="' + escHtml(f.url) + '" />' +
			'<span><strong>' + escHtml(tr(f.en, f.ru)) + '</strong><br><span class="mag-muted">' + escHtml(f.url) + '</span></span></label>';
	}
	$('#ag_filters_box').html(fhtml);
}

function showBanner(type, text) {
	$('#ag_notice').removeClass('is-ok is-warn is-danger').addClass('is-visible is-' + type).text(text);
}

function updateButtons() {
	var unavailable = !agState.installed || agState.busy;
	$('#ag_btn_start').prop('disabled', unavailable || agState.running);
	$('#ag_btn_stop').prop('disabled', unavailable || !agState.running);
	$('#ag_btn_restart, #ag_btn_cleanup').prop('disabled', unavailable);
	$('#ag_btn_refresh').prop('disabled', agState.busy);
	$('#ag_btn_save').prop('disabled', unavailable || !agState.configLoaded);
}

function renderStatus(d) {
	var installed = agState.installed = d.installed === true;
	var running = agState.running = d.running === true;
	var failover = d.failover_active === true;
	var port = Number(d.ui_port);
	var link = $('#ag_link_webui').hide();
	if (installed && running && isValidIpv4(LAN_IP) && port >= 1024 && port <= 65535 && port % 1 === 0) {
		// Never point the management link outside the router's LAN address.
		var local = 'http://' + LAN_IP + ':' + port;
		var webUrl = d.ui_url === local ? d.ui_url : local;
		link.attr('href', webUrl).text(tr('LAN-only AdGuard WebUI', 'Локальная панель AdGuard') + ' (' + webUrl + ')').show();
	}
	var badge = $('#ag_badge');
	badge.removeClass('mag-b-ok mag-b-warn mag-b-danger mag-b-muted');
	if (!installed) {
		badge.addClass('mag-b-warn').text(tr('Not installed', 'Не установлен'));
	} else if (failover) {
		badge.addClass('mag-b-danger').text(tr('Failover active', 'Аварийный откат'));
	} else if (running) {
		badge.addClass('mag-b-ok').text(tr('Running', 'Работает'));
	} else {
		badge.addClass('mag-b-muted').text(tr('Stopped', 'Остановлен'));
	}

	var mode = String(d.dns_mode || 'upstream');
	var modeText = (mode === 'direct')
		? tr('direct (AGH:53 / dnsmasq:5354)', 'direct (AGH:53 / dnsmasq:5354)')
		: tr('upstream (dnsmasq:53 → AGH:127.0.0.1:5353)', 'upstream (dnsmasq:53 → AGH:127.0.0.1:5353)');
	var meta = '';
	meta += '<span>' + escHtml(tr('Mode:', 'Режим:')) + ' <strong>' + escHtml(modeText) + '</strong></span>';
	if (d.pid !== undefined && Number(d.pid) > 0) meta += '<span>PID: ' + escHtml(d.pid) + '</span>';
	if (d.ram_kb !== undefined && Number(d.ram_kb) > 0) meta += '<span>RAM: ' + escHtml(fmtKb(d.ram_kb)) + '</span>';
	$('#ag_meta').html(meta);

	var fo = $('#ag_failover');
	if (failover) {
		fo.addClass('is-visible is-danger').text(
			tr(
				'Failover active: AdGuard Home failed to respond and the router safely reverted to your configured DNS/DoT policy without bypassing DNS filtering rules.',
				'Активирован аварийный режим: AdGuard Home не ответил, и роутер безопасно вернулся к настроенной политике DNS/DoT без обхода правил DNS.'
			) + (d.error ? ' (' + String(d.error) + ')' : '')
		);
	} else if (d.error) {
		fo.addClass('is-visible is-danger').text(String(d.error));
	} else {
		fo.removeClass('is-visible');
	}
	updateButtons();
	if (!installed) {
		$('#ag_not_installed').addClass('is-visible is-warn').html(
			escHtml(tr('AdGuard Home is not installed yet. Install it from ', 'AdGuard Home ещё не установлен. Установите его в ')) +
			'<a href="Tools_ServiceCenter.asp#adguardhome">' + escHtml(tr('Service Center', 'Центре сервисов')) + '</a>.'
		);
	} else {
		$('#ag_not_installed').removeClass('is-visible');
	}
}

function renderStats(d) {
	if (!d || d.ok === false) {
		$('#ag_kpi_total, #ag_kpi_blocked, #ag_kpi_pct, #ag_kpi_ms').text('—');
		$('#ag_top_tbody').empty();
		return;
	}
	var total = Number(d.total_queries !== undefined ? d.total_queries : (d.num_dns_queries || 0));
	var blocked = Number(d.blocked_queries !== undefined ? d.blocked_queries : (d.num_blocked_filtering || 0));
	var pct = (d.blocked_pct !== undefined)
		? Number(d.blocked_pct)
		: (total > 0 ? (blocked * 100 / total) : 0);
	var avgMs = Number(d.avg_processing_ms !== undefined ? d.avg_processing_ms : (d.avg_processing_time ? d.avg_processing_time * 1000 : 0));

	$('#ag_kpi_total').text(fmtNum(total));
	$('#ag_kpi_blocked').text(fmtNum(blocked));
	$('#ag_kpi_pct').text((isFinite(pct) ? pct.toFixed(1) : '0.0') + '%');
	$('#ag_kpi_ms').text((isFinite(avgMs) ? avgMs.toFixed(1) : '0.0') + ' ms');

	var top = d.top_blocked || d.top_blocked_domains || [];
	var rows = '';
	if (Array.isArray(top) && top.length > 0) {
		for (var i = 0; i < top.length; i++) {
			var item = top[i];
			var dom = '';
			var cnt = 0;
			if (typeof item === 'object' && item !== null) {
				if (item.domain !== undefined) {
					dom = item.domain;
					cnt = item.count || 0;
				} else {
					var keys = Object.keys(item);
					if (keys.length) { dom = keys[0]; cnt = item[keys[0]]; }
				}
			}
			rows += '<tr><td>' + escHtml(dom) + '</td><td class="num">' + escHtml(fmtNum(cnt)) + '</td></tr>';
		}
	} else {
		rows = '<tr><td colspan="2" class="mag-muted">' + escHtml(tr('No blocked domain data yet.', 'Нет данных о заблокированных доменах.')) + '</td></tr>';
	}
	$('#ag_top_tbody').html(rows);
}

function parseConfigResponse(d) {
	if (!d || d.ok !== true || (d.dns_mode !== 'direct' && d.dns_mode !== 'upstream') ||
		!d.upstream_dns || !d.ui_port || typeof d.user_rules !== 'string' ||
		['1h', '6h', '24h', '168h', '720h'].indexOf(d.querylog_interval) < 0 ||
		['24h', '168h', '720h'].indexOf(d.stats_interval) < 0) return false;
	$('#ag_mode').val(d.dns_mode);
	$('#ag_port').val(d.ui_port);
	$('#ag_upstream').val(d.upstream_dns.split(',').join('\n'));
	$('#ag_dnssec').prop('checked', d.enable_dnssec);
	$('#ag_protection').prop('checked', d.protection_enabled);
	$('#ag_ipv6').prop('checked', d.ipv6);
	$('#ag_rules').val(d.user_rules);
	$('#ag_retention').val(d.querylog_interval);
	$('#ag_stats_retention').val(d.stats_interval);
	$('.ag-filter-cb').each(function () {
		this.checked = d['filter_' + this.value] === true;
	});
	agState.configLoaded = true;
	return true;
}

function buildConfigText() {
	var port = String($('#ag_port').val() || '');
	var upstreams = String($('#ag_upstream').val() || '').split(/[\r\n,]+/).map(function (s) { return s.trim(); }).filter(Boolean);
	if (!/^\d{4,5}$/.test(port) || Number(port) < 1024 || Number(port) > 65535) {
		showBanner('danger', tr('Choose a WebUI port from 1024 to 65535.', 'Укажите порт интерфейса от 1024 до 65535.'));
		return null;
	}
	if (!upstreams.length || upstreams.some(function (s) { return /\s/.test(s); })) {
		showBanner('danger', tr('Enter at least one DNS server, with no spaces.', 'Укажите хотя бы один DNS-сервер без пробелов.'));
		return null;
	}
	var lines = [
		'dns_mode=' + $('#ag_mode').val(),
		'ui_port=' + Number(port),
		'upstream_dns=' + upstreams.join(','),
		'enable_dnssec=' + Number($('#ag_dnssec').prop('checked')),
		'protection_enabled=' + Number($('#ag_protection').prop('checked')),
		'ipv6=' + Number($('#ag_ipv6').prop('checked')),
		'querylog_interval=' + $('#ag_retention').val(),
		'stats_interval=' + $('#ag_stats_retention').val()
	];
	$('.ag-filter-cb').each(function () {
		lines.push('filter_' + this.value + '=' + Number(this.checked));
	});
	lines.push('user_rules=' + String($('#ag_rules').val() || '').replace(/\\/g, '\\\\').replace(/\r\n?|\n/g, '\\n'));
	return lines.join('\n') + '\n';
}

function fetchConfig() {
	if (agState.destroyed || agState.configRequest) return;
	agState.configLoaded = false;
	updateButtons();
	agState.configRequest = $.ajax({
		url: '/magmucot_api.cgi', type: 'GET', data: { action: 'adguard_config' },
		dataType: 'json', cache: false, timeout: 15000
	}).done(function (d) {
		if (!agState.destroyed && !parseConfigResponse(d)) {
			showBanner('danger', (d && d.error) || tr('Invalid configuration. Refresh to retry.', 'Ошибка настроек. Нажмите «Обновить».'));
		}
	}).fail(function () {
		if (!agState.destroyed) showBanner('danger', tr('Could not load settings. Refresh to retry.', 'Настройки не получены. Нажмите «Обновить».'));
	}).always(function () {
		agState.configRequest = null;
		updateButtons();
	});
}

function schedulePoll(delayMs) {
	if (agState.destroyed) return;
	if (agState.pollTimer) { clearTimeout(agState.pollTimer); agState.pollTimer = null; }
	if (document.hidden) return;
	agState.pollTimer = setTimeout(function () {
		agState.pollTimer = null;
		pollStatusAndStats();
	}, delayMs);
}

function pollStatusAndStats() {
	if (agState.destroyed || agState.statusRequest || document.hidden) return;
	agState.statusRequest = $.ajax({ url: '/magmucot_api.cgi', type: 'GET', data: { action: 'adguard_status' }, dataType: 'json', cache: false, timeout: 15000 })
		.done(function (d) {
			if (agState.destroyed) return;
			if (!d || d.ok !== true || typeof d.installed !== 'boolean' || typeof d.running !== 'boolean') {
				statusFailed(d && d.error);
				return;
			}
			agState.backoffMs = 0;
			renderStatus(d);
			if (!agState.running) {
				if (agState.statsRequest) agState.statsRequest.abort();
				renderStats(null);
			} else if (!document.hidden && !agState.statsRequest) {
				agState.statsRequest = $.ajax({ url: '/magmucot_api.cgi', type: 'GET', data: { action: 'adguard_stats' }, dataType: 'json', cache: false, timeout: 15000 })
					.done(function (data) { if (!agState.destroyed && agState.running) renderStats(data); })
					.fail(function () { if (!agState.destroyed) renderStats(null); })
					.always(function () { agState.statsRequest = null; });
			}
		}).fail(function () {
			if (!agState.destroyed) statusFailed();
		}).always(function () {
			agState.statusRequest = null;
			schedulePoll(agState.backoffMs || 10000);
		});
}

function statusFailed(error) {
	agState.backoffMs = Math.min(60000, (agState.backoffMs || 10000) * 2);
	agState.installed = agState.running = false;
	if (agState.statsRequest) agState.statsRequest.abort();
	renderStats(null);
	$('#ag_badge').removeClass('mag-b-ok mag-b-warn mag-b-danger').addClass('mag-b-muted').text(tr('Unknown', 'Неизвестно'));
	$('#ag_link_webui').hide().attr('href', '#').text('');
	$('#ag_meta').empty();
	$('#ag_not_installed').removeClass('is-visible');
	$('#ag_failover').addClass('is-visible is-danger').text(error || tr('Status unavailable. Retrying…', 'Не удалось получить статус. Повтор…'));
	updateButtons();
}

function postAction(action, extraData, okMsg) {
	if (agState.busy || !agState.installed) return;
	var data = { action: action };
	if (extraData) {
		Object.keys(extraData).forEach(function (k) { data[k] = extraData[k]; });
	}
	if ($.param(data).length > 32768) {
		showBanner('danger', tr('Settings exceed the 32 KiB request limit.', 'Размер запроса с настройками превышает 32 КиБ.'));
		return;
	}
	agState.busy = true;
	updateButtons();
	$.ajax({
		url: '/magmucot_api.cgi',
		type: 'POST',
		dataType: 'json',
		data: data,
		timeout: 20000
	}).done(function (d) {
		if (!d || d.ok !== true) {
			showBanner('danger', (d && d.error) ? String(d.error) : tr('Operation failed.', 'Операция не выполнена.'));
			return;
		}
		showBanner('ok', okMsg);
	}).fail(function () {
		showBanner('danger', tr('Request failed. Check router connectivity.', 'Ошибка запроса. Проверьте связь с роутером.'));
	}).always(function () {
		agState.busy = false;
		updateButtons();
		pollStatusAndStats();
	});
}

function cleanupTimers() {
	agState.destroyed = true;
	if (agState.statusRequest) agState.statusRequest.abort();
	if (agState.statsRequest) agState.statsRequest.abort();
	if (agState.configRequest) agState.configRequest.abort();
	if (agState.pollTimer) { clearTimeout(agState.pollTimer); agState.pollTimer = null; }
}

function onVisibilityChange() {
	if (document.hidden) {
		if (agState.pollTimer) { clearTimeout(agState.pollTimer); agState.pollTimer = null; }
	} else if (!agState.destroyed) {
		pollStatusAndStats();
	}
}

function initial() {
	if (based_modelid != 'RT-BE58U' || re_mode == '1') {
		location.replace('/index.asp');
		return;
	}
	show_menu();
	applyStaticI18n();
	updateButtons();
	$('#ag_btn_start').on('click', function () { postAction('adguard_start', null, tr('AdGuard Home started.', 'AdGuard Home запущен.')); });
	$('#ag_btn_stop').on('click', function () { postAction('adguard_stop', null, tr('AdGuard Home stopped.', 'AdGuard Home остановлен.')); });
	$('#ag_btn_restart').on('click', function () { postAction('adguard_restart', null, tr('AdGuard Home restarted.', 'AdGuard Home перезапущен.')); });
	$('#ag_btn_cleanup').on('click', function () {
		if (!window.confirm(tr('Clear AdGuard Home query logs?', 'Очистить журнал запросов AdGuard Home?'))) return;
		postAction('adguard_cleanup_logs', null, tr('Query logs cleaned up.', 'Журнал запросов очищен.'));
	});
	$('#ag_btn_refresh').on('click', function () {
		$('#ag_notice').removeClass('is-visible');
		pollStatusAndStats();
		fetchConfig();
	});
	$('#ag_btn_save').on('click', function () {
		if (!agState.configLoaded || !agState.installed) return;
		var cfgText = buildConfigText();
		if (cfgText === null) return;
		postAction('adguard_set_config', { config: cfgText }, tr('Configuration saved.', 'Настройки сохранены.'));
	});
	document.addEventListener('visibilitychange', onVisibilityChange);
	window.addEventListener('pagehide', cleanupTimers);
	window.addEventListener('pageshow', function (event) {
		if (!event.persisted) return;
		agState.destroyed = false;
		if (!agState.configLoaded) fetchConfig();
		onVisibilityChange();
	});
	fetchConfig();
	pollStatusAndStats();
}
</script>
</head>
<body onload="initial();" onunLoad="return unload_body();" class="bg">
<div id="TopBanner"></div>
<div id="Loading" class="popup_bg"></div>

<iframe name="hidden_frame" id="hidden_frame" src="" width="0" height="0" frameborder="0"></iframe>
<form method="post" name="form" id="ruleForm" action="/start_apply.htm" target="hidden_frame">
<input type="hidden" name="current_page" value="Tools_AdGuardHome.asp">
<input type="hidden" name="next_page" value="Tools_AdGuardHome.asp">
<input type="hidden" name="preferred_lang" id="preferred_lang" value="<% nvram_get("preferred_lang"); %>">
<input type="hidden" name="firmver" value="<% nvram_get("firmver"); %>">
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
                    <div>&nbsp;</div>
                    <div class="formfonttitle" id="mag_page_title">Tools - AdGuard Home</div>
                    <div style="margin:10px 0 10px 5px;" class="splitLine"></div>
                    <div class="mag-page">
                      <p class="mag-intro" id="mag_intro"></p>
                      <div class="mag-quick-links">
                        <a id="ag_link_sc" class="mag-btn-link" href="Tools_ServiceCenter.asp#adguardhome">Service Center</a>
                        <a id="ag_link_dd" class="mag-btn-link" href="DNSDirector.asp">DNS Director</a>
                        <a id="ag_link_webui" class="mag-btn-link" href="#" target="_blank" rel="noopener noreferrer" style="display:none;">WebUI</a>
                      </div>
                      <div id="ag_notice" class="mag-banner"></div>
                      <div id="ag_failover" class="mag-banner"></div>
                      <div id="ag_not_installed" class="mag-banner"></div>

                      <div class="mag-panel">
                        <div class="mag-status-row">
                          <h3 id="ag_svc_title" style="margin:0;">Service Status</h3>
                          <span id="ag_badge" class="mag-badge mag-b-muted">-</span>
                        </div>
                        <div id="ag_meta" class="mag-meta"></div>
                        <div class="mag-actions">
                          <button type="button" class="mag-btn mag-btn-primary" id="ag_btn_start">Start</button>
                          <button type="button" class="mag-btn" id="ag_btn_stop">Stop</button>
                          <button type="button" class="mag-btn" id="ag_btn_restart">Restart</button>
                          <button type="button" class="mag-btn" id="ag_btn_cleanup">Cleanup Logs</button>
                          <button type="button" class="mag-btn" id="ag_btn_refresh">Refresh</button>
                        </div>
                      </div>

                      <div id="ag_storage_note" class="mag-banner is-visible is-warn"></div>
                      <div class="mag-kpi-grid">
                        <div class="mag-kpi"><div class="mag-kpi-label" id="ag_kpi_total_l">Total Queries</div><div class="mag-kpi-val" id="ag_kpi_total">-</div></div>
                        <div class="mag-kpi"><div class="mag-kpi-label" id="ag_kpi_blocked_l">Blocked</div><div class="mag-kpi-val" id="ag_kpi_blocked">-</div></div>
                        <div class="mag-kpi"><div class="mag-kpi-label" id="ag_kpi_pct_l">Block Rate</div><div class="mag-kpi-val" id="ag_kpi_pct">-</div></div>
                        <div class="mag-kpi"><div class="mag-kpi-label" id="ag_kpi_ms_l">Avg Processing</div><div class="mag-kpi-val" id="ag_kpi_ms">-</div></div>
                      </div>

                      <details class="mag-details">
                        <summary id="ag_settings_summary">Configuration &amp; Filter Lists</summary>
                        <div class="mag-details-body">
                          <div class="mag-field">
                            <label for="ag_mode" id="ag_lbl_mode">DNS Mode</label>
                            <select id="ag_mode">
                              <option value="upstream" id="ag_opt_upstream">upstream</option>
                              <option value="direct" id="ag_opt_direct">direct</option>
                            </select>
                          </div>
                          <div class="mag-field">
                            <label for="ag_port" id="ag_lbl_port">WebUI port</label>
                            <input id="ag_port" type="text" inputmode="numeric" maxlength="5" />
                          </div>
                          <div class="mag-field">
                            <label for="ag_protection" id="ag_lbl_protection">Protection</label>
                            <label class="mag-check-item"><input type="checkbox" id="ag_protection" /><span id="ag_protection_text"></span></label>
                          </div>
                          <div class="mag-field">
                            <label for="ag_ipv6">IPv6</label>
                            <label class="mag-check-item"><input type="checkbox" id="ag_ipv6" /><span id="ag_ipv6_text"></span></label>
                          </div>
                          <div class="mag-field">
                            <label for="ag_upstream" id="ag_lbl_upstream">Upstream DNS</label>
                            <div>
                              <textarea id="ag_upstream" placeholder="https://dns.quad9.net/dns-query"></textarea>
                              <div class="mag-muted" id="ag_hint_upstream"></div>
                            </div>
                          </div>
                          <div class="mag-field">
                            <label for="ag_dnssec" id="ag_lbl_dnssec">DNSSEC</label>
                            <label class="mag-check-item"><input type="checkbox" id="ag_dnssec" /><span id="ag_dnssec_text">Enable DNSSEC validation</span></label>
                          </div>
                          <div class="mag-field">
                            <label id="ag_lbl_filters">Filter Lists</label>
                            <div id="ag_filters_box" class="mag-checks"></div>
                          </div>
                          <div class="mag-field">
                            <label for="ag_rules" id="ag_lbl_rules">Custom Allow / Deny Rules</label>
                            <div>
                              <textarea id="ag_rules"></textarea>
                              <div class="mag-muted" id="ag_hint_rules"></div>
                            </div>
                          </div>
                          <div class="mag-field">
                            <label for="ag_retention" id="ag_lbl_retention">Query Log Retention</label>
                            <select id="ag_retention">
                              <option value="1h" id="ag_ret_1h">1h</option>
                              <option value="6h" id="ag_ret_6h">6h</option>
                              <option value="24h" id="ag_ret_24h">24h</option>
                              <option value="168h" id="ag_ret_168h">168h</option>
                              <option value="720h" id="ag_ret_720h">720h</option>
                            </select>
                          </div>
                          <div class="mag-field">
                            <label for="ag_stats_retention" id="ag_lbl_stats">Statistics retention</label>
                            <select id="ag_stats_retention">
                              <option value="24h">24h</option>
                              <option value="168h">168h</option>
                              <option value="720h">720h</option>
                            </select>
                          </div>
                          <div class="mag-actions">
                            <button type="button" class="mag-btn mag-btn-primary" id="ag_btn_save">Save Configuration</button>
                          </div>
                        </div>
                      </details>

                      <div class="mag-panel">
                        <h3 id="ag_top_title">Top Blocked Domains</h3>
                        <div class="mag-table-wrap">
                          <table class="mag-table">
                            <thead>
                              <tr>
                                <th id="ag_th_domain">Domain</th>
                                <th class="num" id="ag_th_count">Count</th>
                              </tr>
                            </thead>
                            <tbody id="ag_top_tbody"></tbody>
                          </table>
                        </div>
                      </div>

                      <div class="mag-muted" id="ag_webui_note"></div>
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
