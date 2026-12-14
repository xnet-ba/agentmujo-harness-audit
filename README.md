<div align="center">

# 🔍 AgentMujo Harness Audit

### Read-only dubinski audit agentskog harness-a + plan optimizacije (HF Harness Adapters metodologija)

[![MIT License](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)
![No secrets](https://img.shields.io/badge/secrets-none_in_repo-red.svg)
![Read-only](https://img.shields.io/badge/mode-read--only-blue.svg)

</div>

---

## 🧰 Šta je unutra

Jedan skill: `harness-audit` — forenzički inventar slojeva A–G (model, harness, skills, MCP, inference, memorija, sigurnost), performance analiza u 10 oblasti, feasibility studija za harness-specifični LoRA adapter, dizajn ponovljivog benchmarka i plan u 4 razine (quick wins → harness optimizacija → benchmark → adapter).

Metodologija prati Hugging Face istraživanje [Harness Adapters at Scale](https://huggingface.co/blog/harness-adapters-at-scale) (RL unutar vlastitog harness-a: +14–25 pp, −53–73% tool poziva), ali s tvrdim redoslijedom: **prvo jeftinije metode (kontekst, routing, prompt, SFT/DPO), RL tek nakon benchmarka koji dokazuje potrebu.**

## 📦 Instalacija

```bash
./install.sh          # kopira skill u ~/.config/opencode/skills/harness-audit
./install.sh --check  # samo provjera preduvjeta
./uninstall.sh        # uklanjanje (izvještaji se ne diraju)
```

## 🛡️ Pravila skilla

- **Read-only:** bez izmjena modela, promptova, konfiguracija i servisa; bez treninga; bez GPU troška.
- **Bez tajni:** ključevi i tokeni evidentiraju se samo kao prisutnost, nikad vrijednost.
- **Bez izmišljenih brojki:** svaka tvrdnja nosi oznaku `POTVRĐENO` / `PRETPOSTAVKA` / `PREPORUKA`.
- **Bez preporuke adaptera** bez benchmarka koji dokazuje potrebu.

## 📄 Licenca

MIT — vidi [LICENSE](LICENSE).
