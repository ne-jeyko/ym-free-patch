[Русский](#русский) | [English](#english)

# Yandex Music Free Patch

Неофициальный патчер для Windows-приложения Яндекс Музыки. Полные треки на бесплатном аккаунте, без paywall и рекламы.

## Русский

**Что делает**

- Включает `hasPlus` в клиенте — пропадают paywall, баннеры и реклама.
- Ставит качество `lq` (как в бесплатном веб-плеере).
- Разблокирует треки, которые клиент считает недоступными.

**Требования**

- Windows 10/11
- Установленная Яндекс Музыка 5.132.0
- PowerShell 5.1 (встроен в Windows)

**Запуск**

1. Скачай `patch.cmd` и `patch.ps1` в одну папку.
2. Запусти `patch.cmd`.
3. Перезапусти Яндекс Музыку и войди в бесплатный аккаунт.

Откат: `patch.cmd -Restore`.

**Что меняется**

- `resources/app.asar` — точечные замены в JS.
- exe — отключается проверка целостности asar.
- Оригиналы сохраняются в `backup/`.

**Данные**

- Токены и данные аккаунта никуда не отправляются.
- Патчер не делает сетевых запросов.
- Меняются только файлы установленного приложения.

**Ограничения**

- Нужен вход в аккаунт: без логина сервер отдаёт только 30-секундный preview.
- Plus-only треки может резать сервер (403).
- Обновление приложения затирает патч — запусти `patch.cmd` снова.
- Не является официальным продуктом Яндекса.

## English

**What it does**

- Forces `hasPlus` in the client — no paywall, banners or ads.
- Uses `lq` quality (same as the free web player).
- Unlocks tracks the client treats as unavailable.

**Requirements**

- Windows 10/11
- Yandex Music 5.132.0 installed
- PowerShell 5.1 (built into Windows)

**Usage**

1. Download `patch.cmd` and `patch.ps1` into one folder.
2. Run `patch.cmd`.
3. Restart Yandex Music and sign in with a free account.

Restore: `patch.cmd -Restore`.

**What changes**

- `resources/app.asar` — small JS replacements.
- exe — asar integrity check disabled.
- Originals are saved to `backup/`.

**Data**

- Tokens and account data are not sent anywhere.
- The patcher makes no network requests.
- Only files of the installed app are modified.

**Limitations**

- Sign-in is required: anonymous access gives only a 30-second preview.
- Plus-only tracks may still be blocked by the server (403).
- App updates overwrite the patch — run `patch.cmd` again.
- Not affiliated with Yandex.

## Disclaimer

Not affiliated with Yandex. Yandex Music is a trademark of Yandex. Use at your own risk.

## License

MIT
