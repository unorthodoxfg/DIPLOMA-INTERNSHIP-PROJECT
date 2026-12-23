# Diploma Internship Project

A collection of Windows administrative automation scripts and project documentation for a diploma internship project focused on Windows policy configuration and compliance auditing.

## Contents

| Section | Description |
| --- | --- |
| [Project Index](index.md) | Navigate all folders and files in this repository |
| [Automation Scripts](AUTOMATION%20SCRIPT/) | Windows batch scripts for applying policies and auditing compliance |
| [Technical Report](TECHNICAL%20REPORT/) | Technical report and related project material |
| [University Report](UNIVERSITY%20REPORT/) | University report and related project material |

## Automation Scripts

The scripts in `AUTOMATION SCRIPT` are designed for Windows and require administrator privileges.

- **[CC.ADMIN TEMPLATE](AUTOMATION%20SCRIPT/CC.ADMIN%20TEMPLATE/admintemp.bat)** - Interactive menu for applying Windows administrative template policies.
- **[CC.ADMIN TEMPLATE OFF](AUTOMATION%20SCRIPT/CC.ADMIN%20TEMPLATE%20OFF/admintempoff.bat)** - Interactive menu for disabling or removing the corresponding administrative template settings.
- **[checkverification.bat](AUTOMATION%20SCRIPT/checkverification.bat)** - Reads selected policy registry values and creates a dated compliance report with PASS, FAIL, and MISSING results.

Each template folder contains an `art.txt` file used to display ASCII art in the terminal.

## Requirements

- Windows operating system
- Administrator privileges
- Command Prompt
- Appropriate permission to change or inspect local Windows policy registry settings

## Usage

1. Clone or download this repository.
2. Open Command Prompt as **Administrator**.
3. Move to the desired script folder.
4. Run the relevant batch file:

```bat
"AUTOMATION SCRIPT\CC.ADMIN TEMPLATE\admintemp.bat"
```

```bat
"AUTOMATION SCRIPT\CC.ADMIN TEMPLATE OFF\admintempoff.bat"
```

```bat
"AUTOMATION SCRIPT\checkverification.bat"
```

For a policy audit, `checkverification.bat` generates a report in the `AUTOMATION SCRIPT` folder using a filename that includes the current date.

> [!WARNING]
> These scripts modify Windows registry and policy settings. Review and test them in a non-production or virtual environment before running them on a managed or personal computer. Changes may affect security, authentication, networking, updates, remote desktop, Defender, and system behavior.

## Project Structure

```text
DIPLOMA-INTERNSHIP-PROJECT/
|-- readme.md
|-- index.md
|-- AUTOMATION SCRIPT/
|   |-- checkverification.bat
|   |-- CC.ADMIN TEMPLATE/
|   |   |-- admintemp.bat
|   |   `-- art.txt
|   `-- CC.ADMIN TEMPLATE OFF/
|       |-- admintempoff.bat
|       `-- art.txt
|-- TECHNICAL REPORT/
`-- UNIVERSITY REPORT/
```

## Reports

The `TECHNICAL REPORT` and `UNIVERSITY REPORT` folders contain the report materials for the project. Placeholder files are currently present in each folder.

## Notes

- Run batch files from Windows rather than through a Unix-style shell.
- Keep `art.txt` beside the corresponding `.bat` menu script.
- Back up existing registry and policy settings before applying changes.