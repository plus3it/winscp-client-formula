# winscp-client-formula

A Saltstack formula designed to install and configure the [WinSCP](https://winscp.net/) file-transfer utility (and to uninstall the utility, later). WinSCP is a free, open-source file transfer and remote file management utility for Windows. It provides both an interactive graphical interface and a scriptable command-line environment for transferring files securely between a local machine and remote servers over protocols including SFTP, SCP, FTP, FTPS, WebDAV, and Amazon S3.

It is primarily expected that this formula will be run via [P3](https://www.plus3it.com/)'s "[watchmaker](https://watchmaker.readthedocs.io/en/stable/)" framework.

This formula is able to install the WinSCP file-transfer utility on Windows[^1] desktop and server operating environments:

[^1]: This functionality has been manually verified on Windows Server 2022, and 2019 and 2025 via the project's continuous-integration features.


## Configuration

Configuration values are managed via SaltStack Pillar. See [pillar.example](pillar.example) for a comprehensive template of available options.

Key configuration capabilities include:
- **Custom Version & Self-Hosting**: Point `download_uri` to an internal HTTPS repository, an `s3://` object store URI, or a `salt://` fileserver path. When self-hosting, supply a `download_sig` (e.g., `sha256=<hash>`) to enforce integrity validation. See [README_backrevs.md](README_backrevs.md) for details on installing specific or older releases.
- **Shortcuts**: Control public desktop and Start Menu launcher shortcuts via `desktop_shortcut` and `start_menu_shortcut`.
- **INI Customization**: Deploy a custom `WinSCP.ini` or inject arbitrary key-value configuration directives under `ini_settings`.


## Available states

- [winscp-client](#winscp-client)
- [winscp-client.clean](#winscp-client.clean)
- [winscp-client.package](#winscp-client.package)
- [winscp-client.package.clean](#winscp-client.package.clean)
- [winscp-client.config](#winscp-client.config)
- [winscp-client.config.clean](#winscp-client.config.clean)

### winscp-client

Executes the `package` and `config` states to install and configure the WinSCP file-transfer utility. This includes the utility's binaries, user-configuration template files, and launcher shortcuts.

### winscp-client.clean

Executes the `package` and `config` states' `clean` actions to fully uninstall the WinSCP file-transfer utility. This includes uninstalling the binaries, configuration files, and shortcuts.

### winscp-client.package

Executes the `package` state to install the WinSCP file-transfer utility binaries.

### winscp-client.package.clean

Executes the `package` state's `clean` function to uninstall the WinSCP file-transfer utility binaries.

### winscp-client.config

Executes the `config` state to configure the WinSCP file-transfer utility. This manages the `WinSCP.ini` configuration file and application shortcuts.

### winscp-client.config.clean

Executes the `config` state's `clean` function to remove the WinSCP file-transfer utility's configuration file and application shortcuts.
