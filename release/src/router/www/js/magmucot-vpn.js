/* RT-BE58U only. The package manager observes processes, not VPN sessions. */
var MagmucotVpn = (function () {
	'use strict';

	function open(id) {
		var names = {tailscale: 'Tailscale', netbird: 'NetBird', amneziawg: 'AmneziaWG'};
		var peer = id === 'tailscale' ? 'netbird' : id === 'netbird' ? 'tailscale' : '';
		var ru = document.getElementById('preferred_lang').value === 'RU';
		var timer = null, pending = false, away = false, revision = 0, backoff = 0;
		var job = null, allowed = {}, autostart = false;
		var actions = ['install', 'start', 'stop', 'autostart'];

		function tr(en, russian) { return ru ? russian : en; }
		function el(key) { return document.getElementById('vpn-' + key); }
		function text(key, value) { el(key).textContent = value; }
		function active() { return !away && !document.hidden; }
		function cancelTimer() {
			if (timer !== null) clearTimeout(timer);
			timer = null;
		}
		function schedule(delay) {
			cancelTimer();
			if (active()) timer = setTimeout(poll, delay);
		}
		function lock() {
			allowed = {};
			actions.forEach(function (key) { el(key).disabled = true; });
			el('refresh').disabled = true;
		}
		function report(message, warning) {
			text('result', message);
			el('result').className = warning ? 'vpn-warning' : '';
		}
		function clearStatus(message) {
			lock();
			text('state', message);
			['installed', 'catalog', 'process', 'boot'].forEach(function (key) { text(key, '—'); });
			text('requirements', '');
			text('hint', '');
		}
		function request(method, data, complete) {
			cancelTimer();
			lock();
			pending = true;
			var token = revision;
			function finish(response) {
				pending = false;
				// Don't trust a pre-navigation snapshot. Never repeat a POST.
				if (method === 'GET' && token !== revision) return resume();
				complete(response);
			}
			$.ajax({
				url: '/magmucot_api.cgi', method: method, data: data,
				dataType: 'json', cache: false, timeout: 15000
			}).done(finish).fail(function () { finish(null); });
		}
		function retry() {
			backoff = Math.min(60000, (backoff || 4000) * 2);
			schedule(backoff);
		}
		function version(value) {
			return typeof value === 'string' && /^[vV]?[0-9][A-Za-z0-9.+_:-]{0,47}$/.test(value) ? value : '';
		}
		// Only act on a single, internally consistent status record.
		function validPackage(p) {
			if (!p || typeof p.installed !== 'boolean' || typeof p.autostart !== 'boolean') return false;
			switch (p.state) {
			case 'installed': case 'stopped': case 'running': case 'update_available':
				return p.installed;
			case 'not_installed': case 'missing_dependency':
				return !p.installed;
			case 'missing_usb': case 'unsupported_arch': case 'updating': case 'error':
				return true;
			default:
				return false;
			}
		}
		function readStatus(data) {
			var system = data && data.system, pkg = null, other = null, duplicate = false;
			if (data && data.ok === true && system && system.model === 'RT-BE58U' && Array.isArray(data.packages)) {
				data.packages.forEach(function (p) {
					if (!p) return;
					if (p.id === id) { if (pkg) duplicate = true; pkg = p; }
					if (peer && p.id === peer) { if (other) duplicate = true; other = p; }
				});
			}
			if (duplicate || !validPackage(pkg) || (other && !validPackage(other)) || typeof system.usb_mounted !== 'boolean') {
				clearStatus(tr('Package status unavailable. Retrying…', 'Не удалось получить состояние пакета. Повторная проверка…'));
				el('refresh').disabled = false;
				return retry();
			}
			backoff = 0;
			var state = pkg.state, installed = pkg.installed, running = state === 'running';
			var stable = ['not_installed', 'installed', 'running', 'stopped', 'update_available', 'error'].indexOf(state) >= 0;
			var needsEntware = id !== 'netbird', needsScripts = id === 'amneziawg';
			var storage = system.usb_mounted && (!needsEntware || system.entware_ready === true);
			var ready = storage && (!needsScripts || system.jffs_scripts_enabled === true);
			var conflict = peer && (!other || other.state === 'running' || other.autostart);
			var checks = [], hints = [];
			function check(label, ok) {
				checks.push(label + ': ' + (ok ? tr('Ready', 'Готово') : tr('Not ready', 'Не готово')));
			}
			check('USB', system.usb_mounted);
			if (needsEntware) check('Entware', system.entware_ready === true);
			if (needsScripts) check(tr('JFFS scripts', 'Скрипты JFFS'), system.jffs_scripts_enabled === true);
			if (!system.usb_mounted) hints.push(tr('Connect a writable USB drive (ext4 recommended).', 'Подключите USB-накопитель с доступом на запись (рекомендуется ext4).'));
			var room = false;
			if (system.usb_mounted && !installed && typeof pkg.installed_size === 'number' && pkg.installed_size > 0 &&
				typeof system.usb_free_kb === 'number' && system.usb_free_kb >= 0) {
				// Same minimum as magmucot-svc check_disk_space; the server rechecks.
				var required = Math.floor(pkg.installed_size * 2 / 1024) + 10240;
				room = system.usb_free_kb >= required;
				if (!room) hints.push(tr('Free space required on USB: ', 'Требуется свободного места на USB: ') + Math.ceil(required / 1024) + ' MiB.');
			}
			if (peer && !other) hints.push(tr('Cannot verify the status of ', 'Не удалось проверить состояние ') + names[peer] + '.');
			else if (conflict) hints.push(names[peer] + tr(' is running or scheduled to start. Use one mesh client at a time.', ' запущен или добавлен в автозапуск. Используйте один mesh-клиент за раз.'));
			if (system.mem_avail_kb > 0 && system.mem_avail_kb < 153600) hints.push(tr('Less than 150 MiB of RAM available.', 'Доступно менее 150 МиБ оперативной памяти.'));
			var summary = installed ? tr('Package installed', 'Пакет установлен') : tr('Package not installed', 'Пакет не установлен');
			if (state === 'updating') summary = tr('Package operation in progress', 'Идёт установка или обновление');
			else if (state === 'unsupported_arch') summary = tr('Unsupported platform', 'Платформа не поддерживается');
			else if (!ready || state === 'missing_usb' || state === 'missing_dependency') summary = tr('Check prerequisites', 'Проверьте условия запуска');
			else if (state === 'error') summary = tr('Package error. Check Service Center logs.', 'Ошибка пакета. Проверьте журнал в Центре сервисов.');
			else if (installed && pkg.update_available) summary = tr('Installed version differs from catalog', 'Версия отличается от каталога');
			text('state', summary);
			text('installed', installed ? version(pkg.installed_version) || tr('Yes', 'Да') : storage && stable ? tr('No', 'Нет') : '—');
			text('catalog', version(pkg.available_version) || '—');
			text('process', installed && running ? tr('Detected', 'Обнаружен') :
				installed && (state === 'stopped' || state === 'update_available') ? tr('Not detected', 'Не обнаружен') : '—');
			autostart = pkg.autostart;
			text('boot', autostart ? tr('On', 'Вкл.') : tr('Off', 'Выкл.'));
			text('autostart', autostart ? tr('Disable autostart', 'Отключить автозапуск') : tr('Enable autostart', 'Включить автозапуск'));
			text('requirements', checks.join(' · '));
			text('hint', hints.join(' '));

			// A stopped installation may have lost Entware or JFFS scripts.
			allowed.install = ready && room && !installed && (state === 'not_installed' || state === 'error');
			allowed.start = ready && installed && !conflict && (state === 'stopped' || state === 'update_available' || state === 'installed' || state === 'error');
			allowed.stop = installed && running;
			allowed.autostart = state !== 'updating' && state !== 'unsupported_arch' &&
				(autostart || (stable && installed && ready && !conflict));
			el('install').hidden = installed;
			el('start').hidden = !installed || running;
			el('stop').hidden = !installed || !running;
			el('autostart').hidden = !installed && !autostart;
			actions.forEach(function (key) { el(key).disabled = !allowed[key]; });
			el('refresh').disabled = false;
			schedule(30000);
		}
		function uncertain() {
			job = null;
			clearStatus(tr('Check the current package status.', 'Проверьте текущее состояние пакета.'));
			report(tr('Result unknown. Check Service Center logs before trying again.', 'Результат неизвестен. Перед повтором проверьте журнал в Центре сервисов.'), true);
			el('refresh').disabled = false;
		}
		function readJob(data) {
			if (!data) {
				report(tr('Cannot reach the router. Rechecking the job…', 'Нет ответа от роутера. Повторная проверка задания…'), true);
				return retry();
			}
			if (data.ok !== true || data.job_id !== job.key || data.id !== id || data.action !== job.action) return uncertain();
			backoff = 0;
			if (data.state === 'running') {
				report(tr('Operation in progress…', 'Операция выполняется…'));
				return schedule(3000);
			}
			if (data.state !== 'error' && data.state !== 'ok') return uncertain();
			if (data.state === 'ok' && data.exit_code === 0)
				report(tr('Package command completed.', 'Команда управления пакетом выполнена.'));
			else
				report(tr('Command failed. Check Service Center logs.', 'Ошибка команды. Проверьте журнал в Центре сервисов.'), true);
			job = null;
			poll();
		}
		function poll() {
			if (!active() || pending) return;
			if (job) request('GET', {action: 'job_status', job_id: job.key}, readJob);
			else request('GET', {action: 'status'}, readStatus);
		}
		function apply(action) {
			if (!active() || pending || job || !allowed[action]) return;
			var warning = tr('Changing the VPN service can interrupt remote access. Continue?', 'Изменение работы VPN может прервать удалённый доступ. Продолжить?');
			if (!window.confirm(el(action).textContent + ': ' + names[id] + '?\n' + warning)) return;
			var data = {action: 'pkg_' + action, id: id};
			if (action === 'autostart') data.value = autostart ? '0' : '1';
			report(tr('Sending request…', 'Отправка запроса…'));
			request('POST', data, function (result) {
				if (!result || result.ok !== true) return uncertain();
				if (action === 'autostart') {
					if (result.id !== id || result.autostart !== !autostart) return uncertain();
					report(tr('Autostart setting saved.', 'Настройка автозапуска сохранена.'));
					return poll();
				}
				if (typeof result.job_id !== 'string' || !/^[a-z0-9_-]{1,96}$/.test(result.job_id)) return uncertain();
				job = {key: result.job_id, action: action};
				report(tr('Operation in progress…', 'Операция выполняется…'));
				schedule(3000);
			});
		}
		function pause() {
			revision++;
			cancelTimer();
			lock();
		}
		function resume() {
			if (!active() || pending) return;
			if (job) schedule(3000);
			else poll();
		}
		if (ru) {
			var labels = el('page').querySelectorAll('[data-ru]');
			for (var i = 0; i < labels.length; i++) labels[i].textContent = labels[i].getAttribute('data-ru');
		}
		if (!Object.prototype.hasOwnProperty.call(names, id)) return;
		actions.forEach(function (key) {
			el(key).addEventListener('click', function () { apply(key); });
		});
		el('refresh').addEventListener('click', poll);
		document.addEventListener('visibilitychange', function () { if (document.hidden) pause(); else resume(); });
		window.addEventListener('pagehide', function () { away = true; pause(); });
		window.addEventListener('pageshow', function (event) {
			if (event.persisted) { away = false; resume(); }
		});
		poll();
	}
	return {open: open};
}());
