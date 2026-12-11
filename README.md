🔐 Ansible Server Hardening & Security Automation

"Ansible" (https://img.shields.io/badge/Ansible-Automation-EE0000?logo=ansible&logoColor=white)
"Linux" (https://img.shields.io/badge/Linux-Ubuntu%20%7C%20Debian-FCC624?logo=linux&logoColor=black)
"Security" (https://img.shields.io/badge/Focus-Server%20Security-blue)
"License" (https://img.shields.io/badge/License-MIT-green)
"GitHub Actions" (https://img.shields.io/badge/CI-GitHub%20Actions-2088FF?logo=githubactions&logoColor=white)

An Ansible-based infrastructure automation project designed to scan, harden, and verify the security configuration of Debian/Ubuntu servers.

The project automates essential Linux security configurations and uses Lynis to assess system security before and after hardening.

📌 Project Overview

Managing server security manually across multiple Linux servers can be repetitive and error-prone.

This project uses Ansible to automate common Linux server hardening tasks, improve configuration consistency, and generate security assessment reports.

Main objectives:

- Automate Linux server security configurations.
- Reduce repetitive manual administration.
- Apply consistent security baselines across servers.
- Monitor security improvements using Lynis.
- Generate automated before-and-after reports.

🏗️ Architecture

The automation follows this workflow:

       Target Linux Servers
                |
                v
        Ansible Controller
                |
                v
        Lynis Scan (Before)
                |
                v
       SSH Hardening
                |
                v
       UFW Firewall Setup
                |
                v
       Fail2ban Protection
                |
                v
       Auditd Configuration
                |
                v
       CIS-Aligned Baseline
                |
                v
        Lynis Scan (After)
                |
                v
       JSON Security Report

🛠️ Technologies Used

Technology| Purpose
Ansible| Infrastructure automation
Linux| Target operating system
Ubuntu / Debian| Supported server platforms
YAML| Configuration and playbooks
UFW| Firewall management
Fail2ban| Brute-force protection
Auditd| Security event auditing
Lynis| Security assessment
GitHub Actions| Automated linting and syntax checks

🔒 Security Features

1. SSH Hardening

- Disables root SSH login.
- Configures key-based authentication.
- Applies secure SSH configuration.
- Validates SSH configuration before applying it.
- Checks for an authorized key to reduce lockout risk.

2. Firewall Configuration

- Configures UFW.
- Sets default-deny incoming traffic.
- Allows required application ports.
- Enables SSH rate limiting.

3. Fail2ban

- Enables SSH brute-force protection.
- Configures ban time and retry limits.
- Automatically manages suspicious login attempts.

4. Auditd Monitoring

- Configures Linux audit rules.
- Monitors critical system configuration files.
- Tracks security-related system events.
- Maintains audit logs.

5. CIS-Aligned Security Baseline

- Applies kernel and network hardening settings.
- Configures password policies.
- Restricts insecure legacy components.
- Sets critical file permissions.
- Enables automatic security updates.

6. Lynis Security Assessment

- Performs an initial security assessment.
- Runs hardening automation.
- Performs a second assessment.
- Collects hardening index, warnings, and suggestions.
- Generates a JSON summary.

📂 Project Structure

ansible-server-hardening/
│
├── .github/
│   └── workflows/
│       └── lint.yml
│
├── inventory/
│   └── hosts.ini
│
├── group_vars/
│   └── all.yml
│
├── roles/
│   ├── ssh_hardening/
│   ├── firewall/
│   ├── fail2ban/
│   ├── auditd/
│   ├── cis_baseline/
│   └── lynis/
│
├── scripts/
│   └── make_preview.py
│
├── reports/
│
├── docs/
│
├── site.yml
├── ansible.cfg
├── requirements.yml
├── Makefile
├── README.md
└── LICENSE

⚙️ Installation & Setup

Prerequisites

- Ansible installed on the control machine.
- Debian/Ubuntu target servers.
- SSH connectivity to target servers.
- Sudo privileges.
- An SSH public key configured on target servers.

Step 1: Clone the repository

git clone https://github.com/YOUR_GITHUB_USERNAME/ansible-server-hardening.git

cd ansible-server-hardening

Step 2: Install Ansible collections

make deps

Or manually:

ansible-galaxy collection install -r requirements.yml

Step 3: Configure inventory

Edit:

inventory/hosts.ini

Add your target server IP addresses, SSH username, and private key location.

Step 4: Configure security variables

Edit:

group_vars/all.yml

Configure:

- SSH authorized keys.
- SSH allowed users.
- Firewall application ports.
- Fail2ban settings.
- Auditd options.

Step 5: Validate the playbook

make syntax

Step 6: Run a dry run

make check

Step 7: Execute hardening

make harden

Step 8: Generate report preview

After a successful run:

make report

The security assessment results are collected in:

reports/summary.json

The visualization script generates:

docs/lynis-before-after.png

📊 Security Assessment

The project collects the following metrics from Lynis:

Metric| Description
Hardening Index| Overall Lynis hardening score
Warnings| Security warnings detected
Suggestions| Recommended improvements

Actual before-and-after results should be added here after running the automation on a test server.

🔄 CI/CD Integration

GitHub Actions is configured to run:

- Ansible playbook syntax checks.
- Ansible Lint.

The workflow runs automatically on pushes and pull requests.

Workflow configuration:

.github/workflows/lint.yml

⚠️ Important Safety Notes

- Test the automation on a disposable virtual machine before using real servers.
- Verify SSH key access before disabling password authentication.
- Keep an alternative server access method available.
- Review firewall rules before enabling UFW.
- Docker and Kubernetes servers may require custom network settings.
- This project provides a security baseline, not a guarantee of complete server security.

🚀 Future Improvements

- Add AIDE file integrity monitoring.
- Integrate AppArmor security profiles.
- Add Molecule testing.
- Extend support to RHEL and Rocky Linux.
- Integrate centralized security log monitoring.
- Improve security reporting and visualization.

🎯 Learning Outcomes

Through this project, I explored:

- Linux server administration.
- Infrastructure automation using Ansible.
- SSH security and firewall management.
- Linux security auditing.
- Security baseline implementation.
- Automated configuration management.
- GitHub Actions and CI workflows.

👨‍💻 Author

Gorakh Dorle

GitHub: https://github.com/gorakhd2609

---



