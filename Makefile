.PHONY: deps lint syntax check harden scan report
deps:    ; ansible-galaxy collection install -r requirements.yml
lint:    ; ansible-lint
syntax:  ; ansible-playbook site.yml --syntax-check
check:   ; ansible-playbook site.yml --check --diff --skip-tags scan   ## dry run
harden:  ; ansible-playbook site.yml                                   ## scan, harden, rescan
scan:    ; ansible-playbook site.yml --tags scan                       ## scans only
report:  ; python3 scripts/make_preview.py
