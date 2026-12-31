<h1 align="center">IntuneWin32AppPackage</h1>

<p align="center">
  <a href="https://github.com/CodyRWhite/IntuneWin32AppPackage/actions/workflows/checks.yml"><img alt="Checks" src="https://github.com/CodyRWhite/IntuneWin32AppPackage/actions/workflows/checks.yml/badge.svg"></a>
  <a href="LICENSE"><img alt="License" src="https://img.shields.io/github/license/CodyRWhite/IntuneWin32AppPackage"></a>
  <img alt="Version 0.0.1" src="https://img.shields.io/badge/version-0.0.1-lightgrey">
  <img alt="PowerShell 5.1" src="https://img.shields.io/badge/PowerShell-5.1-4468BB">
  <img alt="Platform: Windows" src="https://img.shields.io/badge/platform-Windows-4468BB">
</p>

Packaging Win32 apps for Intune from a script shouldn't need a separate tool that trips up your automation. IntuneWin32AppPackage is a PowerShell module that builds the `.intunewin` file itself, without [IntuneWinAppUtil](https://github.com/microsoft/Microsoft-Win32-Content-Prep-Tool).

## What's in It

| Part | What it is |
|---|---|
| `New-IntuneWin32AppPackage` | The one function so far: a folder goes in, a `.intunewin` file comes out. Source in [Public](Public). |
| [Private](Private) | Helpers for encryption, file and MSI details, and the manifest. |
| [IntuneWin32AppPackage.psd1](IntuneWin32AppPackage.psd1) | The module manifest you import. |

## How It Works

```mermaid
flowchart LR
    A[Source folder] --> B[Zip]
    B --> C[Encrypt]
    C --> D[Add Detection.xml]
    D --> E[.intunewin file]
```

## Status

Version 0.0.1, with one function. There are no automated tests: the checks on pull requests only make sure that the
PowerShell files parse and that the repository's links work.

## What You Need

- **Windows PowerShell 5.1.** The module manifest lists the Desktop edition only.
- **Windows**, because it reads file details through Windows COM objects (Windows Installer for `.msi` files).

It depends on no other modules.

## Installing the Module

It isn't in the PowerShell Gallery. Publishing it there is still something to look into, if it becomes popular enough. For now, clone the repository and import the manifest:

```PowerShell
git clone https://github.com/CodyRWhite/IntuneWin32AppPackage.git
Import-Module .\IntuneWin32AppPackage\IntuneWin32AppPackage.psd1
```

## Using It

```PowerShell
# Package MSI as .intunewin file
New-IntuneWin32AppPackage -SourceFolder "C:\TestFolder\TestApp" -SourceSetupFile "testapp.msi" -OutputFolder "C:\TestFolder"

# Verbose ouput
New-IntuneWin32AppPackage -SourceFolder "C:\TestFolder\TestApp" -SourceSetupFile "testapp.msi" -OutputFolder "C:\TestFolder" -Verbose

# IntuneWinAppUtil parameters supported
New-IntuneWin32AppPackage -c "C:\TestFolder\TestApp" -s "testapp.msi" -o "C:\TestFolder"
```

| Parameter | Short | Required | What it is |
|---|---|---|---|
| `-SourceFolder` | `-c` | Yes | Folder with the app. Everything in it goes into the package. |
| `-SourceSetupFile` | `-s` | Yes | File name of the main setup file inside that folder. |
| `-OutputFolder` | `-o` | Yes | Folder for the finished package. |
| `-CatalogFolder` | `-a` | No | Accepted for compatibility with the original tool, but not used yet. If you know how it should work, or have example files, please [open an issue](https://github.com/CodyRWhite/IntuneWin32AppPackage/issues). |

The package is named after the setup file (`testapp.msi` gives `testapp.intunewin`), and the function returns it as a file object. The module also exports the alias `New-IntuneWin32AppPackageAlt`.

For `.msi` files the package metadata includes the MSI details, such as product code, version and upgrade code.

## Watch Out For

- **An existing package is overwritten** if it has the same name.
- **A wrong path doesn't stop the run.** The function reports the error and carries on. In scripts, add `-ErrorAction Stop`.
- **Large apps may fail.** The encrypted package is held in memory, and `Compress-Archive` in Windows PowerShell [has a 2 GB file size limit](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.archive/compress-archive).

## Example

Here's a run with `-Verbose`:

![image](https://github.com/CodyRWhite/IntuneWin32AppPackage/assets/56890437/24d46037-d2d5-4cec-bd51-ce165b7233e1)

## Contributing and Security

- **Ideas and bugs** are welcome. [CONTRIBUTING.md](CONTRIBUTING.md) says how a change gets in.
- **Security problems** go in private: see [SECURITY.md](SECURITY.md).

## License

[MIT](LICENSE).
