# GitHub Internal Breach Investigation
### Threat Intelligence | MITRE ATT&CK | IOC Analysis | Malware Detection | Incident Response

An independent cybersecurity case study analysing the GitHub internal repository breach involving a malicious Visual Studio Code extension, attributed to the threat actor **TeamPCP**.

The project investigates the reported attack methodology, identifies Indicators of Compromise (IOCs), maps adversary behaviour to the MITRE ATT&CK framework, and explores detection and incident response strategies from an MDR/SOC analyst's perspective.

---

## 1. Incident Overview

On May 18, 2026, GitHub identified unauthorised access attributed to TeamPCP, following the compromise of an employee endpoint through a malicious VS Code extension named **Nx Console**.

The malicious extension contained a backdoor designed to steal credentials and sensitive information. The incident reportedly resulted in the exfiltration of approximately 3,800 internal repositories.

GitHub responded by isolating the compromised endpoint, removing the malicious extension and prioritising the rotation of critical credentials and secrets.

**Primary attack vector:** Malicious VS Code extension  
**Threat actor:** TeamPCP  
**Target:** GitHub internal repositories  
**Malware:** Python-based backdoor (`cat.py`)

## 2. Project Objectives

This investigation focuses on demonstrating practical cybersecurity analysis skills through:

- Understanding the initial access vector and attack methodology.
- Mapping adversary tactics and techniques using MITRE ATT&CK.
- Identifying and documenting Indicators of Compromise.
- Analysing malware behaviour and suspicious network activity.
- Reconstructing the attack timeline.
- Developing a heuristic YARA detection rule.
- Proposing threat detection and incident response recommendations.

## 3. Investigation and Analysis

### 3.1 MITRE ATT&CK Mapping

The reported adversary activity was mapped to the following MITRE ATT&CK techniques:

| Technique ID | Technique | Confidence |
|---|---|---|
| T1195.002 | Compromise Software Supply Chain | High |
| T1528 | Steal Application Access Token | High |
| T1213.003 | Data from Information Repositories: Code Repositories | High |
| T1105 | Ingress Tool Transfer | High |

These mappings represent the techniques selected for this case study based on the reported incident evidence.

### 3.2 Indicators of Compromise (IOCs)

The following indicators were documented from the published investigation:

| Indicator | Type |
|---|---|
| `main.js` | SHA-256 |
| `index.js` | SHA-256 |
| `cat.py` | SHA-256 |
| `api.github.com/search/commits` | Network indicator |
| `firedalazer` | Behavioral indicator |

The corresponding SHA-256 hashes and indicator descriptions are documented in the threat intelligence section of this repository.

### 3.3 Attack Timeline

The investigation reconstructs the following attack progression:

1. **Initial Access:** Malicious Nx Console VS Code extension introduced.
2. **Execution:** Extension backdoor executes on the developer endpoint.
3. **Credential Theft:** Developer credentials and access tokens harvested.
4. **Unauthorized Access:** Stolen credentials used to access internal repositories.
5. **Exfiltration:** Approximately 3,800 internal repositories reportedly cloned.
6. **Detection:** GitHub identifies the security incident.
7. **Containment:** Compromised endpoint isolated and malicious extension removed.
8. **Recovery:** Critical credentials and secrets rotated.

### 3.4 Malware Behaviour Analysis

The investigation examines the reported Python backdoor (`cat.py`) and its associated behaviour, including:

- Credential and access-token theft.
- Periodic GitHub API communication.
- Covert command retrieval through GitHub commit messages.
- Retrieval and execution of Python payloads.

The analysis focuses on understanding the malware's behaviour and identifying opportunities for endpoint and network-based detection.

### 3.5 YARA-Based Detection

A heuristic YARA rule was developed to identify suspicious characteristics associated with the reported Python backdoor.

The rule uses distinctive strings associated with GitHub API communication and covert command retrieval, alongside supporting Python and cryptographic indicators.

**Detection approach:** String-based static detection  
**Rule type:** Heuristic  
**Purpose:** Identify potentially suspicious Python backdoor characteristics.

*Note: This is an experimental detection rule and should not be considered a validated signature of the original malware without testing against verified samples.*

## 4. Security Recommendations

Based on the incident analysis, the following security measures are recommended:

- Restrict VS Code extensions to approved, verified and business-required extensions.
- Implement least-privilege access for GitHub tokens.
- Rotate compromised credentials and revoke exposed access tokens.
- Monitor unusual repository cloning and authentication activity.
- Investigate suspicious outbound API communication.
- Strengthen endpoint monitoring and threat detection capabilities.

## 5. Tools and Frameworks

| Tool / Framework | Purpose |
|---|---|
| MITRE ATT&CK | Adversary technique mapping |
| YARA | Heuristic malware detection |
| VirusTotal | Hash-based threat intelligence investigation |
| Python | Malware and IOC analysis |
| GitHub Security / Audit Logs | Repository and identity investigation |

## 6. Repository Structure

```text
github-internal-breach-investigation/
│
├── detection/
│   └── YARA detection rule
│
├── threat-intelligence/
│   ├── IOC documentation
│   └── MITRE ATT&CK mapping
│
├── GitHub breach investigation report.pdf
│
└── README.md
```

## 7. Skills Demonstrated

- Security Incident Analysis
- Threat Intelligence
- IOC Identification and Investigation
- MITRE ATT&CK Framework
- Malware Behaviour Analysis
- YARA Rule Development
- Threat Detection Concepts
- Incident Response and Containment

## 8. References

- [MITRE ATT&CK Framework](https://attack.mitre.org/)
- [YARA Documentation](https://yara.readthedocs.io/)
- [VirusTotal](https://www.virustotal.com/)

---

## Disclaimer

This repository represents an independent educational cybersecurity case study based on publicly available research published by various sources.

The analysis, MITRE ATT&CK mappings, detection logic and security recommendations are documented for learning and demonstration purposes. This project is not affiliated with GitHub, and does not represent an official investigation conducted by any organisation.
