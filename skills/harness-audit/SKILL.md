---
name: harness-audit
description: Read-only deep audit of an OpenCode agent harness — layers A–G inventory, 10-area performance analysis, benchmark design and a 4-level optimization roadmap (HF harness-adapters methodology). Use when the user asks for a harness audit, token/tool-call optimization, or whether training a harness-specific adapter pays off.
---

# Harness Audit

Dubinski read-only audit agentskog harness-a i plan optimizacije, po metodologiji
Hugging Face istraživanja *Harness Adapters at Scale* (RL unutar vlastitog harness-a).

## Stroga pravila (bez izuzetka)

1. **READ-ONLY.** Ne mijenjaj modele, system promptove, konfiguracije ni servise. Ne instaliraj pakete. Ne pokreći trening. Ne troši GPU/cloud.
2. **Bez tajni u izvještaju.** API ključeve, tokene i lozinke evidentiraj samo kao prisutnost (`F-n: ključ u plain-textu u <putanja>`), nikad vrijednost.
3. **Bez izmišljenih brojki.** Svaku tvrdnju označi: `POTVRĐENO` (provjereno komandom/datotekom), `PRETPOSTAVKA` (nije potvrđeno), `PREPORUKA` (prijedlog).
4. **Ne izjednačavaj** harness, model, skills, MCP i infrastrukturu — svaki sloj se audituje zasebno.
5. **Ne preporučuj adapter/trening** bez benchmarka koji dokazuje potrebu (jeftinije metode prvo).

## Faza 1 — Inventar slojeva A–G

Za svaki sloj zapiši što je, gdje živi (putanja) i status:

| Sloj | Šta tražiš |
|---|---|
| A. LLM model | koji model/provider, fiksan ili rotirajući, free-tier ili plaćeni |
| B. Agentski harness | OpenCode verzija (`opencode --version`), agenti, komande, loop-limiti, budžeti |
| C. Skills sistem | broj skillova, koji su prisilno učitani (`instructions`), veličina prisilnog konteksta (`wc -c`) |
| D. MCP infrastruktura | serveri, alati, permission politika (`ask` vs allow-lista) |
| E. Inference infrastruktura | CPU/RAM/GPU (`nvidia-smi`), lokalni vs cloud, fallback |
| F. Memorijski sistem | MEMORY datoteke, memory-MCP, dnevnici, poznati kvarovi |
| G. Sigurnosni sloj | zabrane, sudoers, tajne (prisutnost!), skeniranje skillova |

Posebno razgraniči što je OpenCode, a što vlastita implementacija.

## Faza 2 — Performance analiza (10 oblasti)

Za svaku oblast: trenutno stanje → problem → dokaz (putanja/komanda) → posljedica → prijedlog → prioritet (P0/P1/P2):

1. TOOL SELECTION (preklapanje alata? nepotrebni MCP pozivi?)
2. TOOL EFFICIENCY (prosjek poziva po zadatku — ako nema mjerenja, to je nalaz P0)
3. TASK PLANNING (razlaganje složenih zadataka, plan-vs-izvršenje)
4. CONTEXT MANAGEMENT (prisilni kontekst u KB, kompresija, lazy-load)
5. MEMORY (kratkoročna/dugoročna, kvarovi, veličina uzorka)
6. ERROR RECOVERY (retry politika, klasifikacija grešaka)
7. AUTONOMY (što prekida duge zadatke: potvrde, rate-limiti)
8. SECURITY (prompt-injection površine: skillovi, MCP, RAG-memorija kao nepouzdan ulaz)
9. TOKEN EFFICIENCY (tko troši: harness ili model? prvo izmjeriti)
10. RELIABILITY (pass@k — bez ponovljenih mjerenja nema tvrdnje)

## Faza 3 — Harness-adapter feasibility (HF checklist)

- **Base model:** mora biti fiksan open-weights (revizija pinovana); rotirajući free-tier nije trening-osnova.
- **Task pipeline:** validacija (`openenv validate`: oracle_max, floor_gap, canary_floor, determinizam) + **difficulty check** (zadržati samo zadatke koje baza rješava *ponekad*; uvijek/nikad = nula GRPO signala).
- **Reward:** ishod 1.0 + tool-efikasnost **≤0.1 s capom** (više uči preskakanje provjera) + sigurnosna kazna −1.
- **Sigurnost u petlji:** safeagents-obrazac (block-lista opasnih poziva, pratiti stopu blokada).
- **Evaluacija:** base vs adapter vs super-adapter (PEFT `cat`, težina ½); OOD provjera da adapter ne kvari ponašanje izvan harness-a.
- **Redoslijed isplativosti (obavezno):** rezanje konteksta → tool routing → prompt-optimizacija → SFT → DPO → tek onda GRPO/RL.

## Faza 4 — Benchmark dizajn

Kategorije: Linux admin · coding · MCP usage · skills · datoteke · istraživanje · planiranje · oporavak od greške · autonomija · sigurnost/prompt-injection.
Svaki test: zadatak, početno stanje, očekivani rezultat, **automatski verifier (skripta, ne LLM)**, kriteriji uspjeha, max koraka, evidencija tokena i tool poziva, sigurnosni kriteriji.
Metrike: Task Success Rate, pass@1 (≥3 ponavljanja), Completion Rate, prosječni Tool Calls / Tokeni / Vrijeme, Recovery Rate, Regression Rate, Security Violation Rate (mora 0). Ponavljivo: fiksan model + Docker + verifieri u repou.

## Faza 5 — Izlaz: plan u 4 razine

- **LEVEL 1 — Quick wins** (bez treninga): kontekst, mjerenje, tajne, routing-dozvole.
- **LEVEL 2 — Harness optimization:** tool-routing, retry, skill-manifest, MCP allow-lista, lokalni fallback.
- **LEVEL 3 — Benchmark:** proširiti Bench, CI gate, zamrznuti baseline.
- **LEVEL 4 — Harness Adapter** (tek nakon L3): dataset, reward, pilot LoRA+GRPO, eventualni super-adapter, Q8 serving.
- Svaki prijedlog: korist, složenost, resursi/HW, rizici, zavisnosti, prioritet; razdvojeno obvezno / korisno / eksperimentalno.

## Reference

- Članak: `https://huggingface.co/blog/harness-adapters-at-scale`
- Kolekcija artefakata: `https://huggingface.co/collections/harness-hub/qwen38-27b-harness-adapters`
- TRL: `https://github.com/huggingface/trl` · PEFT: `https://github.com/huggingface/peft`
- OpenEnv: `https://github.com/openenv-ai/OpenEnv` · SafeAgents: `https://github.com/huggingface/safeagents`
