# QoS, CAKE/SQM и аппаратное ускорение на RT-BE58U

## 1. Архитектура ускорения BCM6765

Несмотря на размещение в SDK `src-rt-5.04behnd.4916`, модель **ASUS RT-BE58U** построена на чипе **BCM6765** (4 ядра Cortex-A53 2.0 ГГц, `isolcpus=3` выделено под Archer, ядра 0–2 доступны Linux и пользовательским сервисам):

- **Flow Cache** (`pktflow.ko`, программное ускорение потоков).
- **Archer** (`archer.ko`, аппаратная разгрузка; **Runner / XRDP отсутствует**).
- Управление выполняется утилитой `/bin/fc` (`fcctl`), а не скриптом `runner`.

## 2. Исправленные ошибки в прошивке

1. **Ядро Linux 4.19 (`release/src-rt/Makefile`)**: `RT-BE58U` копирует `config_base.6a.6764L`, где `CONFIG_NET_SCH_CAKE`, `CONFIG_NET_ACT_CONNMARK` и `CONFIG_NET_EMATCH` были **отключены**, хотя `rc/init.c` объявлял поддержку `cake`, а `start_cake()` скрывал ошибки через `2>/dev/null`. Теперь эти модули включены для `RT-BE58U` (аналогично `config_base.6a.6765`), а статус запуска пишется в `/var/run/cake-qos.status` и `syslog`.
2. **Управление Archer (`release/src/router/rc/sysdeps/init-broadcom.c`)**: в `hnd_nat_ac_init()` для `BCM6765`/`BCM6764`/`BCM6766` вызывался несуществующий скрипт `runner disable/enable`. Исправлено на `fc config --hw-accel 0` (+ `fc flush` при отключении) и `fc config --hw-accel 1`. На моделях Archer (в том числе RT-BE58U) при `fc_disable=1` также выставляется `runner_disable=1`, чтобы статус не показывал противоречие «Archer включён, Flow Cache выключен». Этот приоритет не переносится на модели с Runner.
3. **Переключатель в WebUI (`LAN → Управление коммутатором`)**: добавлены `fc_disable_force` и `runner_disable_force` в `shared/defaults.c` и выпадающий список `#hnd_accel_tr` на `Advanced_SwitchCtrl_Content.asp`:
   - **Авто (Flow Cache + аппаратное ускорение)** — `fc_disable_force=0`, `runner_disable_force=0`.
   - **Только Flow Cache (программное)** — `fc_disable_force=0`, `runner_disable_force=1`.
   - **Отключено (обработка CPU)** — `fc_disable_force=1`, `runner_disable_force=1`.

   Перезагрузка требуется только при выборе другого режима. Сохранение формы без изменения отображаемого режима не переписывает флаги, в том числе если ранее были сохранены `fc_disable_force=1` и `runner_disable_force=0`. Рядом отображается фактический статус (`Archer` и `Flow Cache` через `fc status`) и предупреждение, если ускорение автоматически отключено активным режимом QoS.

## 3. Расширенные параметры CAKE / SQM

На странице `QoS_EZQoS.asp` при выборе **Cake** доступны (в раскрывающемся блоке **Расширенные CAKE / SQM**, сохраняются в NVRAM `qos_cake_*`):

| Параметр NVRAM | Значения | По умолчанию | Назначение |
|---|---|---|---|
| `qos_cake_prio` | `diffserv3`, `diffserv4`, `diffserv8`, `besteffort` | `diffserv3` (egress) / `besteffort` (ingress) | Модель приоритизации очередей |
| `qos_cake_isolate` | `dual`, `triple-isolate`, `flows` | `dual` (`dual-srchost` / `dual-dsthost`) | Справедливое распределение между устройствами и потоками |
| `qos_cake_rtt` | `internet`, `lan`, `metro`, `regional`, `oceanic`, `satellite` | `internet` (100 мс; выбор при пустом NVRAM) | Оценка RTT для управления задержкой (bufferbloat) |
| `qos_cake_ack` | `none`, `ack-filter`, `ack-filter-aggressive` | `none` | Фильтрация избыточных TCP ACK на асимметричных каналах |
| `qos_cake_wash` | `1`, `0` | `1` | Очистка DSCP на входящем трафике |
| `qos_cake_autorate` | `0`, `1` | `0` | Автоподстройка скорости на входе (`autorate-ingress`) |

Поддерживаются пресеты накладных расходов для **PPPoE**, **IPoE / Ethernet**, **ATM** и **PTM** (`qos_overhead`, `qos_mpu`, `qos_atm`). При активном Traditional QoS, Bandwidth Limiter, GeForce NOW QoS или CAKE и выключенном RouterBoost WebUI предупреждает об автоматическом отключении Flow Cache и Archer со ссылкой на **Управление коммутатором**.

## 4. Диагностика очередей и ограничения

- На странице `QoS_Stats.asp` (при активном CAKE) добавлена панель **Диагностика очередей CAKE / SQM** (`/magmucot_api.cgi?action=stats_qos`): статус `/var/run/cake-qos.status`, состояние `FC`/`Archer`, `Bytes`, `Packets`, `Dropped`, `Overlimits`, `Backlog`, `ECN` для исходящего (`ULIF`) и входящего (`ifb4<wan>`) направлений.
- Ускорение **не отключается глобально**. RouterBoost исключает автоматическое отключение указанными режимами QoS, но не отменяет ручное отключение в **Локальная сеть → Управление коммутатором**.
- При отключённом ускорении весь трафик проходит через CPU (ядра 0–2): максимальная пропускная способность NAT/SQM ограничена производительностью ARM-ядер (ориентировочно ~300–600 Мбит/с; точные цифры требуют замера на физическом RT-BE58U).
- Аппаратный AQM Broadcom (`qos_type=8`) на `BCM6765`/Archer не поддерживается.
- Локальные средства QoS/SQM уменьшают задержки на вашем канале, но **не заменяют** коммерческие маршрутизирующие прокси-сети вроде WTFast/GearUP.
