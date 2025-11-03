<table border="20" align="center">
    <tr>
        <td>
            <img src="https://github.com/somenmi/images/raw/main/MAGL/MAGL_2.1.png" width="120" height="120">
        </td>
        <td align="center">
            <h1><b>MAGL</b> (MicAutoGainLock)</h1>
            <p><strong>Умная защита громкости микрофона от автоматического изменения</strong></p><p></p>
        </td>
    </tr>
</table>

<div align="center">

[![Windows](https://img.shields.io/badge/Windows-11|10-0078D6?logo=windows)](https://www.microsoft.com/windows)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Version](https://img.shields.io/badge/Version-2.1-blue.svg)](https://github.com/somenmi/MAGL/releases)

</div>

<h2 align="center">❓ Проблема</h2>

В Windows 11/10 система и приложения самовольно меняют громкость микрофона через AGC (Automatic Gain Control), что приводит к:
- Снижению громкости со 100% до 30-40% без предупреждения
- Необходимости постоянно проверять настройки микрофона
- Проблемам с записью голоса и коммуникацией

> P.S.: Тестирование проводилось на системе Win 11 24H2 (26100.4770) + Win 10 HOME 22H2 (19045.6332)

<h2 align="center"> ✅ Решение</h2>

MAGL постоянно отслеживает громкость микрофона и возвращает её к 100% (N%) через 1 (N) секунду после любого изменения.
> С версии `v2.1` программа обрела `GUI`, теперь все настройки внутри `.exe` файла

<h2 align="center"> 🛠️ Гайд / Мануал</h2>

<div align="center">

[![ГАЙД](https://raw.githubusercontent.com/somenmi/images/refs/heads/main/MAGL/MAGLdesktop.jpg)](https://www.youtube.com/watch?v=aIU1Hh9GgGg)</div>
> На данный момент гайд актуален для версии `2.0.0`, но установка/удаление осталась та же.

<h2 align="center"> 👁️ Особенности</h2>

- **Умный мониторинг** - реагирует только на изменения громкости
- **Быстрая реакция** - восстановление через 1 секунду `N сек. - регулируется`
- **Минимальная нагрузка** - проверка каждые 20-5000ms `(0.02-5 сек.)`
- **Автозапуск** - работает с момента входа в Windows `в свёрнутом режиме в системном трее`
- **Подробное логирование** - видно все изменения громкости
- **Поддержка языков** - RU + EN (чтобы изменить язык, нужно перейти в `Settings > Language`)
- **Сохранение настроек** - рядом с `MAGL.exe` появится файл `magl_settings.cfg`

<h2 align="center"> 📦 Установка</h2>

### Способ 1: Готовая сборка (рекомендуется)
1. Скачайте последнюю версию из [Releases](https://github.com/somenmi/MAGL/releases)
2. Распакуйте архив в любую папку
3. Запустите `INSTALL.bat` **от имени администратора**
4. Опционально перезагрузить ПК, программа уже функционирует

### Способ 2: Сборка из исходного кода

Клонируйте репозиторий:

    git clone https://github.com/somenmi/MAGL.git
    cd MAGL
    cd scripts
    COMPILE.bat
    INSTALL.bat

<h2 align="center"> 🛡️ Решение проблем с антивирусами</h2>

Некоторые антивирусы могут ошибочно определять MAGL как подозрительный файл. Это ложное срабатывание.

### Решения:

1. **Добавьте в исключения антивируса:**
   - Параметры → Безопасность → Защита от вирусов и угроз → Управление настройками (скролл вниз) → Исключения (в разных Win, бывают небольшие отличия)
   - Добавьте папку с MAGL.exe в исключения

2. **Используйте версии** из раздела [Releases](https://github.com/somenmi/MAGL/releases)

3. **Скомпилируйте самостоятельно** из исходного кода

<br><h2 align="center"> 🕹️ Использование</h2>

После установки программа запустится автоматически. Для ручного управления:
- ***Запустите `MAGL.exe`*** - программа работает как в развёрнутом/свёрнутом режиме, так и в системном трее
- ***Запустите `INSTALL.bat` от имени администратора*** - для внедрения в автозапуск при старте системы (+программа запустится и уйдет в трей)

<h2 align="center"> 🗑️ Удаление</h2>

- ***Запустите `UNINSTALL.bat` от имени администратора.***

<br><h2 align="center"> 📁 Структура проекта</h2>

    MAGL ╕︎
         ├─ scripts ┐︎ 
         │︎          ├─ COMPILE.bat    # Компиляция программы
         │︎          ├─ INSTALL.bat    # Установка в автозапуск
         │︎          └─ UNINSTALL.bat  # Полное удаление
         ├─ src ┐︎
         │︎      ├─ MAGL.cpp           # Исходный код
         │︎      ├─ MAGL.ico           # Иконка программы
         │︎      └─ MAGL.rc            # Ресурсы
         │︎
         ├─ legacy ┐︎
         │︎         ├─ [v2.0.0]        # Старые версии
         |         ├─ ...
         │︎         └─ ...
         │︎
         ├─ README.md                 # Документация
         └─ LICENSE                   # Лицензия MIT

<div align="center">

<br>
<br>

<table border="10">
    <tr>
        <td align="center" colspan="2">
            <b>Технические детали</b>
        </td>
    </tr>
    <tr>
        <td>
            <u>Язык:</u>
        </td>
        <td>C++</td>
    </tr>
    <tr>
        <td>
            <u>Библиотеки:</u>
        </td>
        <td>Windows Core Audio API</td>
    </tr>
    <tr>
        <td>
            <u>Совместимость:</u>
        </td>
        <td>Windows 10/11</td>
    </tr>
    <tr>
        <td>
            <u>Лицензия:</u>
        </td>
        <td>MIT</td>
    </tr>
</table>

<br>

<table border="12">
    <tr>
        <td align="center" colspan="2">
            <b>Разработчик</b>
        </td>
    </tr>
    <tr>
        <td>
            GitHub: 
        </td>
        <td>
            <a href="https://github.com/somenmi">somenmi (Yalkee/9lkee)</a>
        </td>
    </tr>
    <tr>
        <td>
            Проект: 
        </td>
        <td>
            <a href="https://github.com/somenmi/MAGL">MAGL</a>
        </td>
    </tr>
</table>

<br>

![Finger](https://github.com/somenmi/images/raw/main/ALL/fing.gif) [![Старые версии](https://github.com/somenmi/images/raw/main/MAGL/old_versions.png)](https://github.com/somenmi/MAGL/tree/main/legacy)

</div>
