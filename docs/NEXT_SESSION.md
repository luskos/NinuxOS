> **4 декември 2026: актуалното предаване е `docs/HANDOFF.md` (v3.3.18).** Текстът по-долу е от 14 октомври (мобилният пренос, T125) и е на пауза.

# Продължение за нова сесия — NinuxOS, преносът (T125)

Копирай текста по-долу в новата сесия като първо съобщение.

---

Продължаваме NinuxOS. Прочети първо паметта `ninux-pause-14-oct` и горната секция на `NinuxOS_v3/TODO.md`.

Къде сме: **NinuxOS вече тръгва на истинския ми телефон Xperia PLAY (R800i, Android 2.3.4)** върху ядрото на Sony, без root и без отключен bootloader. Качваме го с `python tools/adb.py carry` (наш adb през WinUSB). Чете екрана (480×854, 32 бита) и рисува NINUXOS/CARRY — видях го да примигва, но **Android го прерисува отгоре**.

Приоритет сега: **root**, за да спрем графиката на Android (surfaceflinger) и екранът да остане само на NinuxOS. След това — бутоните през /dev/input (геймпада и плъзгащата клавиатура).

Как се кара телефонът: USB debugging включен, USB в MSC режим, Zadig е сложил WinUSB на ADB интерфейса (USB ID завършва на 615D). `python tools/adb.py devices` трябва да каже R800i, 2.3.4, uid 2000(shell). Проверявай какво вижда Windows с PowerShell `Get-PnpDevice` по VID_0FCE, преди да пипаш драйвери.

Инструменти (всичко готово, в repo-то): `tools/adb.py`, `tools/fastboot.py` (наши, през WinUSB), `tools/carry.py` (прави boot образите от kernel.sin на Sony), `pyton/many/arm.py` (armlinux backend), `pyton/examples/carry/screen.py`. На компютъра, извън git: `Ninux/phone/zadig-2.9.exe`, фърмуерът и kernel.sin в scratchpad, `build/carry/`.

Правила: звънец накрая на всеки отговор (`python C:/Users/Vatlot/Desktop/claude_done.py`); release с `python tools/release.py NOTES.py` (NOTES.py с Write tool, двойни кавички при апострофи); код пиша аз, ти тестваш по телефона/Y520; питай преди да записваш нещо трайно в телефона. Говори на български.

Започни с: как да дам root на телефона по най-безопасния начин (Xperia PLAY, 2.3.4, bootloader само позволен за отключване, но не отключен) — предложи пътищата и ме питай кой.
