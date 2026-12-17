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
<title><#Web_Title#> - Service Center</title>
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
	--mag-info-bg: var(--wm-accent-soft, rgba(0, 108, 225, 0.18));
	--mag-info: var(--wm-accent, #4C9FFF);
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
.mag-page *, .mag-page *::before, .mag-page *::after {
	box-sizing: border-box;
}
.mag-page a {
	color: var(--mag-info);
	text-decoration: none;
}
.mag-page a:hover {
	text-decoration: underline;
}
.mag-intro {
	color: var(--wm-text-muted, #CCCCCC);
	margin: 0 0 12px;
}
.mag-toolbar {
	display: flex;
	flex-wrap: wrap;
	gap: 8px;
	align-items: center;
	margin-bottom: 12px;
}
.mag-toolbar input[type="text"],
.mag-toolbar select {
	background: var(--wm-surface-alt, #3F4B4F);
	color: var(--wm-text, #FFFFFF);
	border: 1px solid var(--wm-border, #6b8fa3);
	border-radius: var(--mag-radius);
	padding: 6px 10px;
	font-size: 13px;
}
.mag-res-grid {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(145px, 1fr));
	gap: 8px;
	margin-bottom: 14px;
}
.mag-res-card {
	background: var(--wm-surface-alt, #3F4B4F);
	border: 1px solid var(--wm-border, #6b8fa3);
	border-radius: var(--mag-radius-lg);
	padding: 8px 10px;
}
.mag-res-label {
	font-size: 11px;
	color: var(--wm-text-muted, #CCCCCC);
	margin-bottom: 2px;
	text-transform: uppercase;
	letter-spacing: 0.03em;
}
.mag-res-val {
	font-size: 13px;
	font-weight: 600;
	color: var(--wm-text, #FFFFFF);
	word-break: break-word;
}
.mag-res-sub {
	font-size: 11px;
	color: var(--wm-text-muted, #CCCCCC);
	margin-top: 2px;
}
.mag-banner {
	border-radius: var(--mag-radius-lg);
	padding: 10px 12px;
	margin-bottom: 12px;
	border: 1px solid var(--wm-border, #6b8fa3);
	background: var(--wm-surface-alt, #3F4B4F);
	display: none;
}
.mag-banner.is-visible { display: block; }
.mag-banner.is-ok {
	border-color: var(--mag-ok);
	background: var(--mag-ok-bg);
}
.mag-banner.is-warn {
	border-color: var(--mag-warn);
	background: var(--mag-warn-bg);
}
.mag-banner.is-danger {
	border-color: var(--mag-danger);
	background: var(--mag-danger-bg);
}
.mag-banner.is-info {
	border-color: var(--mag-info);
	background: var(--mag-info-bg);
}
.mag-progress-wrap {
	width: 100%;
	height: 8px;
	background: rgba(127, 127, 127, 0.25);
	border-radius: var(--mag-radius-lg);
	overflow: hidden;
	margin-top: 6px;
}
.mag-progress-bar {
	height: 100%;
	width: 0%;
	background: var(--wm-accent, #006CE1);
	transition: width 0.25s ease;
}
.mag-progress-bar.is-indeterminate {
	width: 35%;
	animation: magIndet 1.4s ease-in-out infinite;
}
@keyframes magIndet {
	0% { margin-left: 0%; }
	50% { margin-left: 65%; }
	100% { margin-left: 0%; }
}
.mag-pkg-grid {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(320px, 1fr));
	gap: 12px;
	margin-bottom: 16px;
}
.mag-pkg-card {
	background: var(--wm-surface-alt, #3F4B4F);
	border: 1px solid var(--wm-border, #6b8fa3);
	border-radius: var(--mag-radius-lg);
	padding: 12px;
	display: flex;
	flex-direction: column;
	gap: 8px;
}
.mag-pkg-head {
	display: flex;
	justify-content: space-between;
	align-items: flex-start;
	gap: 8px;
}
.mag-pkg-title {
	font-size: 15px;
	font-weight: 700;
	color: var(--wm-text, #FFFFFF);
	margin: 0;
}
.mag-pkg-cat {
	font-size: 11px;
	color: var(--wm-text-muted, #CCCCCC);
	margin-top: 2px;
}
.mag-badge {
	display: inline-block;
	padding: 2px 8px;
	border-radius: var(--mag-radius-lg);
	font-size: 11px;
	font-weight: 600;
	white-space: nowrap;
	border: 1px solid transparent;
}
.mag-b-running { color: var(--mag-ok); background: var(--mag-ok-bg); border-color: var(--mag-ok); }
.mag-b-installed { color: var(--mag-info); background: var(--mag-info-bg); border-color: var(--mag-info); }
.mag-b-stopped { color: var(--wm-text-muted, #CCCCCC); background: rgba(127, 127, 127, 0.16); border-color: var(--wm-border, #6b8fa3); }
.mag-b-not_installed { color: var(--wm-text-muted, #CCCCCC); background: rgba(127, 127, 127, 0.10); border-color: var(--wm-border, #6b8fa3); }
.mag-b-updating { color: var(--mag-info); background: var(--mag-info-bg); border-color: var(--mag-info); }
.mag-b-update_available { color: var(--mag-warn); background: var(--mag-warn-bg); border-color: var(--mag-warn); }
.mag-b-error { color: var(--mag-danger); background: var(--mag-danger-bg); border-color: var(--mag-danger); }
.mag-b-missing_dependency,
.mag-b-missing_usb,
.mag-b-unsupported_arch { color: var(--mag-warn); background: var(--mag-warn-bg); border-color: var(--mag-warn); }
.mag-pkg-desc {
	margin: 0;
	color: var(--wm-text, #FFFFFF);
	font-size: 12.5px;
}
.mag-meta {
	display: flex;
	flex-wrap: wrap;
	gap: 6px 12px;
	font-size: 11.5px;
	color: var(--wm-text-muted, #CCCCCC);
}
.mag-meta code, .mag-note code {
	font-family: ui-monospace, SFMono-Regular, Menlo, Consolas, monospace;
	font-size: 11px;
	background: rgba(127, 127, 127, 0.18);
	padding: 1px 5px;
	border-radius: var(--mag-radius);
	color: var(--wm-text, #FFFFFF);
	word-break: break-all;
}
.mag-note {
	border-left: 3px solid var(--mag-info);
	background: var(--mag-info-bg);
	padding: 7px 10px;
	border-radius: var(--mag-radius);
	font-size: 12px;
}
.mag-err-text {
	border-left: 3px solid var(--mag-danger);
	background: var(--mag-danger-bg);
	color: var(--mag-danger);
	padding: 6px 9px;
	border-radius: var(--mag-radius);
	font-size: 12px;
	word-break: break-word;
}
.mag-actions {
	display: flex;
	flex-wrap: wrap;
	gap: 6px;
	align-items: center;
	margin-top: auto;
	padding-top: 6px;
	border-top: 1px solid var(--wm-border, #6b8fa3);
}
.mag-btn {
	appearance: none;
	border: 1px solid var(--wm-border, #6b8fa3);
	background: var(--wm-surface, #4D595D);
	color: var(--wm-text, #FFFFFF);
	border-radius: var(--mag-radius);
	padding: 5px 10px;
	font-size: 12px;
	font-weight: 600;
	cursor: pointer;
	line-height: 1.2;
}
.mag-btn:hover:not(:disabled) {
	border-color: var(--wm-accent, #006CE1);
}
.mag-btn:disabled {
	opacity: 0.45;
	cursor: not-allowed;
}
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
.mag-toggle {
	display: inline-flex;
	align-items: center;
	gap: 5px;
	font-size: 12px;
	color: var(--wm-text-muted, #CCCCCC);
	cursor: pointer;
	margin-left: auto;
}
.mag-panel {
	background: var(--wm-surface-alt, #3F4B4F);
	border: 1px solid var(--wm-border, #6b8fa3);
	border-radius: var(--mag-radius-lg);
	padding: 12px;
	margin-top: 12px;
}
.mag-panel h3 {
	margin: 0 0 8px;
	font-size: 14px;
	color: var(--wm-text, #FFFFFF);
}
.mag-form-row {
	display: flex;
	flex-wrap: wrap;
	gap: 8px;
	align-items: center;
	margin-top: 8px;
}
.mag-form-row select,
.mag-form-row input[type="file"] {
	background: var(--wm-surface, #4D595D);
	color: var(--wm-text, #FFFFFF);
	border: 1px solid var(--wm-border, #6b8fa3);
	border-radius: var(--mag-radius);
	padding: 6px 8px;
	font-size: 12.5px;
	max-width: 100%;
}
.mag-modal-bg {
	display: none;
	position: fixed;
	inset: 0;
	z-index: 9999;
	background: rgba(0, 0, 0, 0.65);
	padding: 16px;
	align-items: center;
	justify-content: center;
}
.mag-modal-bg.is-open { display: flex; }
.mag-modal {
	width: 100%;
	max-width: 820px;
	max-height: 85vh;
	background: var(--wm-surface, #4D595D);
	color: var(--wm-text, #FFFFFF);
	border: 1px solid var(--wm-border, #6b8fa3);
	border-radius: var(--mag-radius-lg);
	display: flex;
	flex-direction: column;
	overflow: hidden;
	box-shadow: 0 12px 32px rgba(0, 0, 0, 0.45);
}
.mag-modal-head {
	display: flex;
	justify-content: space-between;
	align-items: center;
	gap: 8px;
	padding: 10px 14px;
	border-bottom: 1px solid var(--wm-border, #6b8fa3);
}
.mag-modal-body {
	padding: 12px 14px;
	overflow: auto;
	flex: 1;
}
.mag-pre {
	margin: 0;
	padding: 10px;
	background: var(--wm-surface-alt, #3F4B4F);
	border: 1px solid var(--wm-border, #6b8fa3);
	border-radius: var(--mag-radius);
	color: var(--wm-text, #FFFFFF);
	font-family: ui-monospace, SFMono-Regular, Menlo, Consolas, monospace;
	font-size: 11.5px;
	line-height: 1.4;
	white-space: pre-wrap;
	word-break: break-word;
	min-height: 180px;
}
.mag-muted { color: var(--wm-text-muted, #CCCCCC); font-size: 12px; }
@media (max-width: 768px) {
	.FormTitle { width: 100% !important; max-width: 100% !important; }
	.mag-page { padding: 4px 4px 16px; }
	.mag-pkg-grid { grid-template-columns: 1fr; }
	.mag-res-grid { grid-template-columns: repeat(2, minmax(0, 1fr)); }
	.mag-toolbar { flex-direction: column; align-items: stretch; }
	.mag-toggle { margin-left: 0; }
	.mag-form-row { flex-direction: column; align-items: stretch; }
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
function tr(en, ru) { return IS_RU ? ru : en; }
function escHtml(s) {
	return String(s === null || s === undefined ? '' : s)
		.replace(/&/g, '&amp;')
		.replace(/</g, '&lt;')
		.replace(/>/g, '&gt;')
		.replace(/"/g, '&quot;')
		.replace(/'/g, '&#39;');
}
// A catalog entry can only open its own firmware page, never a supplied URL.
var SERVICE_PAGES = {
	'adguardhome': { page: 'Tools_AdGuardHome.asp' },
	'amneziawg': { page: 'Tools_AmneziaWG.asp', usb: true },
	'librespeed': { page: 'Tools_Speedtest.asp', section: '#librespeed' },
	'vnstat': { page: 'Tools_TrafficStats.asp', section: '#vnstat' },
	'syncthing': { page: 'Tools_Syncthing.asp', usb: true },
	'rclone': { page: 'Tools_Rclone.asp', usb: true },
	'zerotier': { page: 'Tools_ZeroTier.asp', usb: true },
	'netbird': { page: 'Tools_NetBird.asp', usb: true },
	'usb-webdav': { page: 'Tools_USBWebDAV.asp', usb: true },
	'threat-guard': { page: 'Tools_ThreatGuard.asp' },
	'notify-hub': { page: 'Tools_Notifications.asp' }
};
var KNOWN_PKG_IDS = Object.keys(SERVICE_PAGES);
function safeUiHref(id, page) {
	if (KNOWN_PKG_IDS.indexOf(id) === -1) return '';
	var target = SERVICE_PAGES[id];
	if (target.page !== page || (target.usb && !usb_support)) return '';
	return target.page + (target.section || '');
}
function safeExternalUrl(url) {
	var u = String(url || '');
	if (/^https?:\/\/[^\s"'<>]+$/i.test(u)) return u;
	return '';
}
function fmtBytes(bytes) {
	var b = Number(bytes);
	if (!isFinite(b) || b < 0) return '-';
	if (b >= 1073741824) return (b / 1073741824).toFixed(2) + ' GB';
	if (b >= 1048576) return (b / 1048576).toFixed(1) + ' MB';
	if (b >= 1024) return (b / 1024).toFixed(0) + ' KB';
	return b.toFixed(0) + ' B';
}
function fmtKb(kb) {
	var k = Number(kb);
	if (!isFinite(k) || k < 0) return '-';
	return fmtBytes(k * 1024);
}

var STATE_META = {
	not_installed: { en: 'Not installed', ru: 'Не установлен' },
	installed: { en: 'Installed', ru: 'Установлен' },
	running: { en: 'Running', ru: 'Работает' },
	stopped: { en: 'Stopped', ru: 'Остановлен' },
	updating: { en: 'Updating', ru: 'Обновляется' },
	update_available: { en: 'Update available', ru: 'Есть обновление' },
	error: { en: 'Error', ru: 'Ошибка' },
	missing_dependency: { en: 'Missing dependency', ru: 'Нет зависимости' },
	missing_usb: { en: 'USB required', ru: 'Нужен USB' },
	unsupported_arch: { en: 'Unsupported arch', ru: 'Неподдерживаемая арх.' }
};
var CAT_LABELS = {
	all: { en: 'All categories', ru: 'Все категории' },
	dns: { en: 'DNS', ru: 'DNS' },
	vpn: { en: 'VPN', ru: 'VPN' },
	security: { en: 'Security', ru: 'Безопасность' },
	monitoring: { en: 'Monitoring', ru: 'Мониторинг' },
	storage: { en: 'Storage', ru: 'Хранилище' },
	diagnostics: { en: 'Diagnostics', ru: 'Диагностика' },
	system: { en: 'System', ru: 'Система' }
};

var scState = {
	statusData: null,
	statusInFlight: false,
	statusTimer: null,
	mutationPending: false,
	jobId: '',
	jobLabel: '',
	jobInFlight: false,
	jobBackoff: 0,
	jobTimer: null,
	activeLogId: '',
	logInFlight: false,
	backoff: 0,
	destroyed: false
};

function applyStaticI18n() {
	document.title = tr('Service Center', 'Центр сервисов');
	$('#mag_page_title').text(tr('Tools - Service Center', 'Инструменты — Центр сервисов'));
	$('#mag_intro').text(tr(
		'Manage optional services, Entware add-ons, built-in security/monitoring modules, backups, and offline package uploads for RT-BE58U.',
		'Управление дополнительными сервисами, пакетами Entware, встроенными модулями безопасности и мониторинга, резервными копиями и офлайн-загрузкой пакетов для RT-BE58U.'
	));
	$('#sc_search').attr('placeholder', tr('Filter packages...', 'Поиск пакетов...'));
	$('#sc_refresh_btn').text(tr('Refresh', 'Обновить'));
	$('#sc_upload_title').text(tr('Offline Package Upload', 'Офлайн-установка пакета'));
	$('#sc_upload_hint').text(tr(
		'Upload a verified .ipk, .tar.gz, .tgz, .zip, or .gz package (max 45 MB). Files are staged in /tmp/magmucot-upload before installation.',
		'Загрузите проверенный файл .ipk, .tar.gz, .tgz, .zip или .gz (макс. 45 МБ). Файл сохраняется в /tmp/magmucot-upload перед установкой.'
	));
	$('#sc_upload_pkg_label').text(tr('Target package:', 'Целевой пакет:'));
	$('#sc_upload_file_label').text(tr('Archive file:', 'Файл архива:'));
	$('#sc_upload_btn').text(tr('Upload & Install', 'Загрузить и установить'));
	$('#sc_log_refresh').text(tr('Refresh', 'Обновить'));
	$('#sc_log_close').text(tr('Close', 'Закрыть'));
	$('#sc_amnezia_note').html(
		'<strong>' + escHtml(tr('Note:', 'Примечание:')) + '</strong> ' +
		escHtml(tr(
			'No telemetry or cloud account is required. Mutating actions require an authenticated POST session.',
			'Телеметрия и облачные аккаунты не требуются. Все изменяющие действия выполняются только через защищённый POST-запрос.'
		))
	);
	var catSel = $('#sc_cat');
	var curCat = catSel.val() || 'all';
	var opts = '';
	Object.keys(CAT_LABELS).forEach(function (k) {
		opts += '<option value="' + escHtml(k) + '"' + (k === curCat ? ' selected="selected"' : '') + '>' +
			escHtml(tr(CAT_LABELS[k].en, CAT_LABELS[k].ru)) + '</option>';
	});
	catSel.html(opts);
}

function showBanner(type, text) {
	var el = $('#sc_notice');
	el.removeClass('is-ok is-warn is-danger is-info').addClass('is-visible is-' + type).text(text);
}
function hideBanner() {
	$('#sc_notice').removeClass('is-visible');
}

function renderRamWarning(d) {
	var warnEl = $('#sc_ram_warn');
	var sys = d.system || d;
	var memAvail = Number(sys.mem_avail_kb);
	var lowRam = (sys.mem_avail_kb !== undefined && sys.mem_avail_kb !== null && isFinite(memAvail) && memAvail < 153600);
	var heavyIds = { adguardhome: true, syncthing: true, netbird: true };
	var heavyInstalled = [];
	var heavyRunning = [];
	if (d && Array.isArray(d.packages)) {
		for (var i = 0; i < d.packages.length; i++) {
			var p = d.packages[i];
			var id = String((p && p.id) || '');
			if (!heavyIds[id]) continue;
			var st = getPkgStateKey(p);
			var isInst = p.installed === true;
			var isRun = (st === 'running') || (p.pid !== undefined && Number(p.pid) > 0);
			if (isRun) heavyRunning.push(p.name || id);
			if (isInst) heavyInstalled.push(p.name || id);
		}
	}
	var multiGo = (heavyRunning.length >= 2 || heavyInstalled.length >= 2);
	if (!lowRam && !multiGo) {
		warnEl.removeClass('is-visible is-warn is-danger');
		return;
	}
	var parts = [];
	if (lowRam) {
		parts.push(tr(
			'Low free RAM: ' + fmtKb(memAvail) + ' available (below 150 MiB threshold).',
			'Мало свободной ОЗУ: доступно ' + fmtKb(memAvail) + ' (ниже порога 150 МиБ).'
		));
	}
	if (heavyRunning.length >= 2) {
		parts.push(tr(
			'Multiple memory-heavy Go daemons are running simultaneously: ' + heavyRunning.join(', ') + '.',
			'Одновременно запущено несколько ресурсоёмких Go-сервисов: ' + heavyRunning.join(', ') + '.'
		));
	} else if (heavyInstalled.length >= 2) {
		parts.push(tr(
			'Multiple memory-heavy Go daemons are installed: ' + heavyInstalled.join(', ') + '.',
			'Установлено несколько ресурсоёмких Go-сервисов: ' + heavyInstalled.join(', ') + '.'
		));
	}
	parts.push(tr(
		'RT-BE58U has 1 GB RAM shared with Wi-Fi 7 drivers and Archer packet acceleration (256 MB NAND). Avoid running unnecessary heavy services simultaneously.',
		'У RT-BE58U всего 1 ГБ ОЗУ, разделяемый с драйверами Wi-Fi 7 и ускорителем Archer (256 МБ NAND). Не запускайте лишние тяжёлые сервисы одновременно.'
	));
	warnEl.removeClass('is-ok is-info is-warn is-danger')
		.addClass('is-visible ' + (lowRam ? 'is-danger' : 'is-warn'))
		.text(parts.join(' '));
}

function renderResources(d) {
	var usbText = d.usb_mounted
		? tr('Mounted', 'Подключён') + (d.usb_free_kb !== undefined ? ' · ' + fmtKb(d.usb_free_kb) + ' ' + tr('free', 'своб.') : '')
		: tr('Not mounted', 'Не подключён');
	var usbSub = d.usb_mounted && d.usb_path ? String(d.usb_path) : tr('USB storage required for add-ons', 'Для аддонов нужен USB-накопитель');
	var ramText = (d.mem_avail_kb !== undefined && d.mem_total_kb !== undefined)
		? fmtKb(d.mem_avail_kb) + ' / ' + fmtKb(d.mem_total_kb)
		: '-';
	var entText = d.entware_ready ? tr('Ready', 'Готов') : tr('Not ready', 'Не готов');
	var jffsSc = d.jffs_scripts_enabled ? tr('Enabled', 'Включены') : tr('Disabled', 'Выключены');

	var items = [
		{ l: tr('Model', 'Модель'), v: d.model || 'RT-BE58U', s: '' },
		{ l: tr('Architecture', 'Архитектура'), v: d.arch || '-', s: '' },
		{ l: tr('USB Storage', 'USB-накопитель'), v: usbText, s: usbSub },
		{ l: tr('JFFS Free', 'Свободно JFFS'), v: fmtKb(d.jffs_free_kb), s: '' },
		{ l: tr('RAM Avail / Total', 'ОЗУ своб. / всего'), v: ramText, s: '' },
		{ l: 'Entware', v: entText, s: d.entware_ready ? '/opt' : tr('Install via USB', 'Требуется установка на USB') },
		{ l: tr('JFFS Scripts', 'Скрипты JFFS'), v: jffsSc, s: '' }
	];
	var html = '';
	for (var i = 0; i < items.length; i++) {
		html += '<div class="mag-res-card">' +
			'<div class="mag-res-label">' + escHtml(items[i].l) + '</div>' +
			'<div class="mag-res-val">' + escHtml(items[i].v) + '</div>' +
			(items[i].s ? '<div class="mag-res-sub">' + escHtml(items[i].s) + '</div>' : '') +
			'</div>';
	}
	$('#sc_resources').html(html);
}

function getPkgStateKey(p) {
	var st = String(p.state || 'not_installed');
	return STATE_META[st] ? st : 'not_installed';
}

function populateUploadSelect(pkgs) {
	var sel = $('#sc_upload_pkg');
	var prev = sel.val();
	var seen = {};
	var html = '';
	var i;
	if (Array.isArray(pkgs)) {
		for (i = 0; i < pkgs.length; i++) {
			var pid = String(pkgs[i].id || '');
			if (pid && !seen[pid]) {
				seen[pid] = true;
				html += '<option value="' + escHtml(pid) + '">' + escHtml((pkgs[i].name || pid) + ' (' + pid + ')') + '</option>';
			}
		}
	}
	for (i = 0; i < KNOWN_PKG_IDS.length; i++) {
		var kid = KNOWN_PKG_IDS[i];
		if (!seen[kid]) {
			html += '<option value="' + escHtml(kid) + '">' + escHtml(kid) + '</option>';
		}
	}
	sel.html(html);
	if (prev) sel.val(prev);
}

function packageBusy() {
	return scState.mutationPending || !!scState.jobId;
}

function setMutationPending(pending) {
	scState.mutationPending = pending;
	$('#sc_upload_btn').prop('disabled', packageBusy());
	if (!scState.destroyed) renderPackages();
}

function renderPackages() {
	var d = scState.statusData;
	if (!d || !Array.isArray(d.packages)) {
		$('#sc_pkg_grid').html('<div class="mag-muted">' + escHtml(tr('No package data available.', 'Нет данных о пакетах.')) + '</div>');
		return;
	}
	var q = String($('#sc_search').val() || '').toLowerCase().trim();
	var cat = String($('#sc_cat').val() || 'all');
	var busyJob = packageBusy();
	var html = '';
	var shown = 0;

	for (var i = 0; i < d.packages.length; i++) {
		var p = d.packages[i];
		var id = String(p.id || '');
		var name = String(p.name || id);
		var desc = IS_RU ? String(p.description_ru || p.description || '') : String(p.description || '');
		var pcat = String(p.category || 'system');
		if (cat !== 'all' && pcat !== cat) continue;
		if (q && (name + ' ' + id + ' ' + desc + ' ' + pcat).toLowerCase().indexOf(q) === -1) continue;
		shown++;

		var st = getPkgStateKey(p);
		var stLabel = tr(STATE_META[st].en, STATE_META[st].ru);
		var isInstalled = p.installed === true;
		var isRunning = (st === 'running') || (p.pid !== undefined && Number(p.pid) > 0);
		var isUpdating = (st === 'updating');
		var blockedEnv = (st === 'missing_dependency' || st === 'missing_usb' || st === 'unsupported_arch');
		var lock = busyJob || isUpdating;

		var builtin = p.install_type === 'builtin';
		var daemon = id !== 'rclone' && id !== 'librespeed' && id !== 'notify-hub';
		var canInstall = !isInstalled && !blockedEnv && !lock;
		var canUpdate = (st === 'update_available' || st === 'installed' || st === 'running' || st === 'stopped' || st === 'error') && !lock && !blockedEnv;
		var canRollback = isInstalled && !lock;
		var canRemove = isInstalled && !lock;
		var canStart = isInstalled && !isRunning && !lock && !blockedEnv;
		var canStop = isRunning && !lock;
		var canRestart = isInstalled && !lock && !blockedEnv;
		var canBackup = isInstalled && !lock;
		var canLogs = isInstalled || st === 'error';
		var canAutostart = isInstalled && !lock;

		var verText = p.installed_version
			? String(p.installed_version) + (p.available_version && p.available_version !== p.installed_version ? ' → ' + String(p.available_version) : '')
			: String(p.version || p.available_version || '-');
		var depsText = Array.isArray(p.dependencies) && p.dependencies.length ? p.dependencies.join(', ') : tr('None', 'Нет');
		var catLabel = CAT_LABELS[pcat] ? tr(CAT_LABELS[pcat].en, CAT_LABELS[pcat].ru) : pcat;
		var uiHref = safeUiHref(id, p.ui_page);
		var homeHref = safeExternalUrl(p.homepage);

		html += '<div class="mag-pkg-card" id="sc_pkg_' + escHtml(id) + '" tabindex="-1" data-pkg="' + escHtml(id) + '">';
		html += '<div class="mag-pkg-head"><div>';
		html += '<h4 class="mag-pkg-title">' + escHtml(name) + '</h4>';
		html += '<div class="mag-pkg-cat">' + escHtml(catLabel) + ' · <code>' + escHtml(id) + '</code>' +
			(p.requires_usb ? ' · USB' : ' · ' + escHtml(tr('Built-in / No USB', 'Встроенный / без USB'))) + '</div>';
		html += '</div><span class="mag-badge mag-b-' + escHtml(st) + '">' + escHtml(stLabel) + '</span></div>';

		html += '<p class="mag-pkg-desc">' + escHtml(desc) + '</p>';

		html += '<div class="mag-meta">';
		html += '<span>' + escHtml(tr('Version:', 'Версия:')) + ' <strong>' + escHtml(verText) + '</strong></span>';
		if (p.architecture) html += '<span>' + escHtml(tr('Arch:', 'Арх.:')) + ' ' + escHtml(p.architecture) + '</span>';
		if (p.license) html += '<span>' + escHtml(tr('License:', 'Лицензия:')) + ' ' + escHtml(p.license) + '</span>';
		if (p.installed_size) html += '<span>' + escHtml(tr('Size:', 'Размер:')) + ' ' + escHtml(fmtBytes(p.installed_size)) + '</span>';
		if (p.ram_estimate_mb) html += '<span>' + escHtml(tr('Est. RAM:', 'Оценка ОЗУ:')) + ' ~' + escHtml(p.ram_estimate_mb) + ' MB</span>';
		if (p.ram_kb !== undefined && p.ram_kb !== null && Number(p.ram_kb) > 0) {
			html += '<span>' + escHtml(tr('Live RAM:', 'Текущ. ОЗУ:')) + ' ' + escHtml(fmtKb(p.ram_kb)) + '</span>';
		}
		if (p.pid !== undefined && p.pid !== null && Number(p.pid) > 0) {
			html += '<span>PID: ' + escHtml(p.pid) + '</span>';
		}
		html += '<span>' + escHtml(tr('Deps:', 'Зависимости:')) + ' ' + escHtml(depsText) + '</span>';
		if (homeHref) {
			html += '<a href="' + escHtml(homeHref) + '" target="_blank" rel="noopener noreferrer">' + escHtml(tr('Homepage', 'Сайт проекта')) + '</a>';
		}
		html += '</div>';

		if (id === 'amneziawg') {
			html += '<div class="mag-note">' +
				escHtml(tr(
					'Manage the package here. For tunnels use the add-on’s own VPN → AmneziaWG entry if installed. SSH diagnostics:',
					'Здесь управляют пакетом. Для туннелей используйте пункт «VPN → AmneziaWG» самого аддона после его установки. Диагностика по SSH:'
				)) + ' <code>/jffs/addons/amneziawg/amneziawg.sh status</code></div>';
		}
		if (p.error) {
			html += '<div class="mag-err-text">' + escHtml(p.error) + '</div>';
		}

		html += '<div class="mag-actions">';
		if (!isInstalled) {
			html += '<button type="button" class="mag-btn mag-btn-primary" data-act="pkg_install" data-id="' + escHtml(id) + '"' + (canInstall ? '' : ' disabled="disabled"') + '>' + escHtml(tr('Install', 'Установить')) + '</button>';
		} else {
			if (!builtin) {
				if (st === 'update_available') {
					html += '<button type="button" class="mag-btn mag-btn-primary" data-act="pkg_update" data-id="' + escHtml(id) + '"' + (canUpdate ? '' : ' disabled="disabled"') + '>' + escHtml(tr('Update', 'Обновить')) + '</button>';
				} else {
					html += '<button type="button" class="mag-btn" data-act="pkg_update" data-id="' + escHtml(id) + '"' + (canUpdate ? '' : ' disabled="disabled"') + '>' + escHtml(tr('Update', 'Обновить')) + '</button>';
				}
			}
			if (daemon) {
				html += '<button type="button" class="mag-btn" data-act="pkg_start" data-id="' + escHtml(id) + '"' + (canStart ? '' : ' disabled="disabled"') + '>' + escHtml(tr('Start', 'Запустить')) + '</button>';
				html += '<button type="button" class="mag-btn" data-act="pkg_stop" data-id="' + escHtml(id) + '"' + (canStop ? '' : ' disabled="disabled"') + '>' + escHtml(tr('Stop', 'Остановить')) + '</button>';
				html += '<button type="button" class="mag-btn" data-act="pkg_restart" data-id="' + escHtml(id) + '"' + (canRestart ? '' : ' disabled="disabled"') + '>' + escHtml(tr('Restart', 'Перезапуск')) + '</button>';
			}
			if (!builtin) html += '<button type="button" class="mag-btn" data-act="pkg_rollback" data-id="' + escHtml(id) + '"' + (canRollback ? '' : ' disabled="disabled"') + '>' + escHtml(tr('Rollback', 'Откат')) + '</button>';
			html += '<button type="button" class="mag-btn" data-act="pkg_backup" data-id="' + escHtml(id) + '"' + (canBackup ? '' : ' disabled="disabled"') + '>' + escHtml(tr('Backup', 'Бэкап')) + '</button>';
			if (!builtin) html += '<button type="button" class="mag-btn mag-btn-danger" data-act="pkg_remove" data-id="' + escHtml(id) + '"' + (canRemove ? '' : ' disabled="disabled"') + '>' + escHtml(tr('Remove', 'Удалить')) + '</button>';
		}
		if (canLogs) {
			html += '<button type="button" class="mag-btn" data-log-id="' + escHtml(id) + '">' + escHtml(tr('Logs', 'Логи')) + '</button>';
		}
		if (uiHref && (id !== 'librespeed' || (isInstalled && !blockedEnv))) {
			html += '<a class="mag-btn-link" href="' + escHtml(uiHref) + '">' + escHtml(tr('Open service page', 'Страница сервиса')) + '</a>';
		}
		if (isInstalled && daemon) {
			html += '<label class="mag-toggle"><input type="checkbox" data-auto-id="' + escHtml(id) + '"' +
				(p.autostart ? ' checked="checked"' : '') + (canAutostart ? '' : ' disabled="disabled"') + ' />' +
				escHtml(tr('Autostart', 'Автозапуск')) + '</label>';
		}
		html += '</div></div>';
	}

	if (shown === 0) {
		html = '<div class="mag-muted">' + escHtml(tr('No packages match your filter.', 'Нет пакетов по выбранному фильтру.')) + '</div>';
	}
	$('#sc_pkg_grid').html(html);
}

function scheduleStatusPoll(delayMs) {
	if (scState.destroyed) return;
	if (scState.statusTimer) {
		clearTimeout(scState.statusTimer);
		scState.statusTimer = null;
	}
	if (document.hidden) return;
	scState.statusTimer = setTimeout(function () {
		scState.statusTimer = null;
		fetchStatus();
	}, delayMs);
}

function fetchStatus() {
	if (scState.destroyed || scState.statusInFlight || document.hidden) return;
	scState.statusInFlight = true;
	$.ajax({
		url: '/magmucot_api.cgi',
		method: 'GET',
		data: { action: 'status' },
		dataType: 'json',
		cache: false,
		timeout: 15000
	}).done(function (d) {
		if (scState.destroyed) return;
		if (!d || d.ok === false) {
			showBanner('danger', (d && d.error) ? String(d.error) : tr('Failed to read service status.', 'Не удалось получить статус сервисов.'));
			scState.backoff = Math.min(60000, (scState.backoff || 4000) * 2);
			scheduleStatusPoll(scState.backoff);
			return;
		}
		scState.backoff = 0;
		var firstLoad = !scState.statusData;
		scState.statusData = d;
		renderResources(d.system || d);
		renderRamWarning(d);
		populateUploadSelect(d.packages);
		renderPackages();
		// Return from a service page to its own card, without activating any action.
		if (firstLoad) {
			var target = location.hash.slice(1);
			if (KNOWN_PKG_IDS.indexOf(target) !== -1) {
				var card = document.getElementById('sc_pkg_' + target);
				if (card) card.focus();
			}
		}
		scheduleStatusPoll(scState.jobId ? 10000 : 20000);
	}).fail(function () {
		if (scState.destroyed) return;
		showBanner('danger', tr('Cannot reach /magmucot_api.cgi. Retrying...', 'Нет ответа от /magmucot_api.cgi. Повтор...'));
		scState.backoff = Math.min(60000, (scState.backoff || 4000) * 2);
		scheduleStatusPoll(scState.backoff);
	}).always(function () {
		scState.statusInFlight = false;
	});
}

function setJobBanner(visible, text, stateType, pct) {
	var el = $('#sc_job_banner');
	if (!visible) {
		el.removeClass('is-visible is-ok is-warn is-danger is-info');
		return;
	}
	el.removeClass('is-ok is-warn is-danger is-info').addClass('is-visible is-' + stateType);
	$('#sc_job_text').text(text);
	var bar = $('#sc_job_bar');
	if (pct !== null && isFinite(pct) && pct >= 0 && pct <= 100) {
		bar.removeClass('is-indeterminate').css('width', pct + '%');
	} else {
		bar.addClass('is-indeterminate').css('width', '');
	}
}

function scheduleJobPoll(delayMs) {
	if (scState.destroyed || !scState.jobId) return;
	if (scState.jobTimer) {
		clearTimeout(scState.jobTimer);
		scState.jobTimer = null;
	}
	if (document.hidden) return;
	scState.jobTimer = setTimeout(function () {
		scState.jobTimer = null;
		pollJobStatus();
	}, delayMs);
}

function startJobPolling(jobId, label) {
	scState.jobId = String(jobId);
	scState.jobLabel = label || jobId;
	setJobBanner(true, scState.jobLabel + ' — ' + tr('in progress...', 'выполняется...'), 'info', null);
	scState.jobBackoff = 0;
	scheduleJobPoll(3000);
}

function pollJobStatus() {
	if (scState.destroyed || !scState.jobId || scState.jobInFlight || document.hidden) return;
	scState.jobInFlight = true;
	var jid = scState.jobId;
	$.ajax({
		url: '/magmucot_api.cgi',
		method: 'GET',
		data: { action: 'job_status', job_id: jid },
		dataType: 'json',
		cache: false,
		timeout: 15000
	}).done(function (d) {
		if (scState.destroyed || scState.jobId !== jid) return;
		scState.jobBackoff = 0;
		var st = String((d && d.state) || '');
		var msg = (d && (d.message || d.detail || d.error || d.step)) ? String(d.message || d.detail || d.error || d.step) : '';
		var pct = (d && d.progress !== undefined) ? Number(d.progress) : null;
		if (st === 'ok' && d.ok !== false) {
			scState.jobId = '';
			setMutationPending(false);
			setJobBanner(true, scState.jobLabel + ': ' + (msg || tr('Completed successfully.', 'Выполнено успешно.')), 'ok', 100);
			fetchStatus();
			return;
		}
		if (st !== 'running' || d.ok === false) {
			if (d && d.log) msg = String(d.log);
			scState.jobId = '';
			setMutationPending(false);
			setJobBanner(true, scState.jobLabel + ': ' + (msg || tr('Operation failed.', 'Операция завершилась с ошибкой.')), 'danger', 100);
			fetchStatus();
			return;
		}
		setJobBanner(true, scState.jobLabel + (msg ? ' — ' + msg : ' — ' + tr('in progress...', 'выполняется...')), 'info', pct);
		scheduleJobPoll(3000);
	}).fail(function () {
		if (scState.destroyed || scState.jobId !== jid) return;
		scState.jobBackoff = Math.min(60000, (scState.jobBackoff || 2000) * 2);
		scheduleJobPoll(scState.jobBackoff);
	}).always(function () {
		scState.jobInFlight = false;
	});
}

function runPackageAction(action, id) {
	if (scState.destroyed || packageBusy()) return;
	if (action === 'pkg_remove') {
		if (!window.confirm(tr('Remove package "', 'Удалить пакет "') + id + tr('"? Configuration backups are preserved where supported.', '"? Поддерживаемые резервные копии конфигурации сохраняются.'))) return;
	}
	setMutationPending(true);
	hideBanner();
	$.ajax({
		url: '/magmucot_api.cgi',
		method: 'POST',
		dataType: 'json',
		data: { action: action, id: id },
		timeout: 20000
	}).done(function (d) {
		if (!d || d.ok === false || !d.job_id) {
			showBanner('danger', (d && d.error) ? String(d.error) : tr('Action failed.', 'Действие не выполнено.'));
			return;
		}
		startJobPolling(d.job_id, action.replace(/^pkg_/, '').toUpperCase() + ' ' + id);
	}).fail(function () {
		showBanner('danger', tr('Request failed. Check router connectivity.', 'Ошибка запроса. Проверьте связь с роутером.'));
	}).always(function () {
		setMutationPending(false);
	});
}

function setAutostart(id, enabled, checkbox) {
	checkbox.disabled = true;
	$.ajax({
		url: '/magmucot_api.cgi',
		method: 'POST',
		dataType: 'json',
		data: { action: 'pkg_autostart', id: id, value: enabled ? '1' : '0' },
		timeout: 15000
	}).done(function (d) {
		if (!d || d.ok === false) {
			checkbox.checked = !enabled;
			showBanner('danger', (d && d.error) ? String(d.error) : tr('Failed to update autostart.', 'Не удалось изменить автозапуск.'));
		} else {
			showBanner('ok', id + ': ' + (enabled ? tr('autostart enabled.', 'автозапуск включён.') : tr('autostart disabled.', 'автозапуск выключен.')));
		}
	}).fail(function () {
		checkbox.checked = !enabled;
		showBanner('danger', tr('Failed to update autostart.', 'Не удалось изменить автозапуск.'));
	}).always(function () {
		checkbox.disabled = false;
	});
}

function openLogs(id) {
	scState.activeLogId = id;
	$('#sc_log_title').text(tr('Logs: ', 'Логи: ') + id);
	$('#sc_log_pre').text(tr('Loading...', 'Загрузка...'));
	$('#sc_log_modal').addClass('is-open');
	fetchLogs();
}
function closeLogs() {
	scState.activeLogId = '';
	$('#sc_log_modal').removeClass('is-open');
}
function fetchLogs() {
	if (!scState.activeLogId || scState.logInFlight) return;
	scState.logInFlight = true;
	var id = scState.activeLogId;
	var lines = $('#sc_log_lines').val() || '100';
	$.ajax({
		url: '/magmucot_api.cgi',
		method: 'GET',
		data: { action: 'pkg_logs', id: id, lines: lines },
		dataType: 'text',
		cache: false,
		timeout: 15000
	}).done(function (out) {
		if (scState.activeLogId !== id) return;
		$('#sc_log_pre').text(out || tr('(empty)', '(пусто)'));
	}).fail(function () {
		if (scState.activeLogId !== id) return;
		$('#sc_log_pre').text(tr('Request failed while loading logs.', 'Ошибка запроса при загрузке логов.'));
	}).always(function () {
		scState.logInFlight = false;
		if (!scState.destroyed && scState.activeLogId !== id) fetchLogs();
	});
}

function isAllowedArchiveName(name) {
	var n = String(name || '');
	return /\.(ipk|tar\.gz|tgz|zip|gz)$/.test(n);
}

function handleOfflineUpload() {
	if (scState.destroyed || packageBusy()) return;
	var pkgId = String($('#sc_upload_pkg').val() || '');
	var fileInput = document.getElementById('sc_upload_file');
	var file = fileInput && fileInput.files && fileInput.files[0];
	var statusEl = $('#sc_upload_status');

	if (!pkgId) {
		statusEl.text(tr('Select a target package.', 'Выберите целевой пакет.'));
		return;
	}
	if (!file) {
		statusEl.text(tr('Choose an archive file first.', 'Сначала выберите файл архива.'));
		return;
	}
	if (!isAllowedArchiveName(file.name)) {
		statusEl.text(tr('Allowed lowercase extensions: .ipk, .tar.gz, .tgz, .zip, .gz', 'Допустимые расширения в нижнем регистре: .ipk, .tar.gz, .tgz, .zip, .gz'));
		return;
	}
	if (file.size > 45 * 1024 * 1024) {
		statusEl.text(tr('File exceeds 45 MB limit.', 'Файл превышает лимит 45 МБ.'));
		return;
	}

	var fd = new FormData();
	fd.append('file', file, file.name);
	setMutationPending(true);
	statusEl.text(tr('Uploading archive...', 'Загрузка архива...'));

	Promise.resolve().then(function () {
		return fetch('/magmucot_upload.cgi', {
			method: 'POST',
			body: fd,
			credentials: 'same-origin'
		});
	}).then(function (resp) {
		return resp.json();
	}).then(function (up) {
		if (!up || up.ok !== true || !up.path) {
			throw new Error((up && up.error) ? String(up.error) : tr('Upload failed.', 'Ошибка загрузки.'));
		}
		statusEl.text(tr('Uploaded. Starting installation...', 'Файл загружен. Запуск установки...'));
		return new Promise(function (resolve, reject) {
			$.ajax({
				url: '/magmucot_api.cgi',
				method: 'POST',
				dataType: 'json',
				data: { action: 'pkg_install_local', id: pkgId, path: String(up.path) },
				timeout: 20000
			}).done(resolve).fail(function () {
				reject(new Error(tr('Failed to trigger local installation.', 'Не удалось запустить локальную установку.')));
			});
		});
	}).then(function (inst) {
		if (!inst || inst.ok === false || !inst.job_id) {
			throw new Error((inst && inst.error) ? String(inst.error) : tr('Installation failed.', 'Ошибка установки.'));
		}
		fileInput.value = '';
		statusEl.text(tr('Installation started.', 'Установка запущена.'));
		startJobPolling(inst.job_id, 'INSTALL-LOCAL ' + pkgId);
	}).catch(function (err) {
		statusEl.text(String(err && err.message ? err.message : err));
	}).then(function () {
		setMutationPending(false);
	});
}

function cleanupTimers() {
	scState.destroyed = true;
	if (scState.statusTimer) { clearTimeout(scState.statusTimer); scState.statusTimer = null; }
	if (scState.jobTimer) { clearTimeout(scState.jobTimer); scState.jobTimer = null; }
}

function onVisibilityChange() {
	if (document.hidden) {
		if (scState.statusTimer) { clearTimeout(scState.statusTimer); scState.statusTimer = null; }
		if (scState.jobTimer) { clearTimeout(scState.jobTimer); scState.jobTimer = null; }
	} else if (!scState.destroyed) {
		fetchStatus();
		if (scState.jobId) scheduleJobPoll(3000);
	}
}

function bindEvents() {
	$('#sc_search').on('input', renderPackages);
	$('#sc_cat').on('change', renderPackages);
	$('#sc_refresh_btn').on('click', function () { hideBanner(); fetchStatus(); });
	$('#sc_upload_btn').on('click', handleOfflineUpload);
	$('#sc_log_refresh').on('click', fetchLogs);
	$('#sc_log_lines').on('change', fetchLogs);
	$('#sc_log_close').on('click', closeLogs);
	$('#sc_log_modal').on('click', function (e) {
		if (e.target === this) closeLogs();
	});
	$('#sc_pkg_grid').on('click', 'button[data-act]', function () {
		runPackageAction(this.getAttribute('data-act'), this.getAttribute('data-id'));
	});
	$('#sc_pkg_grid').on('click', 'button[data-log-id]', function () {
		openLogs(this.getAttribute('data-log-id'));
	});
	$('#sc_pkg_grid').on('change', 'input[data-auto-id]', function () {
		setAutostart(this.getAttribute('data-auto-id'), this.checked, this);
	});
	$(document).on('keydown', function (e) {
		if (e.key === 'Escape' && scState.activeLogId) closeLogs();
	});
	document.addEventListener('visibilitychange', onVisibilityChange);
	window.addEventListener('pagehide', cleanupTimers);
	window.addEventListener('pageshow', function (event) {
		if (!event.persisted) return;
		scState.destroyed = false;
		onVisibilityChange();
	});
}

function initial() {
	if (based_modelid != 'RT-BE58U' || re_mode == '1') {
		location.replace('/index.asp');
		return;
	}
	show_menu();
	applyStaticI18n();
	populateUploadSelect([]);
	bindEvents();
	fetchStatus();
}
</script>
</head>
<body onload="initial();" onunLoad="return unload_body();" class="bg">
<div id="TopBanner"></div>
<div id="Loading" class="popup_bg"></div>

<iframe name="hidden_frame" id="hidden_frame" src="" width="0" height="0" frameborder="0"></iframe>
<form method="post" name="form" id="ruleForm" action="/start_apply.htm" target="hidden_frame">
<input type="hidden" name="current_page" value="Tools_ServiceCenter.asp">
<input type="hidden" name="next_page" value="Tools_ServiceCenter.asp">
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
                    <div class="formfonttitle" id="mag_page_title">Tools - Service Center</div>
                    <div style="margin:10px 0 10px 5px;" class="splitLine"></div>
                    <div class="mag-page">
                      <p class="mag-intro" id="mag_intro"></p>
                      <div id="sc_notice" class="mag-banner"></div>
                      <div id="sc_job_banner" class="mag-banner">
                        <div id="sc_job_text"></div>
                        <div class="mag-progress-wrap"><div id="sc_job_bar" class="mag-progress-bar is-indeterminate"></div></div>
                      </div>
                      <div id="sc_resources" class="mag-res-grid"></div>
                      <div id="sc_ram_warn" class="mag-banner"></div>
                      <div class="mag-toolbar">
                        <input type="text" id="sc_search" placeholder="Filter packages..." />
                        <select id="sc_cat"></select>
                        <button type="button" class="mag-btn" id="sc_refresh_btn">Refresh</button>
                      </div>
                      <div id="sc_pkg_grid" class="mag-pkg-grid"></div>
                      <div class="mag-panel">
                        <h3 id="sc_upload_title">Offline Package Upload</h3>
                        <div class="mag-muted" id="sc_upload_hint"></div>
                        <div class="mag-form-row">
                          <label id="sc_upload_pkg_label" for="sc_upload_pkg">Target package:</label>
                          <select id="sc_upload_pkg"></select>
                          <label id="sc_upload_file_label" for="sc_upload_file">Archive file:</label>
                          <input type="file" id="sc_upload_file" accept=".ipk,.tar.gz,.tgz,.zip,.gz" />
                          <button type="button" class="mag-btn mag-btn-primary" id="sc_upload_btn">Upload &amp; Install</button>
                        </div>
                        <div id="sc_upload_status" class="mag-muted" style="margin-top:8px;"></div>
                      </div>
                      <div class="mag-muted" id="sc_amnezia_note" style="margin-top:12px;"></div>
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

<div id="sc_log_modal" class="mag-modal-bg" role="dialog" aria-modal="true" aria-labelledby="sc_log_title">
  <div class="mag-modal">
    <div class="mag-modal-head">
      <strong id="sc_log_title">Logs</strong>
      <div style="display:flex;gap:6px;align-items:center;">
        <select id="sc_log_lines" style="background:var(--wm-surface-alt,#3F4B4F);color:var(--wm-text,#fff);border:1px solid var(--wm-border,#6b8fa3);border-radius:var(--mag-radius);padding:4px 6px;">
          <option value="50">50</option>
          <option value="100" selected="selected">100</option>
          <option value="200">200</option>
        </select>
        <button type="button" class="mag-btn" id="sc_log_refresh">Refresh</button>
        <button type="button" class="mag-btn" id="sc_log_close">Close</button>
      </div>
    </div>
    <div class="mag-modal-body">
      <pre id="sc_log_pre" class="mag-pre"></pre>
    </div>
  </div>
</div>
</body>
</html>
