---
name: mise-task-composer
description: Create and update mise file tasks in this repo, using the local mise task conventions and usage spec. Use for adding or editing scripts under mise-tasks/. Prefer file tasks over toml tasks, add #MISE metadata and #USAGE specs, and follow local templates.
---

# Mise Task Composer

## When To Use

Use this skill when creating or editing mise file tasks in this repository (scripts under `mise-tasks/`).

## Required References

Read these local docs before writing or updating tasks:

- `references/file_tasks.md`
- `references/task_arguments.md`
- `references/tasks.md`
- `references/templates.md`
- `references/mise.toml`

## Conventions

- Prefer file tasks in `mise-tasks/` over `mise.toml` tasks.
- Use `#MISE` headers for description/tools/env/depends/etc.
- Use `#USAGE` spec for arguments and flags; expose values via `usage_` env vars.
- Ensure task files are executable.
- Keep scripts small, deterministic, and tool-focused.
- Use a shebang that matches the script language and set `set -euo pipefail` for shell tasks when appropriate.

## Placement

- Default location: `mise-tasks/<task_name>`
- Group tasks via subdirectories to create `group:task` names.

## Minimal Template (bash)

```bash
#!/usr/bin/env bash
set -euo pipefail
#MISE description="Short task description"
#USAGE arg "[arg]" help="Optional arg"

# Task body
```

>[!CAUTION] Avoid `# MISE` (with a space) since mise ignores it.

## Usage Arguments Spec Quick Reference

| Spec                                               | Meaning                                                                                   |
| -------------------------------------------------- | ----------------------------------------------------------------------------------------- |
| `arg "<file>"`                                     | Required positional argument                                                              |
| `arg "[file]"`                                     | Optional positional argument                                                              |
| `default="config.toml"`                            | Value used when the argument or flag is not given                                         |
| `arg "[files]" var=#true`                          | Zero or more values; `arg "<files>" var=#true` needs at least one                         |
| `var_min=2`, `var_max=5`                           | Limits on the number of values for a variadic argument                                    |
| `arg "<level>" { choices "debug" "info" "warn" }`  | Accept only the listed values                                                             |
| `env="API_TOKEN"`                                  | Take the value from an environment variable; see [backing](#environment-variable-backing) |
| `flag "-f --force"`                                | Boolean flag; also `flag "-f"` or `flag "--force"` alone                                  |
| `flag "-o --output <file>"`                        | Flag that takes a value                                                                   |
| `required=#true`                                   | Fail unless the flag is passed                                                            |
| `flag "-v --verbose" count=#true`                  | Repeatable flag whose value is the count, such as `3` for `-vvv`                          |
| `flag "--color" negate="--no-color" default=#true` | Boolean flag that `--no-color` turns off                                                  |
| `help="…"`                                         | One-line help                                                                             |
| `long_help="…"`                                    | Longer help that replaces `help` in `--help` output                                       |
| `hide=#true`                                       | Hide the argument or flag from help                                                       |
| `double_dash="required"`                           | Accept the argument's values only after `--`                                              |
| `arg "<file>"`, `arg "<dir>"`                      | An argument named `file` or `path` completes file names; `dir` completes directories      |
| `complete "user" run="mycli users"`                | Complete the `user` argument or flag from a command's output, one value per line          |


---

## File Task Environment Variables

Tasks run with the project's [environment variables](https://mise.jdx.dev/environments/) and tools, plus these variables:

| Variable                    | Value                                                                                                                                                                                                                      |
| --------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `MISE_ORIGINAL_CWD`         | The directory where you ran mise.                                                                                                                                                                                          |
| `MISE_CONFIG_ROOT`          | The [config root](https://mise.jdx.dev/configuration.html#config-root) of the file that defines the task, such as `~/proj` for both `~/proj/mise.toml` and `~/proj/.config/mise.toml`.                                     |
| `MISE_PROJECT_ROOT`         | The root of the project that defines the task, whichever directory you run it from. In a monorepo, the subproject's directory. For a global or remote task, the project you run it in.                                     |
| `MISE_MONOREPO_ROOT`        | The directory whose config sets `monorepo_root = true`. Set only in a [monorepo](https://mise.jdx.dev/tasks/monorepo.html).                                                                                                |
| `MISE_TASK_NAME`            | The task's name as `mise tasks ls` shows it. A file task's name has no script extension unless another task already has the shorter name; see [file task names](https://mise.jdx.dev/tasks/file-tasks.html#task-grouping). |
| `MISE_TASK_FILE`            | The task's script: the file task itself, or the file named by a TOML task's `file`. For a TOML task with an inline `run`, the config file that defines it.                                                                 |
| `MISE_TASK_DIR`             | The directory that contains `MISE_TASK_FILE`.                                                                                                                                                                              |
| `MISE_TASK_COLOR`           | The ANSI sequence for the task's label color. Empty when colors are off, the task is quiet, or the output style shows no label (`interleave`, `silent`).                                                                   |
| `MISE_ENV`                  | The active [config environments](https://mise.jdx.dev/configuration/environments.html), comma-separated, when any are set.                                                                                                 |
| `TRACEPARENT`, `TRACESTATE` | The task's trace context, when [OpenTelemetry](https://mise.jdx.dev/tasks/opentelemetry.html#trace-propagation) export is on.                                                                                              |
| `usage_*`                   | The values of the task's [arguments and flags](https://mise.jdx.dev/tasks/task-arguments.html).                                                                                                                            |


---


