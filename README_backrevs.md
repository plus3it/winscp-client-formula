# How to Find and Install Back-Rev Versions

By default, this formula installs the default version configured in `parameters/os_family/Windows.yaml` (or the latest release on the official SourceForge repository). If an environment requires a specific or "back-rev" version of WinSCP, this guide describes how to identify, configure, and install older releases.

---

## 1. Identifying Available WinSCP Releases

Official WinSCP release installers are archived and browsable by version in the SourceForge files directory:

* **Browse releases:** [https://sourceforge.net/projects/winscp/files/WinSCP/](https://sourceforge.net/projects/winscp/files/WinSCP/)

Each version folder contains the setup installer named `WinSCP-<VERSION>-Setup.exe`.


## 2. Installing Back-Rev Versions from SourceForge

Because the formula dynamically constructs the direct SourceForge mirror URL when given a version string, you can install any historical version simply by specifying the version number in Pillar:

```yaml
winscp-client:
  pkg:
    version: '6.3.5'
```

Or on demand via `salt-call` on the command line:

```powershell
salt-call --local state.apply winscp-client pillar='{"winscp-client": {"pkg": {"version": "6.3.5"}}}'
```


## 3. Self-Hosting Back-Rev Versions

In enterprise or restricted-egress environments, you may prefer to host a vetted installer binary internally on some kind of network-reachable file repository. These can take the form of an HTTP server, an S3 bucket, or a Salt fileserver (NFS/CIFS shares can also be used but setup of such are well outside the scope of this project.

### Fetching and Verifying the Binary

Download the target installer directly from SourceForge and verify its SHA-256 checksum:

```bash
curl -fLO https://downloads.sourceforge.net/project/winscp/WinSCP/<VERSION>/WinSCP-<VERSION>-Setup.exe
```

#### Generating Inline Hashes for Pillar

* **Linux (bash)**:
  ```bash
  echo "sha256=$(sha256sum WinSCP-<VERSION>-Setup.exe | awk '{print $1}')"
  ```
* **Windows (PowerShell)**:
  ```powershell
  "sha256=$((Get-FileHash .\WinSCP-<VERSION>-Setup.exe -Algorithm SHA256).Hash.ToLower())"
  ```

#### Generating Standalone Signature Files

SaltStack's `file.managed` supports remote signature files (formatted as `<hash>  <filename>`):
* **Linux (bash)**:
  ```bash
  sha256sum WinSCP-<VERSION>-Setup.exe > WinSCP-<VERSION>-Setup.exe.sha256
  ```
* **Windows (PowerShell)**:
  ```powershell
  $f = Get-Item .\WinSCP-<VERSION>-Setup.exe
  "$((Get-FileHash $f.FullName -Algorithm SHA256).Hash.ToLower())  $($f.Name)" | Out-File -Encoding ascii "$($f.Name).sha256"
  ```

*(Official SHA-256 checksums are also published on the [WinSCP download site](https://winscp.net/eng/downloads.php) and SourceForge file details).*

### Configuring the Formula for Self-Hosted Binaries

You can provide either an explicit file URI or an internal repository base directory:

#### Direct Binary URL with Hash Verification (Recommended)

```yaml
winscp-client:
  pkg:
    download_uri: 'https://artifactory.internal.corp/winscp/WinSCP-6.3.5-Setup.exe'
    download_sig: 'sha256=49e17ce8b1df637a71dfac483e9fef72f6747e4235cce3871a1bb3f3a1371127'
    version: '6.3.5'
```

#### S3 Object Store URI (with IAM Instance Role)

```yaml
winscp-client:
  pkg:
    download_uri: 's3://my-enterprise-artifacts/winscp/WinSCP-6.3.5-Setup.exe'
    download_sig: 'sha256=49e17ce8b1df637a71dfac483e9fef72f6747e4235cce3871a1bb3f3a1371127'
    version: '6.3.5'
```

#### Base Directory URL

```yaml
winscp-client:
  pkg:
    download_uri: 'https://artifactory.internal.corp/winscp/'
    version: '6.3.5'
```
When a base directory URL (ending in `/`) is provided, the formula automatically appends `WinSCP-<VERSION>-Setup.exe`.
