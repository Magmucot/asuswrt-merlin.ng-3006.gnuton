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
	border-radius: 8px;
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
	border-radius: 10px;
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
	border-radius: 999px;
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
	border-radius: 6px;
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
	border-radius: 6px;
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
	border-radius: 10px;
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
	border-radius: 10px;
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
	border-radius: 6px;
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
	{ id: 'adguard', url: 'https://adguardteam.github.io/AdGuardSDNSFilter/Filters/filter.txt', en: 'AdGuard DNS Filter', ru: 'AdGuard DNS Filter' },
	{ id: 'oisd', url: 'https://big.oisd.nl/', en: 'OISD Big', ru: 'OISD Big' },
	{ id: 'stevenblack', url: 'https://raw.githubusercontent.com/StevenBlack/hosts/master/hosts', en: 'StevenBlack Hosts', ru: 'StevenBlack Hosts' },
	{ id: 'urlhaus', url: 'https://urlhaus.abuse.ch/downloads/hostfile/', en: 'Abuse.ch URLhaus domain list', ru: 'Abuse.ch URLhaus (список доменов)' }
];

var agState = {
	pollTimer: null,
	inFlight: false,
	configLoaded: false,
	rawConfigMap: {},
	useUpperKeys: false,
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
	if (isValidIpv4(LAN_IP)) {
		var webUrl = 'http://' + LAN_IP + ':3000';
		$('#ag_link_webui').attr('href', webUrl).text(tr('LAN-only AdGuard WebUI', 'Локальный WebUI AdGuard') + ' (' + webUrl + ')').show();
	} else {
		$('#ag_link_webui').hide();
	}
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
	$('#ag_lbl_dnssec').text('DNSSEC');
	$('#ag_dnssec_text').text(tr('Enable DNSSEC validation', 'Включить проверку DNSSEC'));
	$('#ag_lbl_filters').text(tr('Filter Lists', 'Списки фильтров'));
	$('#ag_lbl_rules').text(tr('Custom Allow / Deny Rules', 'Пользовательские правила'));
	$('#ag_hint_rules').text(tr('AdGuard syntax, one rule per line (e.g. ||example.com^ or @@||trusted.example^)', 'Синтаксис AdGuard, по одному правилу в строке (например ||example.com^ или @@||trusted.example^)'));
	$('#ag_lbl_retention').text(tr('Query Log Retention', 'Хранение журнала запросов'));
	$('#ag_ret_24h').text(tr('24 hours', '24 часа'));
	$('#ag_ret_168h').text(tr('7 days (168h)', '7 дней (168ч)'));
	$('#ag_ret_720h').text(tr('30 days (720h)', '30 дней (720ч)'));
	$('#ag_ret_0').text(tr('Disabled (0)', 'Отключено (0)'));
	$('#ag_btn_save').text(tr('Save Configuration', 'Сохранить настройки'));
	$('#ag_top_title').text(tr('Top Blocked Domains', 'Чаще всего блокируемые домены'));
	$('#ag_th_domain').text(tr('Domain', 'Домен'));
	$('#ag_th_count').text(tr('Blocked Count', 'Блокировок'));
	$('#ag_storage_note').text(tr(
		'Flash & RAM conservation: AdGuard Home query logs and statistics are stored on USB storage (not JFFS), with a 4 MiB DNS cache by default.',
		'Экономия флеш-памяти и ОЗУ: журнал запросов и статистика AdGuard Home хранятся на USB-накопителе (не в JFFS), размер DNS-кэша по умолчанию — 4 МиБ.'
	));
	$('#ag_webui_note').text(tr(
		'The AdGuard Home native dashboard listens on LAN only (port 3000) and should never be exposed to WAN.',
		'Встроенная панель AdGuard Home доступна только в LAN (порт 3000) и не должна открываться из WAN.'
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

function renderStatus(d) {
	if (!d) return;
	var installed = (d.installed !== false) && (d.state !== 'not_installed');
	var running = Boolean(d.running || d.state === 'running');
	var failover = Boolean(d.failover || d.failover_active);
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

	var mode = String(d.mode || 'upstream');
	var modeText = (mode === 'direct')
		? tr('direct (AGH:53 / dnsmasq:5354)', 'direct (AGH:53 / dnsmasq:5354)')
		: tr('upstream (dnsmasq:53 → AGH:127.0.0.1:5353)', 'upstream (dnsmasq:53 → AGH:127.0.0.1:5353)');
	var meta = '';
	if (d.version || d.installed_version) meta += '<span>' + escHtml(tr('Version:', 'Версия:')) + ' <strong>' + escHtml(d.version || d.installed_version) + '</strong></span>';
	meta += '<span>' + escHtml(tr('Mode:', 'Режим:')) + ' <strong>' + escHtml(modeText) + '</strong></span>';
	if (d.pid !== undefined && Number(d.pid) > 0) meta += '<span>PID: ' + escHtml(d.pid) + '</span>';
	if (d.ram_kb !== undefined && Number(d.ram_kb) > 0) meta += '<span>RAM: ' + escHtml(fmtKb(d.ram_kb)) + '</span>';
	if (d.dns_port) meta += '<span>DNS: ' + escHtml(d.dns_port) + '</span>';
	$('#ag_meta').html(meta);

	var fo = $('#ag_failover');
	if (failover) {
		fo.addClass('is-visible is-danger').text(
			tr(
				'Failover active: AdGuard Home failed to respond and the router safely reverted to your configured DNS/DoT policy without bypassing DNS filtering rules.',
				'Активирован аварийный режим: AdGuard Home не ответил, и роутер безопасно вернулся к настроенной политике DNS/DoT без обхода правил DNS.'
			) + (d.failover_reason ? ' (' + String(d.failover_reason) + ')' : '')
		);
	} else {
		fo.removeClass('is-visible');
	}

	$('#ag_btn_start').prop('disabled', !installed || running);
	$('#ag_btn_stop').prop('disabled', !installed || !running);
	$('#ag_btn_restart').prop('disabled', !installed);
	$('#ag_btn_save').prop('disabled', !installed);
	$('#ag_btn_cleanup').prop('disabled', !installed);
	if (!installed) {
		$('#ag_not_installed').addClass('is-visible is-warn').html(
			escHtml(tr('AdGuard Home is not installed yet. Install it from ', 'AdGuard Home ещё не установлен. Установите его в ')) +
			'<a href="Tools_ServiceCenter.asp">' + escHtml(tr('Service Center', 'Центре сервисов')) + '</a>.'
		);
	} else {
		$('#ag_not_installed').removeClass('is-visible');
	}
}

function renderStats(d) {
	if (!d) return;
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
	var map = {};
	var hasUpper = false;
	if (d && typeof d.config === 'string') {
		var lines = d.config.split(/\r?\n/);
		for (var i = 0; i < lines.length; i++) {
			var line = lines[i];
			if (!line || /^\s*#/.test(line)) continue;
			var eq = line.indexOf('=');
			if (eq <= 0) continue;
			var k = line.slice(0, eq).trim();
			var v = line.slice(eq + 1).trim();
			if (/^[A-Z0-9_]+$/.test(k)) hasUpper = true;
			map[k.toLowerCase()] = v;
			agState.rawConfigMap[k] = v;
		}
	}
	agState.useUpperKeys = hasUpper;
	var mode = (d && d.mode) || map.mode || 'upstream';
	var upstream = (d && d.upstream) || (d && d.upstream_dns) || map.upstream || map.upstream_dns || '';
	var dnssecVal = (d && d.dnssec !== undefined) ? d.dnssec : map.dnssec;
	var filtersVal = (d && d.filters !== undefined) ? d.filters : (map.filters || map.filter_lists || '');
	var rulesVal = (d && d.custom_rules !== undefined) ? d.custom_rules : (map.custom_rules || map.rules || '');
	var retention = (d && d.log_retention !== undefined) ? String(d.log_retention) : (map.log_retention || map.querylog_interval || '24h');

	$('#ag_mode').val(mode === 'direct' ? 'direct' : 'upstream');
	$('#ag_upstream').val(Array.isArray(upstream) ? upstream.join('\n') : String(upstream).replace(/[;,]\s*/g, '\n'));
	$('#ag_dnssec').prop('checked', dnssecVal === true || String(dnssecVal) === '1' || String(dnssecVal).toLowerCase() === 'true');
	$('#ag_rules').val(Array.isArray(rulesVal) ? rulesVal.join('\n') : String(rulesVal).replace(/\\n/g, '\n'));
	if (['24h', '168h', '720h', '0'].indexOf(retention) === -1) retention = '24h';
	$('#ag_retention').val(retention);

	var fStr = Array.isArray(filtersVal) ? filtersVal.join(',') : String(filtersVal || '');
	$('.ag-filter-cb').each(function () {
		var id = this.value;
		var url = this.getAttribute('data-url');
		this.checked = (fStr.indexOf(id) !== -1) || (url && fStr.indexOf(url) !== -1);
	});
	agState.configLoaded = true;
}

function buildConfigText() {
	var keyFmt = function (k) { return agState.useUpperKeys ? k.toUpperCase() : k; };
	var filters = [];
	$('.ag-filter-cb:checked').each(function () { filters.push(this.value); });
	var upLines = String($('#ag_upstream').val() || '').split(/\r?\n/).map(function (s) { return s.trim(); }).filter(Boolean);
	var ruleLines = String($('#ag_rules').val() || '').split(/\r?\n/).map(function (s) { return s.trim(); }).filter(Boolean);

	var out = {};
	Object.keys(agState.rawConfigMap).forEach(function (k) { out[k] = agState.rawConfigMap[k]; });
	out[keyFmt('mode')] = $('#ag_mode').val() === 'direct' ? 'direct' : 'upstream';
	out[keyFmt('upstream')] = upLines.join(',');
	out[keyFmt('dnssec')] = $('#ag_dnssec').prop('checked') ? '1' : '0';
	out[keyFmt('filters')] = filters.join(',');
	out[keyFmt('custom_rules')] = ruleLines.join('\\n');
	out[keyFmt('log_retention')] = String($('#ag_retention').val() || '24h');

	var lines = [];
	Object.keys(out).forEach(function (k) {
		lines.push(k + '=' + String(out[k]).replace(/[\r\n]+/g, ' '));
	});
	return lines.join('\n');
}

function fetchConfig() {
	$.ajax({
		url: '/magmucot_api.cgi',
		method: 'GET',
		data: { action: 'adguard_config' },
		dataType: 'json',
		cache: false,
		timeout: 15000
	}).done(function (d) {
		if (!agState.destroyed && d && d.ok !== false) parseConfigResponse(d);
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
	if (agState.destroyed || agState.inFlight || document.hidden) return;
	agState.inFlight = true;
	var p1 = $.ajax({ url: '/magmucot_api.cgi', method: 'GET', data: { action: 'adguard_status' }, dataType: 'json', cache: false, timeout: 15000 });
	var p2 = $.ajax({ url: '/magmucot_api.cgi', method: 'GET', data: { action: 'adguard_stats' }, dataType: 'json', cache: false, timeout: 15000 });
	$.when(p1, p2).done(function (r1, r2) {
		if (agState.destroyed) return;
		var sData = r1 && r1[0];
		var stData = r2 && r2[0];
		if (sData && sData.ok !== false) renderStatus(sData);
		if (stData && stData.ok !== false) renderStats(stData);
		schedulePoll(10000);
	}).fail(function () {
		if (agState.destroyed) return;
		showBanner('danger', tr('Error fetching AdGuard Home status. Retrying...', 'Ошибка получения статуса AdGuard Home. Повтор...'));
		schedulePoll(6000);
	}).always(function () {
		agState.inFlight = false;
	});
}

function postAction(action, extraData, okMsg) {
	var data = { action: action };
	if (extraData) {
		Object.keys(extraData).forEach(function (k) { data[k] = extraData[k]; });
	}
	$.ajax({
		url: '/magmucot_api.cgi',
		method: 'POST',
		dataType: 'json',
		data: data,
		timeout: 20000
	}).done(function (d) {
		if (!d || d.ok === false) {
			showBanner('danger', (d && d.error) ? String(d.error) : tr('Operation failed.', 'Операция не выполнена.'));
			return;
		}
		showBanner('ok', okMsg);
		pollStatusAndStats();
	}).fail(function () {
		showBanner('danger', tr('Request failed. Check router connectivity.', 'Ошибка запроса. Проверьте связь с роутером.'));
	});
}

function cleanupTimers() {
	agState.destroyed = true;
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
	show_menu();
	applyStaticI18n();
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
		var cfgText = buildConfigText();
		postAction('adguard_set_config', { config: cfgText }, tr('Configuration saved.', 'Настройки сохранены.'));
	});
	document.addEventListener('visibilitychange', onVisibilityChange);
	window.addEventListener('pagehide', cleanupTimers);
	window.addEventListener('unload', cleanupTimers);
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
                        <a id="ag_link_sc" class="mag-btn-link" href="Tools_ServiceCenter.asp">Service Center</a>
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
                              <option value="24h" id="ag_ret_24h">24h</option>
                              <option value="168h" id="ag_ret_168h">168h</option>
                              <option value="720h" id="ag_ret_720h">720h</option>
                              <option value="0" id="ag_ret_0">0</option>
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
