<div align="center">

<img src="assets/badges/pull-shark-animated.gif" alt="Pull Shark" width="160">

# 🏆 GAU — GitHub Achievements Unlocker 🏆

**Crie um repositório, cole um prompt e deixe seu agente de IA desbloquear conquistas do GitHub —<br>ao longo de uma semana, às claras, na sua própria conta.**

[![CI](https://github.com/ikerbrandao/Github-Achivments-Unlocker--GAU-/actions/workflows/ci.yml/badge.svg)](https://github.com/ikerbrandao/Github-Achivments-Unlocker--GAU-/actions/workflows/ci.yml)
[![Licença: MIT](https://img.shields.io/badge/licen%C3%A7a-MIT-blue.svg)](LICENSE)
![Versão](https://img.shields.io/badge/vers%C3%A3o-0.3.0-informational)
![Automatizadas](https://img.shields.io/badge/automatizadas-4%20conquistas-brightgreen)
![Funciona com](https://img.shields.io/badge/funciona%20com-Claude%20Code%20·%20Codex%20·%20Cursor%20·%20Gemini%20CLI-8A2BE2)
[![PRs bem-vindos](https://img.shields.io/badge/PRs-bem--vindos-ff69b4.svg)](CONTRIBUTING.md)

[English](README.md) · **Português (Brasil)**

<img src="assets/badges/quickdraw.png" width="56"> <img src="assets/badges/yolo.png" width="56"> <img src="assets/badges/pull-shark-bronze.png" width="56"> <img src="assets/badges/pair-extraordinaire-bronze.png" width="56"> <img src="assets/badges/galaxy-brain.png" width="56"> <img src="assets/badges/starstruck.png" width="56"> <img src="assets/badges/public-sponsor.png" width="56">

</div>

<br>

## ⚙️ Como funciona

<div align="center">

| 1️⃣ Você cria um repositório | 2️⃣ Você cola um prompt | 3️⃣ O agente faz o resto |
| :-: | :-: | :-: |
| Um repo novo e vazio na sua conta,<br>ex.: `voce/minhas-conquistas` | Copie um dos prompts abaixo no<br>Claude Code, Codex, Cursor, Gemini CLI… | Ele usa **este** repo como kit de ferramentas<br>e trabalha **no seu**, um pouco por dia |

</div>

```mermaid
flowchart LR
    U[👤 você] -->|cria| T[(📦 voce/minhas-conquistas)]
    U -->|cola o prompt| A[🤖 agente de IA]
    A -->|clona o kit| G[🏆 GAU<br/>SKILL.md + scripts]
    G -->|gh api, uma parte por dia| T
    T --> P[🎖️ conquistas no seu perfil]
```

O GAU nunca mexe no próprio repositório nem no de outras pessoas: cada issue e
pull request vai para o repositório que **você** criou, e cada um diz claramente
que foi feito pelo GAU.

<br>

## 🎖️ Lista de conquistas

> Mostrar conquistas é opcional: **Settings → Public profile → ✅ Show Achievements on my profile**.

### ✅ Liberadas pelo GAU

| Badge | Conquista | Como conseguir | Níveis | GAU |
| :-: | :-: | :-: | :-: | :-: |
| <img src="assets/badges/quickdraw.png" alt="Quickdraw" width="72"> | **Quickdraw** | Fechar uma issue ou PR até 5 minutos depois de abrir | <table><tr><th>Nível único</th></tr><tr><td align="center"><img src="assets/badges/quickdraw.png" width="48"></td></tr><tr><td align="center">1</td></tr></table> | 🟢 Automática |
| <img src="assets/badges/yolo.png" alt="YOLO" width="72"> | **YOLO** | Fazer merge de um PR sem code review | <table><tr><th>Nível único</th></tr><tr><td align="center"><img src="assets/badges/yolo.png" width="48"></td></tr><tr><td align="center">1</td></tr></table> | 🟢 Automática |
| <img src="assets/badges/pull-shark.png" alt="Pull Shark" width="72"> | **Pull Shark** | Ter pull requests mesclados | <table><tr><th>Padrão</th><th>🥉 Bronze</th><th>🥈 Prata</th><th>🥇 Ouro</th></tr><tr><td align="center"><img src="assets/badges/pull-shark.png" width="48"></td><td align="center"><img src="assets/badges/pull-shark-bronze.png" width="48"></td><td align="center"><img src="assets/badges/pull-shark-silver.png" width="48"></td><td align="center"><img src="assets/badges/pull-shark-gold.png" width="48"></td></tr><tr><td align="center">2</td><td align="center">16</td><td align="center">128</td><td align="center">1024</td></tr></table> | 🟢 até 🥉 Bronze<br>🛠️ 🥈🥇 com a <a href=".claude/skills/achievement-driven-workflow/SKILL.md">skill de workflow</a><br>+ <a href=".claude/skills/achievement-driven-workflow/tutorials/contribute-to-bigger-projects.md">guia de open source</a> |
| <img src="assets/badges/pair-extraordinaire.png" alt="Pair Extraordinaire" width="72"> | **Pair Extraordinaire** | Ser coautor de um PR mesclado (com um amigo que concordou) | <table><tr><th>Padrão</th><th>🥉 Bronze</th><th>🥈 Prata</th><th>🥇 Ouro</th></tr><tr><td align="center"><img src="assets/badges/pair-extraordinaire.png" width="48"></td><td align="center"><img src="assets/badges/pair-extraordinaire-bronze.png" width="48"></td><td align="center"><img src="assets/badges/pair-extraordinaire-silver.png" width="48"></td><td align="center"><img src="assets/badges/pair-extraordinaire-gold.png" width="48"></td></tr><tr><td align="center">1</td><td align="center">10</td><td align="center">24</td><td align="center">48</td></tr></table> | 🟢 até 🥉 Bronze<br>👥 🥈🥇 <a href=".claude/skills/achievement-driven-workflow/tutorials/pair-with-a-friend.md">com um amigo</a> |

### 🧭 Guiadas — o agente ajuda, você age

| Badge | Conquista | Como conseguir | Níveis | GAU |
| :-: | :-: | :-: | :-: | :-: |
| <img src="assets/badges/galaxy-brain.png" alt="Galaxy Brain" width="72"> | **Galaxy Brain** | Respostas aceitas no GitHub Discussions | <table><tr><th>Padrão</th><th>🥉 Bronze</th><th>🥈 Prata</th><th>🥇 Ouro</th></tr><tr><td align="center"><img src="assets/badges/galaxy-brain.png" width="48"></td><td align="center"><img src="assets/badges/galaxy-brain-bronze.png" width="48"></td><td align="center"><img src="assets/badges/galaxy-brain-silver.png" width="48"></td><td align="center"><img src="assets/badges/galaxy-brain-gold.png" width="48"></td></tr><tr><td align="center">2</td><td align="center">8</td><td align="center">16</td><td align="center">32</td></tr></table> | 🟡 <a href=".claude/skills/achievement-driven-workflow/tutorials/answer-questions.md">Tutorial</a> |
| <img src="assets/badges/starstruck.png" alt="Starstruck" width="72"> | **Starstruck** | Um repositório seu recebe estrelas | <table><tr><th>Padrão</th><th>🥉 Bronze</th><th>🥈 Prata</th><th>🥇 Ouro</th></tr><tr><td align="center"><img src="assets/badges/starstruck.png" width="48"></td><td align="center"><img src="assets/badges/starstruck-bronze.png" width="48"></td><td align="center"><img src="assets/badges/starstruck-silver.png" width="48"></td><td align="center"><img src="assets/badges/starstruck-gold.png" width="48"></td></tr><tr><td align="center">16</td><td align="center">128</td><td align="center">512</td><td align="center">4096</td></tr></table> | 🟡 <a href=".claude/skills/achievement-driven-workflow/tutorials/grow-stars.md">Tutorial</a> |
| <img src="assets/badges/public-sponsor.png" alt="Public Sponsor" width="72"> | **Public Sponsor** | Patrocinar alguém pelo GitHub Sponsors | <table><tr><th>Nível único</th></tr><tr><td align="center"><img src="assets/badges/public-sponsor.png" width="48"></td></tr><tr><td align="center">1</td></tr></table> | 🟡 <a href=".claude/skills/achievement-driven-workflow/tutorials/sponsor-someone.md">Tutorial</a> |

### 🔒 Impossíveis de obter hoje

| Badge | Conquista | Como conseguir | Níveis | Situação |
| :-: | :-: | :-: | :-: | :-: |
| <img src="assets/badges/heart-on-your-sleeve.png" alt="Heart On Your Sleeve" width="72"> | **Heart On Your Sleeve** | Reagir a algo com ❤️ | <table><tr><th>Padrão</th><th>🥉 Bronze</th><th>🥈 Prata</th><th>🥇 Ouro</th></tr><tr><td align="center"><img src="assets/badges/heart-on-your-sleeve.png" width="48"></td><td align="center"><img src="assets/badges/heart-on-your-sleeve-bronze.png" width="48"></td><td align="center"><img src="assets/badges/heart-on-your-sleeve-silver.png" width="48"></td><td align="center"><img src="assets/badges/heart-on-your-sleeve-gold.png" width="48"></td></tr><tr><td align="center">1</td><td align="center">16</td><td align="center">128</td><td align="center">?</td></tr></table> | 🧪 Experimental, desativada |
| <img src="assets/badges/open-sourcerer.png" alt="Open Sourcerer" width="72"> | **Open Sourcerer** | PRs mesclados em vários repositórios públicos | <table><tr><th>Padrão</th><th>🥉 Bronze</th><th>🥈 Prata</th><th>🥇 Ouro</th></tr><tr><td align="center"><img src="assets/badges/open-sourcerer.png" width="48"></td><td align="center"><img src="assets/badges/open-sourcerer-bronze.png" width="48"></td><td align="center"><img src="assets/badges/open-sourcerer-silver.png" width="48"></td><td align="center"><img src="assets/badges/open-sourcerer-gold.png" width="48"></td></tr><tr><td align="center">1</td><td align="center">8</td><td align="center">16</td><td align="center">64</td></tr></table> | 🧪 Experimental, desativada |
| <img src="assets/badges/arctic-code-vault-contributor.png" alt="Arctic Code Vault Contributor" width="72"> | **Arctic Code Vault Contributor** | Código no GitHub Archive Program de 2020 | <table><tr><th>Nível único</th></tr><tr><td align="center"><img src="assets/badges/arctic-code-vault-contributor.png" width="48"></td></tr><tr><td align="center">1</td></tr></table> | ⛔ Aposentada |
| <img src="assets/badges/mars-2020-contributor.png" alt="Mars 2020 Contributor" width="72"> | **Mars 2020 Contributor** | Código usado pelo helicóptero Ingenuity | <table><tr><th>Nível único</th></tr><tr><td align="center"><img src="assets/badges/mars-2020-contributor.png" width="48"></td></tr><tr><td align="center">1</td></tr></table> | ⛔ Aposentada |

Também ocultas ou internas: **Finishing Touch** (PRs que melhoram a interface do
próprio GitHub) e **Proxima Pioneer / Staffshipper / Staffuser** (só funcionários
do GitHub). Detalhes e os *highlights* do perfil (PRO, Developer Program Member, …)
em [retired-and-secret.md](achievements/retired-and-secret.md) · catálogo em
formato de dados em [`data/achievements.json`](data/achievements.json).

<br>

## 🚀 Começando

### 1. Pré-requisitos

- [GitHub CLI](https://cli.github.com) (`gh`), `git`, `bash`, `curl` — macOS, Linux ou WSL
- Login feito com o escopo `repo`:

```bash
gh auth login --scopes repo
```

### 2. Crie seu repositório alvo

Acesse **[github.com/new](https://github.com/new)** → dê um nome (ex.: `minhas-conquistas`)
→ **Public** → ✅ *Add a README file* → **Create repository**.

### 3. Cole um prompt no seu agente

Troque `SEU_LOGIN/minhas-conquistas` pelo seu repositório. Pode ser em qualquer
pasta: o agente clona o GAU em `~/.gau/repo` sozinho.

<details open>
<summary><b>📅 Campanha completa em 7 dias (recomendado)</b></summary>

```text
Use o GAU (https://github.com/ikerbrandao/Github-Achivments-Unlocker--GAU-) como kit:
clone em ~/.gau/repo e siga .claude/skills/github-achievements/SKILL.md.
Meu repositório alvo é SEU_LOGIN/minhas-conquistas.
Rode o preflight e monte uma campanha de 7 dias com todas as conquistas que o GAU
automatiza (Quickdraw, YOLO, Pull Shark até o Bronze). Me mostre o plano e espere meu "sim".
Depois rode a parte de hoje e agende os próximos dias no seu agendador, se você tiver um;
se não tiver, me dê a linha do crontab.
```
</details>

<details>
<summary><b>🔁 Continuação diária (se você roda a campanha na mão)</b></summary>

```text
Continue minha campanha do GAU em SEU_LOGIN/minhas-conquistas (kit em ~/.gau/repo):
rode "campaign next" e depois me mostre "campaign status".
```
</details>

<details>
<summary><b>⚡ Pacote inicial agora — Quickdraw + YOLO + Pull Shark</b></summary>

```text
Use o GAU (https://github.com/ikerbrandao/Github-Achivments-Unlocker--GAU-): clone em
~/.gau/repo e siga .claude/skills/github-achievements/SKILL.md.
No meu repositório SEU_LOGIN/minhas-conquistas, rode o pacote inicial agora:
Quickdraw, YOLO e o nível base do Pull Shark. Faça um dry-run antes e espere meu "sim".
```
</details>

<details>
<summary><b>🧑‍🤝‍🧑 Pair Extraordinaire com um amigo</b></summary>

```text
Use o GAU (kit em ~/.gau/repo, skill .claude/skills/github-achievements/SKILL.md).
Adicione o Pair Extraordinaire à minha campanha em SEU_LOGIN/minhas-conquistas, 10 PRs em 7 dias.
Meu coautor é @LOGIN_DO_AMIGO e ele concordou em ser creditado.
```
</details>

<details>
<summary><b>🛠️ Suba de nível programando seu próprio projeto</b></summary>

```text
Clone o GAU (https://github.com/ikerbrandao/Github-Achivments-Unlocker--GAU-) em ~/.gau/repo
e instale a skill achievement-driven-workflow neste projeto
(~/.gau/repo/scripts/gau.sh install-workflow --project .).
A partir de agora, entregue cada mudança real que fizermos aqui como uma issue (quando fizer
sentido) e um pull request. No fim da sessão, me mostre meu progresso com "gau.sh progress".
```
</details>

<details>
<summary><b>🧠 Galaxy Brain (guiada)</b></summary>

```text
Use a skill github-achievements do GAU para me ajudar a conseguir o Galaxy Brain. Eu sei
TypeScript e React. Encontre 5 perguntas sem resposta nas categorias Q&A do GitHub
Discussions que eu consiga responder e escreva rascunhos para eu revisar. Não publique nada.
```
</details>

<details>
<summary><b>📊 Ver meu progresso</b></summary>

```text
Use a skill github-achievements do GAU: mostre o status da minha campanha em
SEU_LOGIN/minhas-conquistas e quais conquistas meu perfil já mostra.
```
</details>

<br>

## 📅 Modo campanha

A campanha divide o trabalho ao longo de vários dias em vez de fazer tudo de uma
vez. O plano fica salvo **no seu repositório** (`.gau/campaign.conf`) e o progresso
é lido das issues e pull requests dele, então o `next` pode rodar de qualquer
máquina e quantas vezes quiser no dia — ele só faz o que ainda falta.

| Dia | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
| --- | :-: | :-: | :-: | :-: | :-: | :-: | :-: |
| ⚡ Quickdraw | 1 | | | | | | |
| 🤠 YOLO | 1 | | | | | | |
| 🦈 Pull Shark (16) | 3 | 3 | 2 | 2 | 2 | 2 | 2 |

```bash
~/.gau/repo/scripts/gau.sh campaign init   --repo SEU_LOGIN/minhas-conquistas --days 7
~/.gau/repo/scripts/gau.sh campaign next   --repo SEU_LOGIN/minhas-conquistas   # uma vez por dia
~/.gau/repo/scripts/gau.sh campaign status --repo SEU_LOGIN/minhas-conquistas
~/.gau/repo/scripts/gau.sh campaign cron   --repo SEU_LOGIN/minhas-conquistas   # mostra uma linha de crontab
```

A execução diária pode vir do seu **crontab**, do **agendador do seu agente** ou
de **você** colando o prompt diário. O GAU de propósito não usa GitHub Actions
para isso: os termos do Actions reservam os runners hospedados para trabalho
ligado ao próprio projeto de software do repositório.

<br>

## 🥇 Maximize todos os níveis

Os scripts do GAU te dão os primeiros níveis rápido. Os níveis mais altos vêm de
trabalho real — e o GAU também traz as ferramentas para isso: uma segunda skill
que transforma seu dia a dia de programação em pull requests, e tutoriais passo
a passo para tudo o que precisa de outra pessoa.

| Conquista | 🤖 Scripts do GAU | 🛠️ Skill de workflow (seus projetos) | 👥 Com outras pessoas | Tutorial |
| --- | :-: | :-: | :-: | :-: |
| ⚡ Quickdraw | ✅ | ✅ naturalmente | — | [playbook](achievements/quickdraw.md) |
| 🤠 YOLO | ✅ | ✅ naturalmente | revisor opcional | [programar com um amigo](.claude/skills/achievement-driven-workflow/tutorials/pair-with-a-friend.md#part-5--yolo-with-a-friend) |
| 🦈 Pull Shark | 🥉 16 | 🥈 128 · 🥇 1024 com o tempo | PRs em outros projetos | [contribuir com projetos maiores](.claude/skills/achievement-driven-workflow/tutorials/contribute-to-bigger-projects.md) |
| 🧑‍🤝‍🧑 Pair Extraordinaire | 🥉 10 | trailers de coautoria | 🥈 24 · 🥇 48 programando em dupla | [programar com um amigo](.claude/skills/achievement-driven-workflow/tutorials/pair-with-a-friend.md) |
| 🧠 Galaxy Brain | — | Discussions no seu projeto | respostas aceitas por quem perguntou | [responder perguntas](.claude/skills/achievement-driven-workflow/tutorials/answer-questions.md) |
| ⭐ Starstruck | — | um projeto que mereça estrelas | pessoas que usam | [ganhar estrelas](.claude/skills/achievement-driven-workflow/tutorials/grow-stars.md) |
| 💖 Public Sponsor | — | — | você patrocina alguém | [patrocinar alguém](.claude/skills/achievement-driven-workflow/tutorials/sponsor-someone.md) |

Os tutoriais estão em inglês; peça ao seu agente para te guiar em português.

Por que os scripts param no Bronze: Prata e Ouro com PRs vazios seriam atividade
inautêntica em massa pelas
[Políticas de Uso Aceitável](https://docs.github.com/en/site-policy/acceptable-use-policies/github-acceptable-use-policies)
do GitHub — o tipo de coisa que faz contas serem sinalizadas. PRs reais contam do mesmo jeito.

### 🛠️ A skill de workflow — suba de nível enquanto programa

Instale uma vez; a partir daí, o agente com quem você programa entrega cada
mudança real como fazem os bons projetos open source: uma issue quando ajuda,
uma branch, um pull request com descrição de verdade, um merge. Programou em
dupla? Entra o trailer de coautoria (com o consentimento da pessoa). Achou um
bug numa dependência? Ele sugere corrigir no projeto original.

```bash
~/.gau/repo/scripts/gau.sh install-workflow                         # todos os projetos (Claude Code)
~/.gau/repo/scripts/gau.sh install-workflow --project ~/code/meu-app  # um projeto + AGENTS.md para outros agentes
~/.gau/repo/scripts/gau.sh progress                                 # contagens e próximo nível
```

```text
Use a skill achievement-driven-workflow enquanto trabalhamos neste projeto:
toda mudança de hoje passa por uma issue (quando fizer sentido) e por um pull request.
```

<br>

## 🖥️ Sem agente de IA

Cada playbook é um script comum. Use `--dry-run` para ver cada chamada ao GitHub sem executá-la.

```bash
git clone https://github.com/ikerbrandao/Github-Achivments-Unlocker--GAU-.git ~/.gau/repo
```

```bash
cd ~/.gau/repo
```

```bash
scripts/gau.sh preflight           --repo SEU_LOGIN/minhas-conquistas
scripts/gau.sh starter             --repo SEU_LOGIN/minhas-conquistas
scripts/gau.sh quickdraw           --repo SEU_LOGIN/minhas-conquistas
scripts/gau.sh yolo                --repo SEU_LOGIN/minhas-conquistas [--reviewer AMIGO]
scripts/gau.sh pull-shark          --repo SEU_LOGIN/minhas-conquistas --count 16
scripts/gau.sh pair-extraordinaire --repo SEU_LOGIN/minhas-conquistas --coauthor AMIGO
scripts/gau.sh campaign <init|next|status|cron> --repo SEU_LOGIN/minhas-conquistas
scripts/gau.sh check [LOGIN]
scripts/gau.sh progress [LOGIN]
scripts/gau.sh install-workflow [--project CAMINHO]
```

| Flag | Significado |
|---|---|
| `--repo DONO/NOME` | seu repositório alvo (precisa ser seu; criado se não existir) |
| `--private` | cria o alvo como privado se ele não existir (público conta de forma mais confiável) |
| `--sleep N` | segundos entre chamadas de escrita (padrão 3) |
| `--dry-run` | mostra cada chamada da API em vez de executar |
| `-y, --yes` | pula a confirmação |

<br>

## 🛡️ Segurança

- ✅ Escreve **só** no repositório que você indicar, e só se ele for seu.
- ✅ Usa o login que você já tem no `gh`; o GAU nunca exibe nem guarda tokens.
- ✅ Limites (Pull Shark 16, Pair Extraordinaire 10), pausas entre escritas e confirmação antes de tudo.
- ✅ Tudo o que o GAU cria é identificado como do GAU — nada é disfarçado.
- ❌ Nada de contas extras (o GitHub permite uma conta pessoal gratuita por pessoa), troca de estrelas, respostas publicadas automaticamente ou pagamentos.

<br>

## 📁 Estrutura do projeto

```text
.
├── .claude/skills/
│   ├── github-achievements/SKILL.md              # skill 1: desbloquear conquistas (comece aqui)
│   └── achievement-driven-workflow/              # skill 2: trabalho real → PRs, enquanto você programa
│       ├── SKILL.md
│       └── tutorials/                            # dupla, contribuir, responder, estrelas, patrocínio
├── AGENTS.md                                     # ponteiro para outros agentes
├── achievements/                                 # um playbook por conquista
├── assets/badges/                                # artes das conquistas
├── data/achievements.json                        # catálogo em formato de dados
├── scripts/
│   ├── gau.sh                                    # ponto de entrada
│   ├── campaign.sh                               # plano de vários dias: init / next / status / cron
│   ├── preflight.sh  check.sh  progress.sh       # somente leitura
│   ├── install-workflow.sh                       # instala a skill 2 nos seus projetos
│   ├── quickdraw.sh  yolo.sh  pull-shark.sh  pair-extraordinaire.sh
│   └── lib.sh                                    # funções comuns (gh api REST)
├── tests/smoke.sh                                # testes offline em dry-run
└── tools/readme/                                 # gerador dos READMEs (edite os templates aqui)
```

<br>

## ❓ Perguntas frequentes

<details>
<summary><b>Rodei um playbook e a conquista não apareceu.</b></summary>

As conquistas são calculadas de forma assíncrona: normalmente minutos, às vezes
horas. Confira se elas estão visíveis nas configurações do perfil e se o alvo é
público. No YOLO, rode de novo com `--reviewer` e um amigo que seja colaborador
do repositório.
</details>

<details>
<summary><b>Posso apagar o repositório depois?</b></summary>

Espere as conquistas aparecerem. Em geral elas continuam no perfil, mas o GitHub
não documenta isso, então manter o repositório é a opção mais segura.
</details>

<details>
<summary><b>Meu cron diz que o gh não está logado.</b></summary>

O cron roda sem o perfil do seu shell. Coloque `gh auth status` na linha do cron
para conferir, ou exporte `GH_TOKEN` para ele.
</details>

<details>
<summary><b>Funciona no GitHub Enterprise?</b></summary>

Conquistas são um recurso do github.com. O GAU funciona só no github.com.
</details>

<br>

## 🗺️ Roadmap

- [x] Playbooks de Quickdraw, YOLO, Pull Shark e Pair Extraordinaire
- [x] Guias para Galaxy Brain, Starstruck e Public Sponsor
- [x] Fluxo com repositório alvo + campanhas de vários dias
- [x] Catálogo de conquistas aposentadas/secretas com as artes
- [x] Progresso (contagem atual → próximo nível) com `progress`
- [x] Skill de workflow + tutoriais para toda conquista que depende de outras pessoas
- [ ] Detectar automaticamente a volta das conquistas experimentais
- [ ] Mais traduções do README

<br>

## 🤝 Contribuindo

Achou uma conquista nova, um limite que mudou ou uma receita melhor?
[Abra uma issue](https://github.com/ikerbrandao/Github-Achivments-Unlocker--GAU-/issues/new)
ou leia o [CONTRIBUTING.md](CONTRIBUTING.md). Se o GAU te ajudou, uma ⭐ ajuda outras pessoas a encontrá-lo.

## 📚 Fontes e créditos

O GitHub não publica uma lista oficial de conquistas. O catálogo do GAU foi conferido com:

- [drknzz/GitHub-Achievements](https://github.com/drknzz/GitHub-Achievements) — artes das conquistas (MIT, veja [`assets/badges/LICENSE-drknzz`](assets/badges/LICENSE-drknzz)) e inspiração de layout
- [Schweinepriester/github-profile-achievements](https://github.com/Schweinepriester/github-profile-achievements) — a lista de referência da comunidade
- [GitHub Community — incidente das conquistas, 27/03/2026](https://github.com/orgs/community/discussions/190842)
- [GitHub Community — Como conseguir o YOLO](https://github.com/orgs/community/discussions/19146)
- [GitHub Community — Pair Extraordinaire](https://github.com/orgs/community/discussions/157912)
- [githubcity.blog](https://githubcity.blog/github-achievements/) · [gh-achievements.vercel.app](https://gh-achievements.vercel.app/achievements/)

Os desenhos das conquistas são do GitHub. O GAU é um projeto da comunidade, sob
licença [MIT](LICENSE), sem vínculo ou endosso do GitHub.

<div align="center">
<br>
<img src="assets/badges/pull-shark-gold.png" width="64"> <img src="assets/badges/pair-extraordinaire-gold.png" width="64"> <img src="assets/badges/galaxy-brain-gold.png" width="64"> <img src="assets/badges/starstruck-gold.png" width="64">
</div>
