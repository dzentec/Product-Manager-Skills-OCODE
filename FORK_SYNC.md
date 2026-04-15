# Синхронизация с форком

Этот файл объясняет, как поддерживать форк актуальным и как работает механизм быстрого разворачивания.

## Структура форка

```
dzentec/Product-Manager-Skills-OCODE (форк)
├── ... (оригинальные файлы из deanpeters/Product-Manager-Skills)
└── opencode/                    ← OpenCode-адаптация (вся наша работа)
    ├── AGENTS.md
    ├── START_HERE.md
    ├── bootstrap.ps1
    ├── bootstrap.sh
    ├── .opencode/
    │   ├── commands/            ← 7 slash-команд
    │   └── skills/pm-core/     ← Skills index
    ├── skills/                  ← 9 core skills (локально)
    ├── catalog/
    └── docs/
```

## Как синхронизировать локальную работу с форком

### Шаг 1: Инициализировать git в рабочей папке (если не сделано)

```powershell
cd "d:\Tasks\My\PM Skiils"
git init
git remote add origin https://github.com/dzentec/Product-Manager-Skills-OCODE.git
git fetch origin
```

> **Важно:** Наша OpenCode-адаптация — это отдельная папка `opencode/` внутри форка.
> Не перезаписывайте корневые файлы оригинала (README.md, AGENTS.md и т.д.)

### Шаг 2: Сохранить нашу работу в папку `opencode/` форка

```powershell
# Создать ветку для нашей адаптации
git checkout -b opencode-adaptation

# Копировать нашу работу в подпапку opencode/ в форке
# (не перематывать оригинальные файлы!)
```

### Альтернативный подход: отдельная ветка

Держать OpenCode-адаптацию в ветке `opencode`:

```powershell
git checkout -b opencode
# Добавить наши файлы
git add .opencode/ skills/ catalog/ docs/ bootstrap.ps1 bootstrap.sh AGENTS.md START_HERE.md
git commit -m "Add OpenCode adaptation — 7 commands + 9 core skills"
git push origin opencode
```

Bootstrap-скрипты тогда ссылаются на эту ветку:
```
RAW_BASE = "https://raw.githubusercontent.com/dzentec/Product-Manager-Skills-OCODE/opencode"
```

## Рекомендуемая схема

```
main             ← синхронизация с deanpeters/Product-Manager-Skills (апстрим)
opencode         ← наша OpenCode-адаптация (AGENTS.md, .opencode/, bootstrap.*)
```

Это позволяет:
1. Получать апдейты оригинальных 47 навыков через `git fetch upstream`
2. Держать нашу адаптацию независимо и чисто
3. Bootstrap-скрипты всегда указывают на ветку `opencode`

## Обновление bootstrap-скриптов после пуша

После того как наши файлы запушены в ветку `opencode`:

1. Поменять в `bootstrap.ps1`:
   ```powershell
   $RAW_BASE = "https://raw.githubusercontent.com/dzentec/Product-Manager-Skills-OCODE/opencode"
   ```

2. Поменять в `bootstrap.sh`:
   ```bash
   RAW_BASE="https://raw.githubusercontent.com/dzentec/Product-Manager-Skills-OCODE/opencode"
   ```

## Команды для синхронизации с апстримом

```powershell
# Добавить оригинальный репозиторий как upstream (один раз)
git remote add upstream https://github.com/deanpeters/Product-Manager-Skills.git

# Получить обновления навыков из оригинала
git fetch upstream
git checkout main
git merge upstream/main

# Наша ветка opencode остаётся без изменений
```
