# Agent Instructions

Before starting any task in this repository:

1. Run `make agents/sync`. It writes the shared Plus3 IT instructions for this repository's tardigrade-ci version to `.agents/plus3it/AGENTS.md`.
2. Read `.agents/plus3it/AGENTS.md` and follow it together with this file. If the sync fails, tell the user, and don't guess the conventions.

These rules always apply, even without the shared instructions:

- Don't push, open pull requests, publish releases, or apply infrastructure changes unless the user asks. List those steps for a person in your final report.
- Don't edit files under `.agents/plus3it/`; they are generated and overwritten by the sync.

@.agents/plus3it/AGENTS.md

## Repository-specific

### Purpose

This formula installs, configures, and removes the WinSCP file-transfer client on Windows. The main states are:

- `winscp-client`: Downloads, installs and then configures the WinSCP software
- `winscp-client.package`: Downloads and installs the WinSCP software
- `winscp-client.config`: Configures the WinSCP software by
    - Writing a system-wide `WinSCP.ini`
    - Creating launcher-shortcuts in the Start menu and on the desktop
- matching `.clean` states:
    - `winscp-client.clean`
    - `winscp-client.package.clean` (also runs `winscp-client.config.clean`)
    - `winscp-client.config.clean`

These states render only `test.nop` states and do nothing when run on other OS families.

Settings come from `mapdata`. Settings-usage follows the `map.jinja` layering construct used by formulae that follow upstream standards. Default values are extracted from the `parameters` directory tree. Default values may be overridden using Pillar-data. Pillar-data is extracted using `winscp-client:lookup` or `winscp-client` lookups. Notable settings-keys are `pkg:version`, `pkg:download_uri`, `pkg:download_sig`, `config:install_root`, `config:ini_template`, `config:ini_settings`, `config:desktop_shortcut`, and `config:start_menu_shortcut`. The Windows defaults are in `winscp-client/parameters/os_family/Windows.yaml`. CI tests the `winscp-client` state on `windows-2019`, `windows-2022`, and `windows-2025`.

### Formula-specific files

- `README_backrevs.md`: Describes how to install an older WinSCP version as well as how to self-host the installer.
- `winscp-client/package/win_install.sls`, `winscp-client/package/win_clean.sls`, `winscp-client/config/win_file.sls`, `winscp-client/config/win_clean.sls`: the states executed on Windows-based platforms. The `install`, `clean`, and `file` states include them only when `grains.os_family` is `Windows`.
- `winscp-client/files/default/WinSCP.ini.tmpl`: the `WinSCP.ini` template that `config/win_file.sls` deploys through `files_switch`.
- `winscp-client/_mapdata/`: the `winscp-client._mapdata` state writes the loaded map data to a `salt_mapdata_dump.yaml` file. `init.sls` does not include it.
- `tests/pillar/test-winscp-client/`: the test pillar that `test.yml` uses.

### Deviations from the salt-formula profile

- The formula supports only Windows-based platforms: the `parameters/` directory-tree holds only the `defaults.yaml` and `os_family/Windows.yaml` files.
- `test.yml` has only the `windows` job; there are no Linux jobs.
