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
<title><#Web_Title#> - Speedtest</title>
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
.mag-tabs {
	display: flex;
	flex-wrap: wrap;
	gap: 6px;
	margin-bottom: 14px;
	border-bottom: 1px solid var(--wm-border, #6b8fa3);
	padding-bottom: 8px;
}
.mag-tab {
	border: 1px solid var(--wm-border, #6b8fa3);
	background: var(--wm-surface-alt, #3F4B4F);
	color: var(--wm-text, #FFFFFF);
	border-radius: 6px;
	padding: 7px 14px;
	font-size: 13px;
	font-weight: 600;
	cursor: pointer;
}
.mag-tab.is-active {
	background: var(--wm-accent, #006CE1);
	border-color: var(--wm-accent, #006CE1);
	color: var(--wm-on-accent, #FFFFFF);
}
.mag-tab-pane { display: none; }
.mag-tab-pane.is-active { display: block; }
.mag-panel {
	background: var(--wm-surface-alt, #3F4B4F);
	border: 1px solid var(--wm-border, #6b8fa3);
	border-radius: 10px;
	padding: 12px;
	margin-bottom: 14px;
}
.mag-panel h3 {
	margin: 0 0 8px;
	font-size: 14px;
	color: var(--wm-text, #FFFFFF);
}
.mag-banner {
	display: none;
	border-radius: 8px;
	padding: 9px 12px;
	margin-bottom: 12px;
	border: 1px solid var(--wm-border, #6b8fa3);
	background: var(--wm-surface-alt, #3F4B4F);
}
.mag-banner.is-visible { display: block; }
.mag-banner.is-ok { border-color: var(--mag-ok); background: var(--mag-ok-bg); }
.mag-banner.is-warn { border-color: var(--mag-warn); background: var(--mag-warn-bg); }
.mag-banner.is-danger { border-color: var(--mag-danger); background: var(--mag-danger-bg); }
.mag-banner.is-info { border-color: var(--mag-info); background: var(--mag-info-bg); }
.mag-kpi-grid {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(135px, 1fr));
	gap: 10px;
	margin: 10px 0 12px;
}
.mag-kpi {
	background: var(--wm-surface, #4D595D);
	border: 1px solid var(--wm-border, #6b8fa3);
	border-radius: 8px;
	padding: 10px 12px;
}
.mag-kpi-label {
	font-size: 11px;
	text-transform: uppercase;
	color: var(--wm-text-muted, #CCCCCC);
}
.mag-kpi-val {
	font-size: 20px;
	font-weight: 700;
	color: var(--wm-text, #FFFFFF);
	margin-top: 2px;
}
.mag-field {
	display: grid;
	grid-template-columns: 185px 1fr;
	gap: 8px 12px;
	padding: 8px 0;
	align-items: center;
}
.mag-field label { font-weight: 600; color: var(--wm-text, #FFFFFF); }
.mag-field input[type="text"],
.mag-field input[type="number"],
.mag-field select {
	width: 100%;
	max-width: 420px;
	background: var(--wm-surface, #4D595D);
	color: var(--wm-text, #FFFFFF);
	border: 1px solid var(--wm-border, #6b8fa3);
	border-radius: 6px;
	padding: 6px 9px;
	font-size: 12.5px;
}
.mag-actions {
	display: flex;
	flex-wrap: wrap;
	gap: 8px;
	align-items: center;
	margin-top: 10px;
}
.mag-btn {
	appearance: none;
	border: 1px solid var(--wm-border, #6b8fa3);
	background: var(--wm-surface, #4D595D);
	color: var(--wm-text, #FFFFFF);
	border-radius: 6px;
	padding: 6px 14px;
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
.mag-btn-danger {
	border-color: var(--mag-danger);
	color: var(--mag-danger);
	background: transparent;
}
.mag-progress-wrap {
	width: 100%;
	height: 8px;
	background: rgba(127, 127, 127, 0.25);
	border-radius: 99px;
	overflow: hidden;
	margin-top: 8px;
}
.mag-progress-bar {
	height: 100%;
	width: 0%;
	background: var(--wm-accent, #006CE1);
	transition: width 0.2s ease;
}
.mag-note {
	border-left: 3px solid var(--mag-warn);
	background: var(--mag-warn-bg);
	padding: 8px 10px;
	border-radius: 4px;
	font-size: 12px;
	margin: 10px 0;
}
.mag-pre {
	margin: 10px 0 0;
	padding: 9px;
	background: var(--wm-surface, #4D595D);
	border: 1px solid var(--wm-border, #6b8fa3);
	border-radius: 6px;
	color: var(--wm-text, #FFFFFF);
	font-family: ui-monospace, SFMono-Regular, Menlo, Consolas, monospace;
	font-size: 11.5px;
	white-space: pre-wrap;
	word-break: break-word;
}
.mag-table-wrap { overflow-x: auto; -webkit-overflow-scrolling: touch; }
.mag-table {
	width: 100%;
	border-collapse: collapse;
	font-size: 12px;
}
.mag-table th, .mag-table td {
	padding: 6px 8px;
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
.mag-muted { color: var(--wm-text-muted, #CCCCCC); font-size: 12px; }
.mag-divider {
	border-top: 1px solid var(--wm-border, #6b8fa3);
	margin: 14px 0;
}
@media (max-width: 768px) {
	.FormTitle { width: 100% !important; max-width: 100% !important; }
	.mag-page { padding: 4px 4px 16px; }
	.mag-field { grid-template-columns: 1fr; }
	.mag-field input[type="text"],
	.mag-field input[type="number"],
	.mag-field select { max-width: 100%; }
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
	var parts = String(ip || '').trim().split('.');
	if (parts.length !== 4) return false;
	for (var i = 0; i < 4; i++) {
		if (!/^\d{1,3}$/.test(parts[i])) return false;
		var n = parseInt(parts[i], 10);
		if (n < 0 || n > 255) return false;
	}
	return true;
}
function isValidUrlOpt(u) {
	if (!u) return true;
	if (u.length > 512) return false;
	if (!/^https?:\/\//i.test(u)) return false;
	return !/[\s"'`$;|&\\<>]/.test(u);
}
function fmtDec(v) {
	var n = Number(v);
	if (!isFinite(n) || n < 0) return '0.00';
	return n.toFixed(2);
}
function fmtOpt(v, suffix) {
	if (v === null || v === undefined || v === '') return '-';
	var n = Number(v);
	if (!isFinite(n)) return escHtml(v);
	return n.toFixed(2) + (suffix || '');
}
function fmtTs(ts) {
	if (ts === null || ts === undefined || ts === '') return '-';
	var n = Number(ts);
	if (isFinite(n) && n > 1000000000) {
		var d = new Date(n < 1e12 ? n * 1000 : n);
		return d.toLocaleString(IS_RU ? 'ru-RU' : 'en-US');
	}
	return String(ts);
}

var LAN_TEST_BYTES = 8388608;
var spState = {
	lanAbort: null,
	lanRunning: false,
	pollTimer: null,
	inFlight: false,
	statusData: null,
	serversPending: false,
	clientPending: false,
	jobId: '',
	jobTimer: null,
	jobInFlight: false,
	jobBackoff: 0,
	jobError: '',
	backoff: 0,
	destroyed: false
};

function applyStaticI18n() {
	document.title = tr('Speedtest', 'Тест скорости') + ' · LibreSpeed CLI';
	$('#mag_page_title').text(tr('Speedtest: LAN, LibreSpeed and iperf3', 'Тест скорости: LAN, LibreSpeed и iperf3'));
	$('#mag_intro').text(tr(
		'Test LAN speed to the router (built-in, no USB required), Internet speed from the router (LibreSpeed CLI), or LAN throughput via iperf3.',
		'Измеряйте скорость между устройством и роутером (встроенный тест без USB), скорость интернета с роутера (LibreSpeed CLI) или пропускную способность LAN через iperf3.'
	));
	$('#sp_tab_btn_lan').text(tr('Client ↔ Router (LAN)', 'Клиент ↔ Роутер (LAN)'));
	$('#sp_tab_btn_wan').text(tr('Router → Internet (LibreSpeed)', 'Роутер → Интернет (LibreSpeed)'));
	$('#sp_tab_btn_iperf').text(tr('Router ↔ LAN (iperf3)', 'Роутер ↔ LAN (iperf3)'));

	$('#sp_lan_title').text(tr('Built-in LAN Speedtest (Zero USB)', 'Встроенный тест скорости LAN (без USB)'));
	$('#sp_lan_desc').text(tr(
		'Measures latency, jitter, download (8 MB), and upload (8 MB pseudo-random payload) directly against this router over HTTP.',
		'Измеряет задержку, джиттер, загрузку (8 МБ) и отправку (8 МБ псевдослучайных данных) напрямую до роутера.'
	));
	$('#sp_lan_ping_l').text(tr('Ping', 'Пинг'));
	$('#sp_lan_jitter_l').text(tr('Jitter', 'Джиттер'));
	$('#sp_lan_dl_l').text(tr('Download', 'Загрузка'));
	$('#sp_lan_ul_l').text(tr('Upload', 'Отправка'));
	$('#sp_lan_start').text(tr('Start LAN Test', 'Запустить тест LAN'));
	$('#sp_lan_cancel').text(tr('Cancel', 'Отмена'));

	$('#sp_wan_title').text(tr('Router → Internet (LibreSpeed CLI)', 'Роутер → Интернет (LibreSpeed CLI)'));
	$('#sp_wan_cpu_note').text(tr(
		'Note: Router CPU limit applies — RT-BE58U has 3 user CPU cores available (CPU3 is dedicated to Archer packet acceleration). High-gigabit links may be CPU-bound.',
		'Примечание: ограничение CPU роутера — на RT-BE58U для пользовательских задач доступны 3 ядра (CPU3 выделен под ускорение пакетов Archer). На гигабитных каналах скорость может упираться в CPU.'
	));
	$('#sp_wan_service').text(tr('Service Center', 'Центр сервисов'));
	$('#sp_wan_status').text(tr('Checking LibreSpeed CLI…', 'Проверка LibreSpeed CLI…'));
	$('#sp_wan_missing').text(tr(
		'LibreSpeed CLI not found. Check the USB drive and package in Service Center.',
		'LibreSpeed CLI не найден. Проверьте USB-накопитель и состояние пакета в Центре сервисов.'
	));
	$('#sp_lbl_server').text(tr('Server', 'Сервер'));
	$('#sp_server_auto').text(tr('Auto / default server', 'Авто / сервер по умолчанию'));
	$('#sp_load_servers').text(tr('Load server list', 'Загрузить список серверов'));
	$('#sp_lbl_custom_url').text(tr('Custom Server URL', 'Свой URL сервера'));
	$('#sp_custom_url').attr('placeholder', tr('Optional https://speed.example.com', 'Необязательно https://speed.example.com'));
	$('#sp_lbl_duration').text(tr('Duration (5–30 s)', 'Длительность (5–30 с)'));
	$('#sp_lbl_maxmb').text(tr('Data Cap MB (0 or 10–2048)', 'Лимит МБ (0 или 10–2048)'));
	$('#sp_wan_start').text(tr('Start Internet Test', 'Запустить тест интернета'));
	$('#sp_wan_cancel').text(tr('Cancel', 'Отмена'));

	$('#sp_iperf_srv_title').text(tr('iperf3 Server (LAN-only)', 'Сервер iperf3 (только LAN)'));
	$('#sp_lbl_isrv_port').text(tr('Port (1024–65535)', 'Порт (1024–65535)'));
	$('#sp_lbl_isrv_timeout').text(tr('Auto-stop timeout (10–300 s)', 'Таймаут автоостановки (10–300 с)'));
	$('#sp_isrv_start').text(tr('Start Server', 'Запустить сервер'));
	$('#sp_isrv_stop').text(tr('Stop Server', 'Остановить сервер'));
	$('#sp_iperf_cli_title').text(tr('iperf3 Client Test (to LAN host)', 'Клиентский тест iperf3 (до узла LAN)'));
	$('#sp_lbl_icli_target').text(tr('LAN Target IPv4', 'IPv4-адрес узла LAN'));
	$('#sp_lbl_icli_port').text(tr('Port (1024–65535)', 'Порт (1024–65535)'));
	$('#sp_lbl_icli_dur').text(tr('Duration (1–30 s)', 'Длительность (1–30 с)'));
	$('#sp_icli_start').text(tr('Run Client Test', 'Запустить клиент'));
	$('#sp_icli_cancel').text(tr('Cancel', 'Отмена'));
	$('#sp_iperf_hint').text(
		tr('Example LAN client command: ', 'Пример команды на клиенте LAN: ') +
		'iperf3 -c ' + (isValidIpv4(LAN_IP) ? LAN_IP : '192.168.50.1') + ' -p 5201'
	);

	$('#sp_hist_title').text(tr('Recent Test History (last 20)', 'История тестов (последние 20)'));
	$('#sp_th_ts').text(tr('Time', 'Время'));
	$('#sp_th_mode').text(tr('Mode', 'Режим'));
	$('#sp_th_server').text(tr('Server', 'Сервер'));
	$('#sp_th_dl').text(tr('DL (Mbps)', 'Загрузка (Мбит/с)'));
	$('#sp_th_ul').text(tr('UL (Mbps)', 'Отправка (Мбит/с)'));
	$('#sp_th_ping').text(tr('Ping (ms)', 'Пинг (мс)'));
	$('#sp_th_jit').text(tr('Jitter (ms)', 'Джиттер (мс)'));
}

function showBanner(type, msg) {
	$('#sp_notice').removeClass('is-ok is-warn is-danger is-info').addClass('is-visible is-' + type).text(msg);
}
function hideBanner() {
	$('#sp_notice').removeClass('is-visible');
}

function fillRandomBytes(buf) {
	var x = 0x9e3779b9;
	for (var i = 0; i < buf.length; i++) {
		x ^= (x << 13);
		x ^= (x >>> 17);
		x ^= (x << 5);
		buf[i] = x & 0xff;
	}
}

function setLanProgress(pct, msg) {
	$('#sp_lan_bar').css('width', Math.max(0, Math.min(100, pct)) + '%');
	$('#sp_lan_status').text(msg);
}

function runLanSpeedtest() {
	if (spState.lanRunning) return;
	if (typeof fetch === 'undefined') {
		showBanner('danger', tr('Browser fetch API is required for the built-in LAN speedtest.', 'Для встроенного теста LAN требуется поддержка fetch API в браузере.'));
		return;
	}
	hideBanner();
	spState.lanRunning = true;
	var ctrl = (typeof AbortController !== 'undefined') ? new AbortController() : null;
	spState.lanAbort = ctrl;
	var sig = ctrl ? ctrl.signal : undefined;
	$('#sp_lan_start').prop('disabled', true);
	$('#sp_lan_cancel').prop('disabled', false);
	$('#sp_lan_ping, #sp_lan_jitter, #sp_lan_dl, #sp_lan_ul').text('...');

	var pingSamples = [];
	var avgPing = 0;
	var jitter = 0;
	var dlMbps = 0;
	var ulMbps = 0;

	var pingChain = Promise.resolve();
	for (var p = 0; p < 6; p++) {
		(function (idx) {
			pingChain = pingChain.then(function () {
				setLanProgress(5 + idx * 4, tr('Measuring ping ', 'Измерение пинга ') + (idx + 1) + '/6...');
				var t0 = performance.now();
				return fetch('/magmucot_speed.cgi?mode=ping&_=' + Date.now() + '_' + idx, {
					method: 'GET',
					cache: 'no-store',
					credentials: 'same-origin',
					signal: sig
				}).then(function (r) {
					if (!r.ok) throw new Error('HTTP ' + r.status);
					return r.json();
				}).then(function (ping) {
					if (!ping || ping.ok !== true || ping.mode !== 'ping')
						throw new Error(tr('Invalid ping response.', 'Некорректный ответ на пинг.'));
					var dt = performance.now() - t0;
					if (isFinite(dt) && dt >= 0) pingSamples.push(dt);
				});
			});
		})(p);
	}

	pingChain.then(function () {
		var use = pingSamples.length > 1 ? pingSamples.slice(1) : pingSamples;
		var sum = 0;
		for (var i = 0; i < use.length; i++) sum += use[i];
		avgPing = use.length ? sum / use.length : 0;
		var jsum = 0;
		for (var j = 1; j < use.length; j++) jsum += Math.abs(use[j] - use[j - 1]);
		jitter = use.length > 1 ? jsum / (use.length - 1) : 0;
		$('#sp_lan_ping').text(avgPing.toFixed(2) + ' ms');
		$('#sp_lan_jitter').text(jitter.toFixed(2) + ' ms');

		setLanProgress(35, tr('Downloading 8 MB test payload...', 'Загрузка тестовых 8 МБ...'));
		var dlStart = performance.now();
		return fetch('/magmucot_speed.cgi?mode=download&size=' + LAN_TEST_BYTES + '&_=' + Date.now(), {
			method: 'GET',
			cache: 'no-store',
			credentials: 'same-origin',
			signal: sig
		}).then(function (r) {
			if (!r.ok) throw new Error('HTTP ' + r.status);
			return r.arrayBuffer();
		}).then(function (ab) {
			if (!ab || ab.byteLength !== LAN_TEST_BYTES)
				throw new Error(tr('Incomplete download.', 'Тестовые данные загружены не полностью.'));
			var dlSec = Math.max((performance.now() - dlStart) / 1000, 0.001);
			dlMbps = (ab.byteLength * 8) / (dlSec * 1e6);
			$('#sp_lan_dl').text(dlMbps.toFixed(2) + ' Mbps');
		});
	}).then(function () {
		setLanProgress(68, tr('Generating & uploading 8 MB pseudo-random payload...', 'Генерация и отправка 8 МБ данных...'));
		var payload = new Uint8Array(LAN_TEST_BYTES);
		fillRandomBytes(payload);
		var ulStart = performance.now();
		return fetch('/magmucot_speed.cgi?mode=upload&_=' + Date.now(), {
			method: 'POST',
			headers: { 'Content-Type': 'application/octet-stream' },
			body: payload,
			cache: 'no-store',
			credentials: 'same-origin',
			signal: sig
		}).then(function (r) {
			if (!r.ok) throw new Error('HTTP ' + r.status);
			return r.json();
		}).then(function (res) {
			var ulClientMs = Math.max(performance.now() - ulStart, 1);
			if (!res || res.ok !== true || res.mode !== 'upload' || res.bytes !== LAN_TEST_BYTES)
				throw new Error(tr('Incomplete upload.', 'Тестовые данные отправлены не полностью.'));
			var useMs = (res && Number(res.ms) > 10 && Number(res.ms) < ulClientMs * 2) ? Number(res.ms) : ulClientMs;
			ulMbps = (LAN_TEST_BYTES * 8) / ((useMs / 1000) * 1e6);
			$('#sp_lan_ul').text(ulMbps.toFixed(2) + ' Mbps');
		});
	}).then(function () {
		$('#sp_lan_cancel').prop('disabled', true);
		setLanProgress(95, tr('Saving result...', 'Сохранение результата...'));
		return new Promise(function (resolve) {
			$.ajax({
				url: '/magmucot_api.cgi',
				method: 'POST',
				dataType: 'json',
				data: {
					action: 'speed_record_lan',
					dl: fmtDec(dlMbps),
					ul: fmtDec(ulMbps),
					ping: fmtDec(avgPing),
					jitter: fmtDec(jitter)
				},
				timeout: 15000
			}).done(function (d) {
				// record-lan returns the history entry, not an {ok:true} envelope.
				resolve(!!d && d.ok !== false && d.mode === 'lan');
			}).fail(function () { resolve(false); });
		});
	}).then(function (saved) {
		if (!saved) {
			setLanProgress(100, tr('LAN speed measured but not saved.', 'Скорость LAN измерена, но результат не сохранён.'));
			return;
		}
		setLanProgress(100, tr('LAN speedtest completed and recorded.', 'Тест скорости LAN завершён и сохранён.'));
		fetchStatus();
	}).catch(function (err) {
		if (err && err.name === 'AbortError') {
			setLanProgress(0, tr('LAN speedtest cancelled.', 'Тест скорости LAN отменён.'));
		} else {
			setLanProgress(0, tr('LAN speedtest failed: ', 'Ошибка теста LAN: ') + String(err && err.message ? err.message : err));
		}
	}).then(function () {
		spState.lanRunning = false;
		spState.lanAbort = null;
		$('#sp_lan_start').prop('disabled', false);
		$('#sp_lan_cancel').prop('disabled', true);
	});
}

function cancelLanSpeedtest() {
	if (spState.lanAbort) {
		try { spState.lanAbort.abort(); } catch (e) {}
	}
}

function loadServers() {
	// The CLI can contact an external service for its list. Only do this on request.
	if (spState.destroyed || spState.serversPending || !spState.statusData || !spState.statusData.librespeed_installed) return;
	spState.serversPending = true;
	$('#sp_load_servers, #sp_wan_start').prop('disabled', true);
	var note = $('#sp_server_note');
	note.text(tr('Loading…', 'Загрузка…'));
	$.ajax({
		url: '/magmucot_api.cgi',
		method: 'GET',
		data: { action: 'speed_servers' },
		dataType: 'json',
		cache: false,
		timeout: 15000
	}).done(function (d) {
		if (spState.destroyed) return;
		var sel = $('#sp_server');
		var list = Array.isArray(d) ? d : (d && Array.isArray(d.servers) ? d.servers : []);
		var selected = String(sel.val() || '');
		var opts = '';
		for (var i = 0; i < list.length; i++) {
			var s = list[i];
			if (!s || typeof s !== 'object') continue;
			var sid = s.id !== undefined ? String(s.id) : '';
			if (!/^\d+$/.test(sid)) continue;
			var name = String(s.name || s.server || s.url || sid);
			opts += '<option value="' + sid + '"' + (sid === selected ? ' selected' : '') + '>' + escHtml(name) + ' (#' + sid + ')</option>';
		}
		if (opts) sel.html('<option value="">' + escHtml(tr('Auto / default server', 'Авто / сервер по умолчанию')) + '</option>' + opts);
		note.text(opts ? '' : tr('No servers returned. Auto is available.', 'Список пуст. Доступен автоматический выбор.'));
	}).fail(function () {
		if (!spState.destroyed) note.text(tr('Could not load servers. Auto is available.', 'Список не загружен. Доступен автоматический выбор.'));
	}).always(function () {
		spState.serversPending = false;
		if (!spState.destroyed && spState.statusData) renderStatus(spState.statusData);
	});
}

function renderHistory(hist) {
	var rows = '';
	if (Array.isArray(hist) && hist.length > 0) {
		var slice = hist.slice(-20).reverse();
		for (var i = 0; i < slice.length; i++) {
			var h = slice[i] || {};
			rows += '<tr>' +
				'<td>' + escHtml(fmtTs(h.ts || h.timestamp || h.time)) + '</td>' +
				'<td>' + escHtml(h.mode || h.type || '-') + '</td>' +
				'<td>' + escHtml(h.server || h.target || '-') + '</td>' +
				'<td class="num">' + fmtOpt(h.dl !== undefined ? h.dl : h.download_mbps, '') + '</td>' +
				'<td class="num">' + fmtOpt(h.ul !== undefined ? h.ul : h.upload_mbps, '') + '</td>' +
				'<td class="num">' + fmtOpt(h.ping !== undefined ? h.ping : h.ping_ms, '') + '</td>' +
				'<td class="num">' + fmtOpt(h.jitter !== undefined ? h.jitter : h.jitter_ms, '') + '</td>' +
				'</tr>';
		}
	} else {
		rows = '<tr><td colspan="7" class="mag-muted">' + escHtml(tr('No speedtest history yet.', 'История тестов пока пуста.')) + '</td></tr>';
	}
	$('#sp_hist_tbody').html(rows);
}

function renderStatus(d) {
	spState.statusData = d;
	var libreInstalled = d.librespeed_installed === true;
	if (!libreInstalled) $('#sp_wan_missing').addClass('is-visible is-warn');
	else $('#sp_wan_missing').removeClass('is-visible');

	var running = Boolean(d.running);
	var busy = running || spState.clientPending || !!spState.jobId;
	var iperfSrv = Boolean(d.iperf_running);
	var noIperf = d.iperf_installed === false;

	$('#sp_wan_start, #sp_load_servers').prop('disabled', !libreInstalled || busy || spState.serversPending);
	$('#sp_wan_cancel').prop('disabled', !running || d.mode !== 'internet');
	$('#sp_isrv_start').prop('disabled', noIperf || iperfSrv);
	$('#sp_isrv_stop').prop('disabled', !iperfSrv);
	$('#sp_icli_start').prop('disabled', noIperf || busy);
	$('#sp_icli_cancel').prop('disabled', !running || d.mode !== 'iperf-client');

	var wanStatus = d.last_error ? tr('Error: ', 'Ошибка: ') + d.last_error : tr('Idle', 'Ожидание');
	if (running) wanStatus = d.mode === 'iperf-client'
		? tr('Busy: iperf3 test in progress.', 'Занято: выполняется тест iperf3.')
		: tr('Running', 'Выполняется') + (d.mode ? ' (' + d.mode + ')' : '');
	$('#sp_wan_status').text(libreInstalled ? wanStatus : '');
	$('#sp_isrv_status').text(iperfSrv
		? tr('Running on LAN port ', 'Работает на LAN-порту ') + String(d.iperf_port)
		: (noIperf ? tr('iperf3 is not installed', 'iperf3 не установлен') : tr('Stopped', 'Остановлен')));

	var hist = Array.isArray(d.history) ? d.history : [];
	var out = spState.jobError;
	if (spState.clientPending || spState.jobId || (running && d.mode === 'iperf-client')) {
		out = tr('Client test in progress…', 'Выполняется клиентский тест…');
	} else if (!out) {
		for (var i = hist.length - 1; i >= 0; i--) {
			var h = hist[i];
			if (!h || h.mode !== 'iperf-client') continue;
			out = fmtTs(h.timestamp) + ' · ' + h.server + '\n' +
				tr('Download: ', 'Приём: ') + fmtOpt(h.download_mbps, '') + ' · ' +
				tr('Upload: ', 'Передача: ') + fmtOpt(h.upload_mbps, '') + tr(' Mbps', ' Мбит/с');
			break;
		}
	}
	$('#sp_iperf_out').text(out).toggle(!!out);
	renderHistory(hist);
	return busy || iperfSrv;
}

function scheduleJobPoll(delay) {
	clearTimeout(spState.jobTimer);
	spState.jobTimer = null;
	if (!spState.jobId || spState.destroyed || document.hidden || spState.jobInFlight) return;
	spState.jobTimer = setTimeout(pollIperfJob, Math.max(3000, delay));
}

function pollIperfJob() {
	var jid = spState.jobId;
	spState.jobTimer = null;
	if (!jid || spState.destroyed || document.hidden || spState.jobInFlight) return;
	spState.jobInFlight = true;
	$.ajax({
		url: '/magmucot_api.cgi',
		method: 'GET',
		data: { action: 'job_status', job_id: jid },
		dataType: 'json',
		cache: false,
		timeout: 15000
	}).done(function (d) {
		if (spState.destroyed || spState.jobId !== jid) return;
		spState.jobBackoff = 0;
		if (d && d.ok !== false && d.state === 'running') return;
		spState.jobId = '';
		if (!d || d.ok === false || d.state !== 'ok') {
			spState.jobError = (d && (d.log || d.error)) || tr('iperf3 test failed.', 'Тест iperf3 завершился ошибкой.');
			showBanner('danger', spState.jobError);
		} else {
			showBanner('ok', tr('iperf3 test completed.', 'Тест iperf3 завершён.'));
		}
		fetchStatus();
	}).fail(function () {
		spState.jobBackoff = Math.min(60000, (spState.jobBackoff || 3000) * 2);
	}).always(function () {
		spState.jobInFlight = false;
		scheduleJobPoll(spState.jobBackoff);
	});
}

function schedulePoll(delayMs) {
	if (spState.destroyed) return;
	if (spState.pollTimer) { clearTimeout(spState.pollTimer); spState.pollTimer = null; }
	if (document.hidden) return;
	spState.pollTimer = setTimeout(function () {
		spState.pollTimer = null;
		fetchStatus();
	}, delayMs);
}

function speedStatusUnavailable() {
	spState.statusData = null;
	$('#sp_wan_start, #sp_wan_cancel, #sp_load_servers').prop('disabled', true);
	$('#sp_wan_missing').removeClass('is-visible');
	$('#sp_wan_status').text(tr('Cannot check LibreSpeed CLI. Retrying…', 'Не удалось проверить LibreSpeed CLI. Повторяем…'));
	spState.backoff = Math.min(60000, (spState.backoff || 3000) * 2);
	schedulePoll(spState.backoff);
}

function fetchStatus() {
	if (spState.destroyed || spState.inFlight || document.hidden) return;
	spState.inFlight = true;
	$.ajax({
		url: '/magmucot_api.cgi',
		method: 'GET',
		data: { action: 'speed_status' },
		dataType: 'json',
		cache: false,
		timeout: 15000
	}).done(function (d) {
		if (spState.destroyed) return;
		if (!d || d.ok === false || typeof d.librespeed_installed !== 'boolean' || typeof d.running !== 'boolean') {
			speedStatusUnavailable();
			return;
		}
		spState.backoff = 0;
		var active = renderStatus(d);
		schedulePoll(active ? 3000 : 12000);
	}).fail(function () {
		if (!spState.destroyed) speedStatusUnavailable();
	}).always(function () {
		spState.inFlight = false;
	});
}

function postSpeedAction(data, okMsg) {
	var client = data.action === 'speed_iperf_client_start';
	if (client) {
		if (spState.clientPending || spState.jobId) return;
		spState.clientPending = true;
		spState.jobError = '';
		$('#sp_icli_start, #sp_wan_start, #sp_load_servers').prop('disabled', true);
	}
	hideBanner();
	$.ajax({
		url: '/magmucot_api.cgi',
		method: 'POST',
		dataType: 'json',
		data: data,
		timeout: 20000
	}).done(function (d) {
		if (!d || d.ok === false || (client && !d.job_id)) {
			showBanner('danger', (d && d.error) ? String(d.error) : tr('Command failed.', 'Команда не выполнена.'));
			return;
		}
		if (client) {
			spState.jobId = d.job_id;
			spState.jobBackoff = 0;
			scheduleJobPoll(3000);
		}
		if (okMsg) showBanner('ok', okMsg);
		fetchStatus();
	}).fail(function () {
		showBanner('danger', tr('Request failed. Check router connectivity.', 'Ошибка запроса. Проверьте связь с роутером.'));
	}).always(function () {
		if (!client) return;
		spState.clientPending = false;
		if (spState.statusData) renderStatus(spState.statusData);
		else fetchStatus();
	});
}

function startInternetTest() {
	var serverId = String($('#sp_server').val() || '').trim();
	var customUrl = String($('#sp_custom_url').val() || '').trim();
	var duration = parseInt($('#sp_duration').val(), 10);
	var maxMb = parseInt($('#sp_maxmb').val(), 10);

	if (serverId && !/^\d+$/.test(serverId)) {
		showBanner('danger', tr('Invalid server ID.', 'Некорректный ID сервера.'));
		return;
	}
	if (!isValidUrlOpt(customUrl)) {
		showBanner('danger', tr('Custom URL must start with http:// or https:// without special shell characters.', 'Свой URL должен начинаться с http:// или https:// без спецсимволов.'));
		return;
	}
	if (!isFinite(duration) || duration < 5 || duration > 30) {
		showBanner('danger', tr('Duration must be between 5 and 30 seconds.', 'Длительность должна быть от 5 до 30 секунд.'));
		return;
	}
	if (!isFinite(maxMb) || (maxMb !== 0 && (maxMb < 10 || maxMb > 2048))) {
		showBanner('danger', tr('Data cap must be 0 (unlimited) or between 10 and 2048 MB.', 'Лимит данных должен быть 0 (без лимита) или от 10 до 2048 МБ.'));
		return;
	}
	postSpeedAction({
		action: 'speed_run_internet',
		server_id: serverId,
		custom_url: customUrl,
		duration: String(duration),
		max_mb: String(maxMb)
	}, tr('Internet speedtest started.', 'Тест скорости интернета запущен.'));
}

function startIperfServer() {
	var port = parseInt($('#sp_isrv_port').val(), 10);
	var timeout = parseInt($('#sp_isrv_timeout').val(), 10);
	if (!isFinite(port) || port < 1024 || port > 65535) {
		showBanner('danger', tr('Port must be between 1024 and 65535.', 'Порт должен быть от 1024 до 65535.'));
		return;
	}
	if (!isFinite(timeout) || timeout < 10 || timeout > 300) {
		showBanner('danger', tr('Timeout must be between 10 and 300 seconds.', 'Таймаут должен быть от 10 до 300 секунд.'));
		return;
	}
	postSpeedAction({
		action: 'speed_iperf_start',
		port: String(port),
		timeout: String(timeout)
	}, tr('iperf3 server started (LAN only).', 'Сервер iperf3 запущен (только LAN).'));
}

function startIperfClient() {
	var target = String($('#sp_icli_target').val() || '').trim();
	var port = parseInt($('#sp_icli_port').val(), 10);
	var dur = parseInt($('#sp_icli_dur').val(), 10);
	if (!isValidIpv4(target) || !/^(10\.|172\.(1[6-9]|2\d|3[01])\.|192\.168\.)/.test(target) || /(^|\.)0\d/.test(target)) {
		showBanner('danger', tr('Enter a valid LAN IPv4 address.', 'Введите корректный IPv4-адрес узла LAN.'));
		return;
	}
	if (!isFinite(port) || port < 1024 || port > 65535) {
		showBanner('danger', tr('Port must be between 1024 and 65535.', 'Порт должен быть от 1024 до 65535.'));
		return;
	}
	if (!isFinite(dur) || dur < 1 || dur > 30) {
		showBanner('danger', tr('Duration must be between 1 and 30 seconds.', 'Длительность должна быть от 1 до 30 секунд.'));
		return;
	}
	postSpeedAction({
		action: 'speed_iperf_client_start',
		target: target,
		port: String(port),
		duration: String(dur)
	}, tr('iperf3 client test started.', 'Клиентский тест iperf3 запущен.'));
}

function cleanup() {
	spState.destroyed = true;
	clearTimeout(spState.jobTimer);
	if (spState.pollTimer) { clearTimeout(spState.pollTimer); spState.pollTimer = null; }
	cancelLanSpeedtest();
}

function onVisibilityChange() {
	if (document.hidden) {
		clearTimeout(spState.jobTimer);
		if (spState.pollTimer) { clearTimeout(spState.pollTimer); spState.pollTimer = null; }
	} else if (!spState.destroyed) {
		fetchStatus();
		scheduleJobPoll(3000);
	}
}

function selectSpeedTab(tab) {
	$('.mag-tab[data-tab], .mag-tab-pane').removeClass('is-active');
	$('#sp_tab_btn_' + tab + ', #sp_pane_' + tab).addClass('is-active');
}

function initial() {
	if (based_modelid != 'RT-BE58U' || re_mode == '1') {
		location.replace('/index.asp');
		return;
	}
	show_menu();
	applyStaticI18n();
	$('.mag-tab[data-tab]').on('click', function () { selectSpeedTab(this.getAttribute('data-tab')); });
	if (window.location.hash === '#librespeed') selectSpeedTab('wan');
	$('#sp_lan_start').on('click', runLanSpeedtest);
	$('#sp_lan_cancel').on('click', cancelLanSpeedtest);
	$('#sp_load_servers').on('click', loadServers);
	$('#sp_wan_start').on('click', startInternetTest);
	$('#sp_wan_cancel').on('click', function () { postSpeedAction({ action: 'speed_cancel' }, tr('Cancellation requested.', 'Запрошена отмена.')); });
	$('#sp_isrv_start').on('click', startIperfServer);
	$('#sp_isrv_stop').on('click', function () { postSpeedAction({ action: 'speed_iperf_stop' }, tr('iperf3 server stopped.', 'Сервер iperf3 остановлен.')); });
	$('#sp_icli_start').on('click', startIperfClient);
	$('#sp_icli_cancel').on('click', function () { postSpeedAction({ action: 'speed_cancel' }, tr('Cancellation requested.', 'Запрошена отмена.')); });

	document.addEventListener('visibilitychange', onVisibilityChange);
	window.addEventListener('pagehide', cleanup);
	window.addEventListener('pageshow', function (event) {
		if (!event.persisted) return;
		spState.destroyed = false;
		onVisibilityChange();
	});
	fetchStatus();
}
</script>
</head>
<body onload="initial();" onunLoad="return unload_body();" class="bg">
<div id="TopBanner"></div>
<div id="Loading" class="popup_bg"></div>

<iframe name="hidden_frame" id="hidden_frame" src="" width="0" height="0" frameborder="0"></iframe>
<form method="post" name="form" id="ruleForm" action="/start_apply.htm" target="hidden_frame">
<input type="hidden" name="current_page" value="Tools_Speedtest.asp">
<input type="hidden" name="next_page" value="Tools_Speedtest.asp">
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
                    <div class="formfonttitle" id="mag_page_title">Tools - Speedtest</div>
                    <div style="margin:10px 0 10px 5px;" class="splitLine"></div>
                    <div class="mag-page">
                      <p class="mag-intro" id="mag_intro"></p>
                      <div id="sp_notice" class="mag-banner"></div>

                      <div class="mag-tabs">
                        <button type="button" class="mag-tab is-active" data-tab="lan" id="sp_tab_btn_lan">Client ↔ Router (LAN)</button>
                        <button type="button" class="mag-tab" data-tab="wan" id="sp_tab_btn_wan">Router → Internet</button>
                        <button type="button" class="mag-tab" data-tab="iperf" id="sp_tab_btn_iperf">Router ↔ LAN (iperf3)</button>
                      </div>

                      <div id="sp_pane_lan" class="mag-tab-pane is-active">
                        <div class="mag-panel">
                          <h3 id="sp_lan_title">Built-in LAN Speedtest</h3>
                          <p class="mag-muted" id="sp_lan_desc" style="margin:0 0 8px;"></p>
                          <div class="mag-kpi-grid">
                            <div class="mag-kpi"><div class="mag-kpi-label" id="sp_lan_ping_l">Ping</div><div class="mag-kpi-val" id="sp_lan_ping">-</div></div>
                            <div class="mag-kpi"><div class="mag-kpi-label" id="sp_lan_jitter_l">Jitter</div><div class="mag-kpi-val" id="sp_lan_jitter">-</div></div>
                            <div class="mag-kpi"><div class="mag-kpi-label" id="sp_lan_dl_l">Download</div><div class="mag-kpi-val" id="sp_lan_dl">-</div></div>
                            <div class="mag-kpi"><div class="mag-kpi-label" id="sp_lan_ul_l">Upload</div><div class="mag-kpi-val" id="sp_lan_ul">-</div></div>
                          </div>
                          <div class="mag-progress-wrap"><div id="sp_lan_bar" class="mag-progress-bar"></div></div>
                          <div id="sp_lan_status" class="mag-muted" style="margin-top:6px;"></div>
                          <div class="mag-actions">
                            <button type="button" class="mag-btn mag-btn-primary" id="sp_lan_start">Start LAN Test</button>
                            <button type="button" class="mag-btn mag-btn-danger" id="sp_lan_cancel" disabled="disabled">Cancel</button>
                          </div>
                        </div>
                      </div>

                      <div id="sp_pane_wan" class="mag-tab-pane">
                        <div class="mag-panel">
                          <h3 id="sp_wan_title">Router → Internet (LibreSpeed CLI)</h3>
                          <div id="sp_wan_missing" class="mag-banner"></div>
                          <div class="mag-note" id="sp_wan_cpu_note"></div>
                          <div class="mag-field">
                            <label for="sp_server" id="sp_lbl_server">Server</label>
                            <div>
                              <select id="sp_server"><option id="sp_server_auto" value="">Auto / default server</option></select>
                              <div class="mag-actions">
                                <button type="button" class="mag-btn" id="sp_load_servers" disabled="disabled">Load server list</button>
                                <span id="sp_server_note" class="mag-muted" role="status"></span>
                              </div>
                            </div>
                          </div>
                          <div class="mag-field">
                            <label for="sp_custom_url" id="sp_lbl_custom_url">Custom Server URL</label>
                            <input type="text" id="sp_custom_url" placeholder="https://..." />
                          </div>
                          <div class="mag-field">
                            <label for="sp_duration" id="sp_lbl_duration">Duration (5–30 s)</label>
                            <input type="number" id="sp_duration" min="5" max="30" value="10" />
                          </div>
                          <div class="mag-field">
                            <label for="sp_maxmb" id="sp_lbl_maxmb">Data Cap MB</label>
                            <input type="number" id="sp_maxmb" min="0" max="2048" value="0" />
                          </div>
                          <div id="sp_wan_status" class="mag-muted" style="margin-top:6px;"></div>
                          <div class="mag-actions">
                            <button type="button" class="mag-btn mag-btn-primary" id="sp_wan_start" disabled="disabled">Start Internet Test</button>
                            <button type="button" class="mag-btn mag-btn-danger" id="sp_wan_cancel" disabled="disabled">Cancel</button>
                            <a id="sp_wan_service" href="Tools_ServiceCenter.asp#librespeed">Service Center</a>
                          </div>
                        </div>
                      </div>

                      <div id="sp_pane_iperf" class="mag-tab-pane">
                        <div class="mag-panel">
                          <h3 id="sp_iperf_srv_title">iperf3 Server (LAN-only)</h3>
                          <div class="mag-field">
                            <label for="sp_isrv_port" id="sp_lbl_isrv_port">Port</label>
                            <input type="number" id="sp_isrv_port" min="1024" max="65535" value="5201" />
                          </div>
                          <div class="mag-field">
                            <label for="sp_isrv_timeout" id="sp_lbl_isrv_timeout">Timeout (s)</label>
                            <input type="number" id="sp_isrv_timeout" min="10" max="300" value="120" />
                          </div>
                          <div id="sp_isrv_status" class="mag-muted"></div>
                          <div id="sp_iperf_hint" class="mag-muted" style="margin-top:4px;font-family:ui-monospace,SFMono-Regular,Menlo,Consolas,monospace;"></div>
                          <div class="mag-actions">
                            <button type="button" class="mag-btn mag-btn-primary" id="sp_isrv_start">Start Server</button>
                            <button type="button" class="mag-btn mag-btn-danger" id="sp_isrv_stop" disabled="disabled">Stop Server</button>
                          </div>

                          <div class="mag-divider"></div>

                          <h3 id="sp_iperf_cli_title">iperf3 Client Test</h3>
                          <div class="mag-field">
                            <label for="sp_icli_target" id="sp_lbl_icli_target">Target IPv4</label>
                            <input type="text" id="sp_icli_target" placeholder="192.168.50.100" />
                          </div>
                          <div class="mag-field">
                            <label for="sp_icli_port" id="sp_lbl_icli_port">Port</label>
                            <input type="number" id="sp_icli_port" min="1024" max="65535" value="5201" />
                          </div>
                          <div class="mag-field">
                            <label for="sp_icli_dur" id="sp_lbl_icli_dur">Duration (s)</label>
                            <input type="number" id="sp_icli_dur" min="1" max="30" value="10" />
                          </div>
                          <div class="mag-actions">
                            <button type="button" class="mag-btn mag-btn-primary" id="sp_icli_start">Run Client Test</button>
                            <button type="button" class="mag-btn mag-btn-danger" id="sp_icli_cancel" disabled="disabled">Cancel</button>
                          </div>
                          <pre id="sp_iperf_out" class="mag-pre" style="display:none;"></pre>
                        </div>
                      </div>

                      <div class="mag-panel">
                        <h3 id="sp_hist_title">Recent Test History</h3>
                        <div class="mag-table-wrap">
                          <table class="mag-table">
                            <thead>
                              <tr>
                                <th id="sp_th_ts">Time</th>
                                <th id="sp_th_mode">Mode</th>
                                <th id="sp_th_server">Server</th>
                                <th class="num" id="sp_th_dl">DL (Mbps)</th>
                                <th class="num" id="sp_th_ul">UL (Mbps)</th>
                                <th class="num" id="sp_th_ping">Ping (ms)</th>
                                <th class="num" id="sp_th_jit">Jitter (ms)</th>
                              </tr>
                            </thead>
                            <tbody id="sp_hist_tbody"></tbody>
                          </table>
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
