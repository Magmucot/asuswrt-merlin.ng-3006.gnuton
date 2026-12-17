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
<title><#Web_Title#> - Traffic Stats</title>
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
.mag-banner {
	display: none;
	border-radius: var(--mag-radius-lg);
	padding: 10px 12px;
	margin-bottom: 12px;
	border: 1px solid var(--wm-border, #6b8fa3);
	background: var(--wm-surface-alt, #3F4B4F);
}
.mag-banner.is-visible { display: block; }
.mag-banner.is-warn { border-color: var(--mag-warn); background: var(--mag-warn-bg); }
.mag-banner.is-danger { border-color: var(--mag-danger); background: var(--mag-danger-bg); }
.mag-banner.is-info { border-color: var(--mag-info); background: var(--mag-info-bg); }
.mag-toolbar {
	display: flex;
	flex-wrap: wrap;
	gap: 8px;
	align-items: center;
	justify-content: space-between;
	margin-bottom: 12px;
}
.mag-btn-group {
	display: flex;
	flex-wrap: wrap;
	gap: 8px;
	align-items: center;
}
.mag-btn, .mag-btn-link {
	appearance: none;
	display: inline-block;
	border: 1px solid var(--wm-border, #6b8fa3);
	background: var(--wm-surface, #4D595D);
	color: var(--wm-text, #FFFFFF) !important;
	border-radius: var(--mag-radius);
	padding: 6px 12px;
	font-size: 12.5px;
	font-weight: 600;
	cursor: pointer;
	text-decoration: none !important;
	line-height: 1.2;
}
.mag-btn:hover, .mag-btn-link:hover { border-color: var(--wm-accent, #006CE1); }
.mag-btn-primary {
	background: var(--wm-accent, #006CE1);
	border-color: var(--wm-accent, #006CE1);
	color: var(--wm-on-accent, #FFFFFF) !important;
}
.mag-panel {
	background: var(--wm-surface-alt, #3F4B4F);
	border: 1px solid var(--wm-border, #6b8fa3);
	border-radius: var(--mag-radius-lg);
	padding: 12px;
	margin-bottom: 14px;
}
.mag-panel-head {
	display: flex;
	flex-wrap: wrap;
	justify-content: space-between;
	align-items: center;
	gap: 8px;
	margin-bottom: 10px;
}
.mag-panel h3 {
	margin: 0;
	font-size: 14px;
	color: var(--wm-text, #FFFFFF);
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
	white-space: nowrap;
}
.mag-table td.num, .mag-table th.num { text-align: right; white-space: nowrap; }
.mag-badge {
	display: inline-block;
	padding: 2px 7px;
	border-radius: var(--mag-radius-lg);
	font-size: 11px;
	font-weight: 600;
	background: var(--mag-info-bg);
	color: var(--mag-info);
	border: 1px solid var(--mag-info);
	white-space: nowrap;
}
.mag-tabs {
	display: flex;
	flex-wrap: wrap;
	gap: 6px;
}
.mag-tab {
	border: 1px solid var(--wm-border, #6b8fa3);
	background: var(--wm-surface, #4D595D);
	color: var(--wm-text, #FFFFFF);
	border-radius: var(--mag-radius);
	padding: 5px 12px;
	font-size: 12px;
	font-weight: 600;
	cursor: pointer;
}
.mag-tab.is-active {
	background: var(--wm-accent, #006CE1);
	border-color: var(--wm-accent, #006CE1);
	color: var(--wm-on-accent, #FFFFFF);
}
.mag-chart-box {
	position: relative;
	width: 100%;
	height: 270px;
	margin-top: 10px;
}
.mag-select {
	background: var(--wm-surface, #4D595D);
	color: var(--wm-text, #FFFFFF);
	border: 1px solid var(--wm-border, #6b8fa3);
	border-radius: var(--mag-radius);
	padding: 5px 8px;
	font-size: 12px;
}
.mag-grid-2 {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
	gap: 12px;
	margin-top: 12px;
}
.mag-muted { color: var(--wm-text-muted, #CCCCCC); font-size: 12px; }
@media (max-width: 768px) {
	.FormTitle { width: 100% !important; max-width: 100% !important; }
	.mag-page { padding: 4px 4px 16px; }
	.mag-chart-box { height: 220px; }
	.mag-toolbar { flex-direction: column; align-items: stretch; }
}
</style>
<script language="JavaScript" type="text/javascript" src="/js/jquery.js"></script>
<script language="JavaScript" type="text/javascript" src="/js/httpApi.js"></script>
<script language="JavaScript" type="text/javascript" src="/js/chart.min.js"></script>
<script language="JavaScript" type="text/javascript" src="/state.js"></script>
<script language="JavaScript" type="text/javascript" src="/general.js"></script>
<script language="JavaScript" type="text/javascript" src="/popup.js"></script>
<script language="JavaScript" type="text/javascript" src="/help.js"></script>
<script type="text/javascript">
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
function fmtBytes(bytes) {
	var b = Number(bytes);
	if (!isFinite(b) || b < 0) return '-';
	if (b >= 1099511627776) return (b / 1099511627776).toFixed(2) + ' TB';
	if (b >= 1073741824) return (b / 1073741824).toFixed(2) + ' GB';
	if (b >= 1048576) return (b / 1048576).toFixed(2) + ' MB';
	if (b >= 1024) return (b / 1024).toFixed(1) + ' KB';
	return b.toFixed(0) + ' B';
}
function fmtRate(bps) {
	var v = Number(bps);
	if (!isFinite(v) || v < 0) return '-';
	var bits = v * 8;
	if (bits >= 1e9) return (bits / 1e9).toFixed(2) + ' Gbps';
	if (bits >= 1e6) return (bits / 1e6).toFixed(2) + ' Mbps';
	if (bits >= 1e3) return (bits / 1e3).toFixed(1) + ' Kbps';
	return bits.toFixed(0) + ' bps';
}

var tsState = {
	pollTimer: null,
	inFlight: false,
	prevCounters: {},
	prevTs: 0,
	lastData: null,
	vnTab: 'hourly',
	vnIface: '',
	chart: null,
	backoff: 0,
	destroyed: false
};

function applyStaticI18n() {
	document.title = tr('Traffic Stats', 'Статистика трафика') + ' · vnStat 2';
	$('#mag_page_title').text(tr('Traffic Stats and vnStat 2', 'Статистика трафика и vnStat 2'));
	$('#mag_intro').text(tr(
		'Live interface throughput, active LAN devices from ARP, and optional vnStat 2 historical charts.',
		'Текущая загрузка интерфейсов, активные устройства LAN из ARP и опциональные графики истории vnStat 2.'
	));
	$('#ts_privacy_note').text(tr(
		'Privacy: Only aggregate interface counters and LAN ARP neighbors are shown. No browsing history or packet payload inspection is performed.',
		'Конфиденциальность: отображаются только агрегированные счётчики интерфейсов и таблица ARP. История посещений и содержимое пакетов не анализируются.'
	));
	$('#ts_caveat_banner').text(tr(
		'Hardware acceleration caveat: Flow Cache / Archer offloaded packets may bypass software interface counters, so live totals and rates can appear lower than actual line speed.',
		'Примечание об аппаратном ускорении: пакеты, обработанные через Flow Cache / Archer, могут не учитываться программными счётчиками интерфейсов, поэтому отображаемые значения могут быть ниже фактических.'
	));
	$('#ts_btn_refresh').text(tr('Refresh', 'Обновить'));
	$('#ts_export_json').text(tr('Export JSON', 'Экспорт JSON'));
	$('#ts_export_csv').text(tr('Export CSV', 'Экспорт CSV'));
	$('#ts_iface_title').text(tr('Live Interface Counters', 'Счётчики интерфейсов в реальном времени'));
	$('#ts_th_role').text(tr('Group', 'Группа'));
	$('#ts_th_iface').text(tr('Interface', 'Интерфейс'));
	$('#ts_th_rx').text(tr('RX Total', 'Получено (RX)'));
	$('#ts_th_tx').text(tr('TX Total', 'Передано (TX)'));
	$('#ts_th_rx_rate').text(tr('RX Rate', 'Скорость RX'));
	$('#ts_th_tx_rate').text(tr('TX Rate', 'Скорость TX'));
	$('#ts_arp_title').text(tr('Active LAN Devices (ARP)', 'Активные устройства LAN (ARP)'));
	$('#ts_th_ip').text(tr('IP Address', 'IP-адрес'));
	$('#ts_th_mac').text(tr('MAC Address', 'MAC-адрес'));
	$('#ts_th_host').text(tr('Hostname / Interface', 'Имя / Интерфейс'));
	$('#ts_th_state').text(tr('State', 'Статус'));
	$('#ts_vn_title').text(tr('Historical Statistics (vnStat 2)', 'История трафика (vnStat 2)'));
	$('#ts_tab_hourly').text(tr('Hourly', 'По часам'));
	$('#ts_tab_daily').text(tr('Daily', 'По дням'));
	$('#ts_tab_monthly').text(tr('Monthly', 'По месяцам'));
	$('#ts_top_iface_title').text(tr('Top Interfaces', 'Топ интерфейсов'));
	$('#ts_top_days_title').text(tr('Top Days', 'Топ дней'));
	$('#ts_th_ti_name').text(tr('Interface', 'Интерфейс'));
	$('#ts_th_ti_total').text(tr('Total', 'Всего'));
	$('#ts_th_td_date').text(tr('Date', 'Дата'));
	$('#ts_th_td_total').text(tr('Total', 'Всего'));
	$('#ts_vn_service').text(tr('Service Center', 'Центр сервисов'));
	$('#ts_vn_missing').text(tr(
		'vnStat 2 not found. Check USB storage, Entware and the package in Service Center.',
		'vnStat 2 не найден. Проверьте USB-накопитель, Entware и состояние пакета в Центре сервисов.'
	));
}

function showError(msg) {
	$('#ts_error_banner').addClass('is-visible is-danger').text(msg);
}
function hideError() {
	$('#ts_error_banner').removeClass('is-visible');
}

function classifyIface(name, explicitRole) {
	if (explicitRole) return String(explicitRole);
	var n = String(name || '').toLowerCase();
	if (/^awg\d*/.test(n)) return 'AmneziaWG';
	if (/^(wgc|wgs|wg)\d*/.test(n)) return 'WireGuard';
	if (/^tun\d*/.test(n)) return 'OpenVPN';
	if (n === 'br0' || /^lan/.test(n)) return 'LAN';
	if (/^(wl|eth[1-9]|ath|ra)/.test(n)) return 'Wi-Fi';
	if (/^(ppp|vlan|eth0|wan)/.test(n)) return 'WAN';
	return tr('Other', 'Другой');
}

function normalizeInterfaces(raw) {
	var list = [];
	if (Array.isArray(raw)) {
		for (var i = 0; i < raw.length; i++) {
			var it = raw[i];
			if (!it || typeof it !== 'object') continue;
			list.push({
				name: String(it.name || it.iface || it.interface || ''),
				role: classifyIface(it.name || it.iface || it.interface, it.group || it.role || it.label),
				rx: Number(it.rx_bytes !== undefined ? it.rx_bytes : (it.rx || 0)),
				tx: Number(it.tx_bytes !== undefined ? it.tx_bytes : (it.tx || 0))
			});
		}
	} else if (raw && typeof raw === 'object') {
		Object.keys(raw).forEach(function (k) {
			var it = raw[k];
			if (!it || typeof it !== 'object') return;
			list.push({
				name: k,
				role: classifyIface(k, it.group || it.role || it.label),
				rx: Number(it.rx_bytes !== undefined ? it.rx_bytes : (it.rx || 0)),
				tx: Number(it.tx_bytes !== undefined ? it.tx_bytes : (it.tx || 0))
			});
		});
	}
	var order = { WAN: 0, LAN: 1, 'Wi-Fi': 2, OpenVPN: 3, WireGuard: 4, AmneziaWG: 5 };
	list.sort(function (a, b) {
		var oa = order[a.role] !== undefined ? order[a.role] : 9;
		var ob = order[b.role] !== undefined ? order[b.role] : 9;
		if (oa !== ob) return oa - ob;
		return a.name.localeCompare(b.name);
	});
	return list;
}

function renderInterfaces(list, nowMs) {
	var dt = tsState.prevTs > 0 ? (nowMs - tsState.prevTs) / 1000 : 0;
	var html = '';
	var nextCounters = {};

	if (list.length === 0) {
		html = '<tr><td colspan="6" class="mag-muted">' + escHtml(tr('No interface counters reported.', 'Нет данных счётчиков интерфейсов.')) + '</td></tr>';
	} else {
		for (var i = 0; i < list.length; i++) {
			var row = list[i];
			var prev = tsState.prevCounters[row.name];
			var rxRate = null;
			var txRate = null;
			if (prev && dt >= 0.5) {
				if (row.rx >= prev.rx) rxRate = (row.rx - prev.rx) / dt;
				if (row.tx >= prev.tx) txRate = (row.tx - prev.tx) / dt;
			}
			nextCounters[row.name] = { rx: row.rx, tx: row.tx };
			html += '<tr>' +
				'<td><span class="mag-badge">' + escHtml(row.role) + '</span></td>' +
				'<td><code>' + escHtml(row.name) + '</code></td>' +
				'<td class="num">' + escHtml(fmtBytes(row.rx)) + '</td>' +
				'<td class="num">' + escHtml(fmtBytes(row.tx)) + '</td>' +
				'<td class="num">' + escHtml(rxRate !== null ? fmtRate(rxRate) : '-') + '</td>' +
				'<td class="num">' + escHtml(txRate !== null ? fmtRate(txRate) : '-') + '</td>' +
				'</tr>';
		}
	}
	tsState.prevCounters = nextCounters;
	tsState.prevTs = nowMs;
	$('#ts_iface_tbody').html(html);
}

function renderArp(arp) {
	var rows = '';
	if (Array.isArray(arp) && arp.length > 0) {
		for (var i = 0; i < arp.length; i++) {
			var c = arp[i];
			var ip = c.ip || c.ipaddr || '-';
			var mac = c.mac || c.hwaddr || '-';
			var host = c.hostname || c.name || '';
			var iface = c.iface || c.device || c.dev || '';
			var hostCell = host ? (host + (iface ? ' (' + iface + ')' : '')) : (iface || '-');
			var state = c.state || c.flags || '-';
			rows += '<tr>' +
				'<td>' + escHtml(ip) + '</td>' +
				'<td><code>' + escHtml(mac) + '</code></td>' +
				'<td>' + escHtml(hostCell) + '</td>' +
				'<td>' + escHtml(state) + '</td>' +
				'</tr>';
		}
	} else {
		rows = '<tr><td colspan="4" class="mag-muted">' + escHtml(tr('No active ARP entries found.', 'Активные записи ARP не найдены.')) + '</td></tr>';
	}
	$('#ts_arp_tbody').html(rows);
}

function destroyChart() {
	if (tsState.chart) {
		try { tsState.chart.destroy(); } catch (e) {}
		tsState.chart = null;
	}
}

function formatVnDate(d) {
	if (!d || typeof d !== 'object') return '-';
	if (d.label) return String(d.label);
	if (d.date) {
		var dt = d.date;
		var s = '';
		if (dt.year) s += dt.year;
		if (dt.month) s += (s ? '-' : '') + (dt.month < 10 ? '0' : '') + dt.month;
		if (dt.day) s += (s ? '-' : '') + (dt.day < 10 ? '0' : '') + dt.day;
		if (d.time && d.time.hour !== undefined) {
			s += ' ' + (d.time.hour < 10 ? '0' : '') + d.time.hour + ':00';
		}
		if (s) return s;
	}
	if (d.hour !== undefined) return String(d.hour);
	if (d.day !== undefined) return String(d.day);
	if (d.month !== undefined) return String(d.month);
	return '-';
}

function extractVnSeries(vnObj) {
	var series = { labels: [], rx: [], tx: [], topIfaces: [], topDays: [], ifaceNames: [] };
	if (!vnObj || typeof vnObj !== 'object') return series;

	var chosenTraffic = null;
	if (Array.isArray(vnObj.interfaces) && vnObj.interfaces.length > 0) {
		for (var i = 0; i < vnObj.interfaces.length; i++) {
			var inf = vnObj.interfaces[i];
			var iname = String(inf.name || inf.id || ('if' + i));
			series.ifaceNames.push(iname);
			var total = 0;
			if (inf.traffic && inf.traffic.total) {
				total = Number(inf.traffic.total.rx || 0) + Number(inf.traffic.total.tx || 0);
			} else if (inf.total_bytes !== undefined) {
				total = Number(inf.total_bytes);
			}
			series.topIfaces.push({ name: iname, total: total });
		}
		if (!tsState.vnIface || series.ifaceNames.indexOf(tsState.vnIface) === -1) {
			tsState.vnIface = series.ifaceNames[0];
		}
		var target = vnObj.interfaces[0];
		for (var j = 0; j < vnObj.interfaces.length; j++) {
			if (String(vnObj.interfaces[j].name || vnObj.interfaces[j].id) === tsState.vnIface) {
				target = vnObj.interfaces[j];
				break;
			}
		}
		chosenTraffic = target.traffic || target;
	} else {
		chosenTraffic = vnObj;
	}

	var keyMap = { hourly: ['hourly', 'hour'], daily: ['daily', 'day'], monthly: ['monthly', 'month'] };
	var keys = keyMap[tsState.vnTab] || ['hourly', 'hour'];
	var entries = [];
	if (chosenTraffic) {
		for (var k = 0; k < keys.length; k++) {
			if (Array.isArray(chosenTraffic[keys[k]])) {
				entries = chosenTraffic[keys[k]];
				break;
			}
		}
	}
	for (var idx = 0; idx < entries.length; idx++) {
		var e = entries[idx];
		if (!e || typeof e !== 'object') continue;
		series.labels.push(formatVnDate(e));
		series.rx.push((Number(e.rx || e.rx_bytes || 0) / 1048576));
		series.tx.push((Number(e.tx || e.tx_bytes || 0) / 1048576));
	}

	if (Array.isArray(vnObj.top_interfaces)) {
		series.topIfaces = vnObj.top_interfaces.map(function (x) {
			return { name: String(x.name || x.iface || '-'), total: Number(x.total || x.total_bytes || ((x.rx || 0) + (x.tx || 0))) };
		});
	}
	series.topIfaces.sort(function (a, b) { return b.total - a.total; });

	var rawDays = vnObj.top_days || (chosenTraffic && (chosenTraffic.top || chosenTraffic.day || chosenTraffic.daily)) || [];
	if (Array.isArray(rawDays)) {
		series.topDays = rawDays.map(function (d) {
			return { date: formatVnDate(d), total: Number(d.total || d.total_bytes || ((d.rx || d.rx_bytes || 0) + (d.tx || d.tx_bytes || 0))) };
		});
		series.topDays.sort(function (a, b) { return b.total - a.total; });
		series.topDays = series.topDays.slice(0, 10);
	}
	return series;
}

function getThemeColors() {
	var cs = window.getComputedStyle(document.querySelector('.mag-page') || document.documentElement);
	return {
		text: cs.getPropertyValue('--wm-text').trim() || '#FFFFFF',
		muted: cs.getPropertyValue('--wm-text-muted').trim() || '#CCCCCC',
		border: cs.getPropertyValue('--wm-border').trim() || '#6b8fa3',
		accent: cs.getPropertyValue('--wm-accent').trim() || '#006CE1',
		ok: cs.getPropertyValue('--mag-ok').trim() || '#5CD685'
	};
}

function renderVnstat(d) {
	var vn = d && d.vnstat;
	var installed = Boolean((d && d.vnstat_installed) || (vn && vn.installed !== false && (Array.isArray(vn.interfaces) || Array.isArray(vn.hourly) || Array.isArray(vn.daily) || Array.isArray(vn.monthly))));
	if (!installed) {
		destroyChart();
		$('#ts_vn_active').hide();
		$('#ts_vn_missing').addClass('is-visible is-info');
		return;
	}
	$('#ts_vn_missing').removeClass('is-visible');
	$('#ts_vn_active').show();

	var series = extractVnSeries(vn || {});
	var sel = $('#ts_vn_iface');
	if (series.ifaceNames.length > 0) {
		var opts = '';
		for (var i = 0; i < series.ifaceNames.length; i++) {
			var nm = series.ifaceNames[i];
			opts += '<option value="' + escHtml(nm) + '"' + (nm === tsState.vnIface ? ' selected="selected"' : '') + '>' + escHtml(nm) + '</option>';
		}
		sel.html(opts).show();
	} else {
		sel.hide();
	}

	var tiHtml = '';
	if (series.topIfaces.length > 0) {
		for (var t = 0; t < series.topIfaces.length; t++) {
			tiHtml += '<tr><td><code>' + escHtml(series.topIfaces[t].name) + '</code></td><td class="num">' + escHtml(fmtBytes(series.topIfaces[t].total)) + '</td></tr>';
		}
	} else {
		tiHtml = '<tr><td colspan="2" class="mag-muted">-</td></tr>';
	}
	$('#ts_top_iface_tbody').html(tiHtml);

	var tdHtml = '';
	if (series.topDays.length > 0) {
		for (var u = 0; u < series.topDays.length; u++) {
			tdHtml += '<tr><td>' + escHtml(series.topDays[u].date) + '</td><td class="num">' + escHtml(fmtBytes(series.topDays[u].total)) + '</td></tr>';
		}
	} else {
		tdHtml = '<tr><td colspan="2" class="mag-muted">-</td></tr>';
	}
	$('#ts_top_days_tbody').html(tdHtml);

	destroyChart();
	if (typeof Chart === 'undefined') {
		$('#ts_chart_note').text(tr('Chart.js unavailable.', 'Библиотека Chart.js недоступна.'));
		return;
	}
	if (series.labels.length === 0) {
		$('#ts_chart_note').text(tr('No vnStat samples collected for this period yet.', 'За выбранный период ещё нет данных vnStat.'));
		return;
	}
	$('#ts_chart_note').text('');
	var canvas = document.getElementById('ts_vn_chart');
	if (!canvas) return;
	var colors = getThemeColors();
	tsState.chart = new Chart(canvas.getContext('2d'), {
		type: 'bar',
		data: {
			labels: series.labels,
			datasets: [
				{ label: 'RX (MB)', data: series.rx, backgroundColor: colors.accent, borderRadius: 3 },
				{ label: 'TX (MB)', data: series.tx, backgroundColor: colors.ok, borderRadius: 3 }
			]
		},
		options: {
			responsive: true,
			maintainAspectRatio: false,
			interaction: { mode: 'index', intersect: false },
			plugins: {
				legend: { labels: { color: colors.text } }
			},
			scales: {
				x: { ticks: { color: colors.muted, maxRotation: 45 }, grid: { color: colors.border } },
				y: { beginAtZero: true, ticks: { color: colors.muted }, grid: { color: colors.border } }
			}
		}
	});
}

function schedulePoll(delayMs) {
	if (tsState.destroyed) return;
	if (tsState.pollTimer) { clearTimeout(tsState.pollTimer); tsState.pollTimer = null; }
	if (document.hidden) return;
	tsState.pollTimer = setTimeout(function () {
		tsState.pollTimer = null;
		fetchTraffic();
	}, delayMs);
}

function fetchTraffic() {
	if (tsState.destroyed || tsState.inFlight || document.hidden) return;
	tsState.inFlight = true;
	$.ajax({
		url: '/magmucot_api.cgi',
		method: 'GET',
		data: { action: 'stats_traffic' },
		dataType: 'json',
		cache: false,
		timeout: 15000
	}).done(function (d) {
		if (tsState.destroyed) return;
		if (!d || d.ok === false) {
			showError((d && d.error) ? String(d.error) : tr('Failed to load traffic statistics.', 'Не удалось загрузить статистику трафика.'));
			tsState.backoff = Math.min(60000, (tsState.backoff || 3000) * 2);
			schedulePoll(tsState.backoff);
			return;
		}
		hideError();
		tsState.backoff = 0;
		tsState.lastData = d;
		if (d.hw_accel_caveat) $('#ts_caveat_banner').addClass('is-visible is-warn');
		else $('#ts_caveat_banner').removeClass('is-visible');
		renderInterfaces(normalizeInterfaces(d.interfaces || d.ifaces || []), Date.now());
		renderArp((d.arp && d.arp.devices) || d.arp || d.devices || d.clients || []);
		renderVnstat(d);
		$('#ts_updated').text(tr('Updated:', 'Обновлено:') + ' ' + new Date().toLocaleTimeString());
		schedulePoll(4000);
	}).fail(function () {
		if (tsState.destroyed) return;
		showError(tr('Cannot reach /magmucot_api.cgi. Retrying...', 'Нет ответа от /magmucot_api.cgi. Повтор...'));
		tsState.backoff = Math.min(60000, (tsState.backoff || 3000) * 2);
		schedulePoll(tsState.backoff);
	}).always(function () {
		tsState.inFlight = false;
	});
}

function cleanup() {
	tsState.destroyed = true;
	if (tsState.pollTimer) { clearTimeout(tsState.pollTimer); tsState.pollTimer = null; }
	destroyChart();
}

function onVisibilityChange() {
	if (document.hidden) {
		if (tsState.pollTimer) { clearTimeout(tsState.pollTimer); tsState.pollTimer = null; }
	} else if (!tsState.destroyed) {
		fetchTraffic();
	}
}

function initial() {
	if (based_modelid != 'RT-BE58U' || re_mode == '1') {
		location.replace('/index.asp');
		return;
	}
	show_menu();
	applyStaticI18n();
	// Move the history panel once, before live counters and ARP rows change height.
	if (window.location.hash === '#vnstat') $('#ts_vn_panel').insertBefore('#ts_iface_panel');
	$('#ts_btn_refresh').on('click', fetchTraffic);
	$('.mag-tab[data-vntab]').on('click', function () {
		tsState.vnTab = this.getAttribute('data-vntab');
		$('.mag-tab[data-vntab]').removeClass('is-active');
		$(this).addClass('is-active');
		if (tsState.lastData) renderVnstat(tsState.lastData);
	});
	$('#ts_vn_iface').on('change', function () {
		tsState.vnIface = this.value;
		if (tsState.lastData) renderVnstat(tsState.lastData);
	});
	document.addEventListener('visibilitychange', onVisibilityChange);
	window.addEventListener('pagehide', cleanup);
	window.addEventListener('pageshow', function (event) {
		if (!event.persisted) return;
		tsState.destroyed = false;
		onVisibilityChange();
	});
	fetchTraffic();
}
</script>
</head>
<body onload="initial();" onunLoad="return unload_body();" class="bg">
<div id="TopBanner"></div>
<div id="Loading" class="popup_bg"></div>

<iframe name="hidden_frame" id="hidden_frame" src="" width="0" height="0" frameborder="0"></iframe>
<form method="post" name="form" id="ruleForm" action="/start_apply.htm" target="hidden_frame">
<input type="hidden" name="current_page" value="Tools_TrafficStats.asp">
<input type="hidden" name="next_page" value="Tools_TrafficStats.asp">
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
                    <div class="formfonttitle" id="mag_page_title">Tools - Traffic Stats</div>
                    <div style="margin:10px 0 10px 5px;" class="splitLine"></div>
                    <div class="mag-page">
                      <p class="mag-intro" id="mag_intro"></p>
                      <div id="ts_error_banner" class="mag-banner"></div>
                      <div id="ts_caveat_banner" class="mag-banner"></div>
                      <div class="mag-toolbar">
                        <div class="mag-btn-group">
                          <button type="button" class="mag-btn mag-btn-primary" id="ts_btn_refresh">Refresh</button>
                          <a class="mag-btn-link" id="ts_export_json" href="/magmucot_api.cgi?action=stats_export&amp;format=json" download="traffic-stats.json">Export JSON</a>
                          <a class="mag-btn-link" id="ts_export_csv" href="/magmucot_api.cgi?action=stats_export&amp;format=csv" download="traffic-stats.csv">Export CSV</a>
                        </div>
                        <span class="mag-muted" id="ts_updated"></span>
                      </div>

                      <div class="mag-panel" id="ts_iface_panel">
                        <div class="mag-panel-head"><h3 id="ts_iface_title">Live Interface Counters</h3></div>
                        <div class="mag-table-wrap">
                          <table class="mag-table">
                            <thead>
                              <tr>
                                <th id="ts_th_role">Group</th>
                                <th id="ts_th_iface">Interface</th>
                                <th class="num" id="ts_th_rx">RX Total</th>
                                <th class="num" id="ts_th_tx">TX Total</th>
                                <th class="num" id="ts_th_rx_rate">RX Rate</th>
                                <th class="num" id="ts_th_tx_rate">TX Rate</th>
                              </tr>
                            </thead>
                            <tbody id="ts_iface_tbody"></tbody>
                          </table>
                        </div>
                      </div>

                      <div class="mag-panel">
                        <div class="mag-panel-head"><h3 id="ts_arp_title">Active LAN Devices (ARP)</h3></div>
                        <div class="mag-table-wrap">
                          <table class="mag-table">
                            <thead>
                              <tr>
                                <th id="ts_th_ip">IP Address</th>
                                <th id="ts_th_mac">MAC Address</th>
                                <th id="ts_th_host">Hostname / Interface</th>
                                <th id="ts_th_state">State</th>
                              </tr>
                            </thead>
                            <tbody id="ts_arp_tbody"></tbody>
                          </table>
                        </div>
                      </div>

                      <div class="mag-panel" id="ts_vn_panel">
                        <div class="mag-panel-head">
                          <h3 id="ts_vn_title">Historical Statistics (vnStat 2)</h3>
                          <a class="mag-btn-link" id="ts_vn_service" href="Tools_ServiceCenter.asp#vnstat">Service Center</a>
                          <select id="ts_vn_iface" class="mag-select" style="display:none;"></select>
                        </div>
                        <div id="ts_vn_missing" class="mag-banner"></div>
                        <div id="ts_vn_active" style="display:none;">
                          <div class="mag-tabs">
                            <button type="button" class="mag-tab is-active" data-vntab="hourly" id="ts_tab_hourly">Hourly</button>
                            <button type="button" class="mag-tab" data-vntab="daily" id="ts_tab_daily">Daily</button>
                            <button type="button" class="mag-tab" data-vntab="monthly" id="ts_tab_monthly">Monthly</button>
                          </div>
                          <div id="ts_chart_note" class="mag-muted" style="margin-top:6px;"></div>
                          <div class="mag-chart-box"><canvas id="ts_vn_chart"></canvas></div>
                          <div class="mag-grid-2">
                            <div class="mag-table-wrap">
                              <h4 style="margin:0 0 6px;font-size:13px;" id="ts_top_iface_title">Top Interfaces</h4>
                              <table class="mag-table">
                                <thead><tr><th id="ts_th_ti_name">Interface</th><th class="num" id="ts_th_ti_total">Total</th></tr></thead>
                                <tbody id="ts_top_iface_tbody"></tbody>
                              </table>
                            </div>
                            <div class="mag-table-wrap">
                              <h4 style="margin:0 0 6px;font-size:13px;" id="ts_top_days_title">Top Days</h4>
                              <table class="mag-table">
                                <thead><tr><th id="ts_th_td_date">Date</th><th class="num" id="ts_th_td_total">Total</th></tr></thead>
                                <tbody id="ts_top_days_tbody"></tbody>
                              </table>
                            </div>
                          </div>
                        </div>
                      </div>

                      <div class="mag-muted" id="ts_privacy_note"></div>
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
