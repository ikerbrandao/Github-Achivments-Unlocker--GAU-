<div align="center">

# 🏆 GAU — GitHub Achievements Unlocker

**Deixe seu agente de IA desbloquear conquistas do perfil do GitHub para você — com segurança, transparência e um playbook de cada vez.**

[![CI](https://github.com/ikerbrandao/Github-Achivments-Unlocker--GAU-/actions/workflows/ci.yml/badge.svg)](https://github.com/ikerbrandao/Github-Achivments-Unlocker--GAU-/actions/workflows/ci.yml)
[![Licença: MIT](https://img.shields.io/badge/licen%C3%A7a-MIT-blue.svg)](LICENSE)
![Versão](https://img.shields.io/badge/vers%C3%A3o-0.1.0-informational)
![Conquistas](https://img.shields.io/badge/automatizadas-4%20conquistas-brightgreen)
[![PRs bem-vindos](https://img.shields.io/badge/PRs-bem--vindos-ff69b4.svg)](CONTRIBUTING.md)

[English](README.md) · **Português (Brasil)**

</div>

---

O GAU é uma **skill para agentes de IA** acompanhada de **playbooks em Bash**
pequenos e testados. Você cola um prompt no seu agente (Claude Code, Codex,
Cursor, Gemini CLI…) e ele executa a sequência de ações no GitHub que termina
em uma conquista — num repositório sandbox **seu**, pela CLI oficial do GitHub.

```mermaid
flowchart LR
    A[💬 Seu prompt] --> B[🤖 Agente de IA]
    B -->|lê| C[📜 SKILL.md]
    C --> D[⚙️ scripts/gau.sh]
    D -->|gh api| E[(🧪 seu-login/gau-playground)]
    E --> F[🏆 Conquista no seu perfil]
```

## 🏅 Conquistas

> **Legenda:** 🟢 automatizada pelo GAU · 🟡 guiada (o agente ajuda, você age) · 🔒 impossível de obter hoje

### ✅ Liberadas pelo GAU

| | Conquista | Como se obtém | Níveis (base · 🥉 · 🥈 · 🥇) | GAU | Playbook |
|---|---|---|---|---|---|
| ⚡ | **Quickdraw** | Fechar uma issue ou PR até 5 minutos depois de abrir | único | 🟢 | [quickdraw.md](achievements/quickdraw.md) |
| 🤠 | **YOLO** | Fazer merge de um pull request sem code review | único | 🟢 | [yolo.md](achievements/yolo.md) |
| 🦈 | **Pull Shark** | Ter pull requests mesclados (merged) | 2 · 16 · 128 · 1024 | 🟢 até 🥉 | [pull-shark.md](achievements/pull-shark.md) |
| 🧑‍🤝‍🧑 | **Pair Extraordinaire** | Ser coautor de um pull request mesclado | 1 · 10 · 24 · 48 | 🟢 até 🥉 ¹ | [pair-extraordinaire.md](achievements/pair-extraordinaire.md) |

¹ precisa de um colaborador real que concorde em ser creditado.

### 🧭 Guiadas

| | Conquista | Como se obtém | Níveis | GAU | Playbook |
|---|---|---|---|---|---|
| 🧠 | **Galaxy Brain** | Respostas aceitas no GitHub Discussions | 2 · 8 · 16 · 32 | 🟡 | [galaxy-brain.md](achievements/galaxy-brain.md) |
| ⭐ | **Starstruck** | Um repositório seu recebe estrelas | 16 · 128 · 512 · 4096 | 🟡 | [starstruck.md](achievements/starstruck.md) |
| 💖 | **Public Sponsor** | Patrocinar alguém pelo GitHub Sponsors | único | 🟡 | [public-sponsor.md](achievements/public-sponsor.md) |

### 🔒 Aposentadas, experimentais e secretas

| | Conquista | Situação |
|---|---|---|
| ❤️ | **Heart On Your Sleeve** | 🧪 experimental, desativada (reativada por engano em março de 2026) |
| 🧙 | **Open Sourcerer** | 🧪 experimental, desativada (mesmo incidente) |
| ✨ | **Finishing Touch** | 🏢 só para quem melhora a interface do próprio GitHub |
| 🧊 | **Arctic Code Vault Contributor** | ⛔ aposentada (Archive Program de 2020) |
| 🚁 | **Mars 2020 Contributor** | ⛔ aposentada (missão Ingenuity) |
| 🛰️ | **Proxima Pioneer / Staffshipper / Staffuser** | 🏢 só funcionários do GitHub |

Detalhes e os *highlights* do perfil (PRO, Developer Program Member, …) em
[retired-and-secret.md](achievements/retired-and-secret.md). Catálogo em
formato de dados: [`data/achievements.json`](data/achievements.json).

## 🚀 Começando

### 1. Pré-requisitos

- [GitHub CLI](https://cli.github.com) (`gh`), `git`, `bash` e `curl` (macOS, Linux ou WSL)
- Um agente de IA que rode comandos no terminal — ou só o seu terminal
- Conquistas visíveis no perfil: **Settings → Public profile → ✅ Show Achievements on my profile**

### 2. Instalação

```bash
git clone https://github.com/ikerbrandao/Github-Achivments-Unlocker--GAU-.git gau
```

```bash
cd gau
```

```bash
gh auth login --scopes repo
```

```bash
scripts/gau.sh preflight
```

### 3. Abra o agente na pasta `gau` e cole um prompt

<details open>
<summary><b>🎁 Pacote inicial — Quickdraw + YOLO + Pull Shark</b></summary>

```text
Use a skill github-achievements deste repositório (.claude/skills/github-achievements/SKILL.md).
Rode o preflight e depois desbloqueie o pacote inicial na minha conta: Quickdraw,
YOLO e o nível base do Pull Shark, usando meu repositório sandbox "gau-playground".
Me mostre o plano e espere meu "sim" antes de criar qualquer coisa.
No final, verifique meu perfil e me dê uma tabela com o que foi desbloqueado.
```
</details>

<details>
<summary><b>🎯 Uma conquista só</b></summary>

```text
Use a skill github-achievements para desbloquear o Quickdraw na minha conta do GitHub.
Faça antes um --dry-run e me mostre o que vai acontecer.
```
</details>

<details>
<summary><b>🧑‍🤝‍🧑 Pair Extraordinaire com um amigo</b></summary>

```text
Use a skill github-achievements para desbloquear o Pair Extraordinaire.
Meu coautor é @LOGIN_DO_AMIGO e ele concordou em ser creditado.
```
</details>

<details>
<summary><b>🦈 Pull Shark Bronze (16 PRs mesclados)</b></summary>

```text
Use a skill github-achievements. Veja quantos pull requests mesclados eu já tenho
e rode o Pull Shark até o nível Bronze (16) no gau-playground, com 5 segundos
entre cada pull request.
```
</details>

<details>
<summary><b>🧠 Galaxy Brain (guiada)</b></summary>

```text
Use a skill github-achievements para me ajudar a conseguir o Galaxy Brain. Eu sei
TypeScript e React. Encontre 5 perguntas sem resposta nas categorias Q&A do
GitHub Discussions que eu consiga responder e escreva rascunhos para eu revisar.
Não publique nada.
```
</details>

<details>
<summary><b>📊 Ver meu progresso</b></summary>

```text
Use a skill github-achievements para verificar quais conquistas aparecem no meu
perfil e me diga quais ainda posso desbloquear com o GAU.
```
</details>

> **Seu agente não suporta skills?** Comece o prompt com
> *"Leia `.claude/skills/github-achievements/SKILL.md` e siga as instruções."* —
> o [`AGENTS.md`](AGENTS.md) já aponta agentes como Codex e Cursor para lá.

### Quer a skill disponível em qualquer pasta?

```bash
mkdir -p ~/.claude/skills && cp -r .claude/skills/github-achievements ~/.claude/skills/
```

Fora desta pasta, a skill clona o GAU sozinha em `~/.gau/repo`.

## 🖥️ Sem agente de IA

Cada playbook é um script comum. Use `--dry-run` para ver cada chamada ao GitHub sem executá-la.

```bash
scripts/gau.sh starter                                  # Quickdraw + YOLO + Pull Shark base
scripts/gau.sh quickdraw
scripts/gau.sh yolo [--reviewer LOGIN_DO_AMIGO]
scripts/gau.sh pull-shark --count 16
scripts/gau.sh pair-extraordinaire --coauthor LOGIN_DO_AMIGO
scripts/gau.sh check [LOGIN]                            # lista as conquistas de um perfil
```

| Flag | Significado |
|---|---|
| `--repo NOME` | repositório sandbox (padrão `gau-playground`, criado se não existir) |
| `--private` | cria o sandbox como privado (público conta de forma mais confiável) |
| `--sleep N` | segundos entre chamadas de escrita (padrão 3) |
| `--dry-run` | mostra cada chamada da API em vez de executar |
| `-y, --yes` | pula a confirmação |

## 🛡️ Segurança em primeiro lugar

O GAU foi feito para manter sua conta em dia:

- ✅ Age **somente** num repositório seu; nunca mexe em projetos de outras pessoas.
- ✅ Usa o login que você já tem no `gh`; o GAU nunca exibe nem guarda tokens.
- ✅ Limita a automação (Pull Shark 16, Pair Extraordinaire 10) e espera entre escritas.
- ✅ Pergunta antes de criar qualquer coisa; `--dry-run` em tudo.
- ❌ Nada de contas falsas ou secundárias (o GitHub permite uma conta pessoal gratuita por pessoa).
- ❌ Nada de troca ou compra de estrelas, respostas publicadas automaticamente ou pagamentos.

Os níveis mais altos devem vir de trabalho de verdade. O GAU te dá as primeiras
conquistas e mostra como conseguir o resto de forma legítima. Veja as
[Políticas de Uso Aceitável](https://docs.github.com/en/site-policy/acceptable-use-policies/github-acceptable-use-policies) do GitHub.

## 📁 Estrutura do projeto

```text
.
├── .claude/skills/github-achievements/SKILL.md   # a skill do agente (comece aqui)
├── AGENTS.md                                     # ponteiro para outros agentes
├── achievements/                                 # um playbook por conquista
├── data/achievements.json                        # catálogo em formato de dados
├── scripts/
│   ├── gau.sh                                    # ponto de entrada
│   ├── preflight.sh  check.sh                    # somente leitura
│   ├── quickdraw.sh  yolo.sh  pull-shark.sh  pair-extraordinaire.sh
│   └── lib.sh                                    # funções comuns (gh api REST)
└── tests/smoke.sh                                # testes offline em dry-run
```

## ❓ Perguntas frequentes

<details>
<summary><b>Rodei um playbook e a conquista não apareceu.</b></summary>

As conquistas são calculadas de forma assíncrona: normalmente minutos, às vezes
algumas horas. Confira se elas estão visíveis nas configurações do perfil e se
o sandbox é público. No YOLO, rode de novo com `--reviewer` e um amigo que seja
colaborador do repositório.
</details>

<details>
<summary><b>Isso é permitido?</b></summary>

Abrir e mesclar pull requests e fechar issues no seu próprio repositório é uso
normal do GitHub. Gerar atividade em massa, fazer spam em projetos alheios,
usar contas falsas ou trocar estrelas não é — por isso o GAU não faz nada disso.
</details>

<details>
<summary><b>Posso apagar o sandbox depois?</b></summary>

Pode, mas espere as conquistas aparecerem antes. Em geral as conquistas já
obtidas continuam no perfil, mas o GitHub não documenta isso, então manter o
repositório é a opção mais segura.
</details>

<details>
<summary><b>Funciona no GitHub Enterprise?</b></summary>

Conquistas são um recurso do github.com. O GAU funciona só no github.com.
</details>

## 🗺️ Roadmap

- [x] Playbooks de Quickdraw, YOLO, Pull Shark e Pair Extraordinaire
- [x] Guias para Galaxy Brain, Starstruck e Public Sponsor
- [x] Catálogo de conquistas aposentadas/secretas
- [ ] Painel de progresso (nível atual → próximo nível) no `check`
- [ ] Detectar automaticamente a volta das conquistas experimentais
- [ ] Mais traduções do README

## 🤝 Contribuindo

Achou uma conquista nova, um limite que mudou ou uma receita melhor?
[Abra uma issue](https://github.com/ikerbrandao/Github-Achivments-Unlocker--GAU-/issues/new)
ou leia o [CONTRIBUTING.md](CONTRIBUTING.md). Se o GAU te ajudou, uma ⭐ ajuda outras pessoas a encontrá-lo.

## 📚 Fontes

O GitHub não publica uma lista oficial de conquistas. O catálogo do GAU foi conferido com:

- [Schweinepriester/github-profile-achievements](https://github.com/Schweinepriester/github-profile-achievements) — a lista de referência da comunidade
- [GitHub Community — incidente das conquistas, 27/03/2026](https://github.com/orgs/community/discussions/190842)
- [GitHub Community — Como conseguir o YOLO](https://github.com/orgs/community/discussions/19146)
- [GitHub Community — Pair Extraordinaire](https://github.com/orgs/community/discussions/157912)
- [githubcity.blog — GitHub Achievements Guide](https://githubcity.blog/github-achievements/)
- [gh-achievements.vercel.app — All GitHub Achievements](https://gh-achievements.vercel.app/achievements/)

## 📄 Licença

[MIT](LICENSE). O GAU é um projeto da comunidade, sem vínculo ou endosso do GitHub.
