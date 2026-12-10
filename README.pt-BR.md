# GAU: GitHub Achievements Unlocker

O GAU é um kit de ferramentas para agentes de IA de programação. Você cola um
prompt no seu agente, e ele trabalha nas conquistas do
GitHub na sua conta: as rápidas em poucos dias, os níveis mais altos por meio
de pull requests reais nos projetos que você já tem.

<p>
<img src="assets/badges/quickdraw.png" alt="Quickdraw" width="72">
<img src="assets/badges/yolo.png" alt="YOLO" width="72">
<img src="assets/badges/pull-shark-gold.png" alt="Pull Shark, ouro" width="72">
<img src="assets/badges/pair-extraordinaire-gold.png" alt="Pair Extraordinaire, ouro" width="72">
<img src="assets/badges/galaxy-brain.png" alt="Galaxy Brain" width="72">
<img src="assets/badges/starstruck.png" alt="Starstruck" width="72">
<img src="assets/badges/public-sponsor.png" alt="Public Sponsor" width="72">
</p>

Funciona com Claude Code, Codex, Cursor, Gemini CLI e qualquer agente que rode
comandos no terminal. [Read in English](README.md).

## Como funciona

1. Você cola um prompt no seu agente.
2. O agente clona o GAU em `~/.gau/repo` e prepara um repositório na sua conta.
   Se você usa a GitHub CLI, ele cria o `my-achievements` para você; se não,
   você configura a CLI uma vez e ele segue a partir daí.
3. Ele trabalha nesse repositório um pouco por dia, durante uma semana, e
   depois te ajuda com os níveis mais altos nos seus próprios projetos.

O GAU só escreve em repositórios seus, e toda issue e pull request que ele
abre diz que foi feito pelo GAU.

## Conquistas

### Automáticas

|  | Conquista | Como conseguir | Níveis | Alcance |
| :-: | --- | --- | :-: | --- |
| <img src="assets/badges/quickdraw.png" alt="Quickdraw" width="64"> | Quickdraw | Fechar uma issue ou um PR em até 5 minutos depois de abrir | Nível único | Automática |
| <img src="assets/badges/yolo.png" alt="YOLO" width="64"> | YOLO | Fazer merge de um PR sem code review | Nível único | Automática |
| <img src="assets/badges/pull-shark.png" alt="Pull Shark" width="64"> | Pull Shark | Ter pull requests mesclados | <table><tr><th>Padrão</th><th>Bronze</th><th>Prata</th><th>Ouro</th></tr><tr><td align="center"><img src="assets/badges/pull-shark.png" width="44"></td><td align="center"><img src="assets/badges/pull-shark-bronze.png" width="44"></td><td align="center"><img src="assets/badges/pull-shark-silver.png" width="44"></td><td align="center"><img src="assets/badges/pull-shark-gold.png" width="44"></td></tr><tr><td align="center">2</td><td align="center">16</td><td align="center">128</td><td align="center">1024</td></tr></table> | Script até o Bronze. Prata e Ouro pela <a href="#varredura-de-manutenção">varredura de manutenção</a> e pela <a href=".claude/skills/achievement-driven-workflow/SKILL.md">skill de workflow</a>. |
| <img src="assets/badges/pair-extraordinaire.png" alt="Pair Extraordinaire" width="64"> | Pair Extraordinaire | Ser coautor de um PR mesclado | <table><tr><th>Padrão</th><th>Bronze</th><th>Prata</th><th>Ouro</th></tr><tr><td align="center"><img src="assets/badges/pair-extraordinaire.png" width="44"></td><td align="center"><img src="assets/badges/pair-extraordinaire-bronze.png" width="44"></td><td align="center"><img src="assets/badges/pair-extraordinaire-silver.png" width="44"></td><td align="center"><img src="assets/badges/pair-extraordinaire-gold.png" width="44"></td></tr><tr><td align="center">1</td><td align="center">10</td><td align="center">24</td><td align="center">48</td></tr></table> | Script até o Bronze com um amigo. Além disso: <a href=".claude/skills/achievement-driven-workflow/tutorials/pair-with-a-friend.md">em dupla</a> ou <a href=".claude/skills/achievement-driven-workflow/tutorials/pair-with-ai.md">com um agente de IA</a>. |

### Com tutorial

Estas dependem de outras pessoas ou de um pagamento, então o GAU te guia em vez
de agir por você.

|  | Conquista | Como conseguir | Níveis | Alcance |
| :-: | --- | --- | :-: | --- |
| <img src="assets/badges/galaxy-brain.png" alt="Galaxy Brain" width="64"> | Galaxy Brain | Respostas aceitas no GitHub Discussions | <table><tr><th>Padrão</th><th>Bronze</th><th>Prata</th><th>Ouro</th></tr><tr><td align="center"><img src="assets/badges/galaxy-brain.png" width="44"></td><td align="center"><img src="assets/badges/galaxy-brain-bronze.png" width="44"></td><td align="center"><img src="assets/badges/galaxy-brain-silver.png" width="44"></td><td align="center"><img src="assets/badges/galaxy-brain-gold.png" width="44"></td></tr><tr><td align="center">2</td><td align="center">8</td><td align="center">16</td><td align="center">32</td></tr></table> | <a href=".claude/skills/achievement-driven-workflow/tutorials/answer-questions.md">Tutorial</a> |
| <img src="assets/badges/starstruck.png" alt="Starstruck" width="64"> | Starstruck | Um repositório seu recebe estrelas | <table><tr><th>Padrão</th><th>Bronze</th><th>Prata</th><th>Ouro</th></tr><tr><td align="center"><img src="assets/badges/starstruck.png" width="44"></td><td align="center"><img src="assets/badges/starstruck-bronze.png" width="44"></td><td align="center"><img src="assets/badges/starstruck-silver.png" width="44"></td><td align="center"><img src="assets/badges/starstruck-gold.png" width="44"></td></tr><tr><td align="center">16</td><td align="center">128</td><td align="center">512</td><td align="center">4096</td></tr></table> | <a href=".claude/skills/achievement-driven-workflow/tutorials/grow-stars.md">Tutorial</a> |
| <img src="assets/badges/public-sponsor.png" alt="Public Sponsor" width="64"> | Public Sponsor | Patrocinar alguém pelo GitHub Sponsors | Nível único | <a href=".claude/skills/achievement-driven-workflow/tutorials/sponsor-someone.md">Tutorial</a> |

### Indisponíveis

|  | Conquista | Como conseguir | Níveis | Situação |
| :-: | --- | --- | :-: | --- |
| <img src="assets/badges/heart-on-your-sleeve.png" alt="Heart On Your Sleeve" width="64"> | Heart On Your Sleeve | Reagir a algo com um coração | <table><tr><th>Padrão</th><th>Bronze</th><th>Prata</th><th>Ouro</th></tr><tr><td align="center"><img src="assets/badges/heart-on-your-sleeve.png" width="44"></td><td align="center"><img src="assets/badges/heart-on-your-sleeve-bronze.png" width="44"></td><td align="center"><img src="assets/badges/heart-on-your-sleeve-silver.png" width="44"></td><td align="center"><img src="assets/badges/heart-on-your-sleeve-gold.png" width="44"></td></tr><tr><td align="center">1</td><td align="center">16</td><td align="center">128</td><td align="center">?</td></tr></table> | Desativada desde 2026 (experimental) |
| <img src="assets/badges/open-sourcerer.png" alt="Open Sourcerer" width="64"> | Open Sourcerer | PRs mesclados em vários repositórios públicos | <table><tr><th>Padrão</th><th>Bronze</th><th>Prata</th><th>Ouro</th></tr><tr><td align="center"><img src="assets/badges/open-sourcerer.png" width="44"></td><td align="center"><img src="assets/badges/open-sourcerer-bronze.png" width="44"></td><td align="center"><img src="assets/badges/open-sourcerer-silver.png" width="44"></td><td align="center"><img src="assets/badges/open-sourcerer-gold.png" width="44"></td></tr><tr><td align="center">1</td><td align="center">8</td><td align="center">16</td><td align="center">64</td></tr></table> | Desativada desde 2026 (experimental) |
| <img src="assets/badges/arctic-code-vault-contributor.png" alt="Arctic Code Vault Contributor" width="64"> | Arctic Code Vault Contributor | Código no GitHub Archive Program de 2020 | Nível único | Aposentada |
| <img src="assets/badges/mars-2020-contributor.png" alt="Mars 2020 Contributor" width="64"> | Mars 2020 Contributor | Código usado pelo helicóptero Ingenuity | Nível único | Aposentada |

Existem mais duas, fora de alcance: Finishing Touch, para pull requests que
melhoram a interface do próprio GitHub, e as três Proxima, para funcionários do
GitHub. Os destaques do perfil, como PRO e Developer Program Member, estão em
[retired-and-secret.md](achievements/retired-and-secret.md). O catálogo
completo, com limites e fontes, está em [data/achievements.json](data/achievements.json).

## Começando

Há dois caminhos. Para saber qual é o seu, rode:

```bash
gh auth status
```

Se ele disser que você está logado no github.com, siga o caminho rápido. Se o
comando não existir ou você não estiver logado, faça o caminho manual uma vez;
depois disso, o caminho rápido também passa a valer para você.

### Caminho rápido: você já usa a GitHub CLI

Copie este prompt no seu agente, em qualquer pasta. Não precisa editar nada: o
agente cria um repositório público chamado `my-achievements` na sua conta, ou
usa esse repositório se ele já existir. Para usar outro nome, troque no prompt.

```text
Use o GAU (https://github.com/ikerbrandao/Github-Achivments-Unlocker--GAU-) como kit:
clone em ~/.gau/repo e siga .claude/skills/github-achievements/SKILL.md.
Eu já uso a GitHub CLI. Crie um repositório público chamado my-achievements na minha conta,
ou use esse repositório se ele já existir. Depois monte uma campanha de 7 dias com todas as
conquistas que o GAU automatiza. Me mostre o plano e espere meu sim antes de criar qualquer
coisa. Rode a parte de hoje e agende os próximos dias no seu agendador, se tiver um; se não
tiver, me dê a linha do crontab.
```

O que o agente faz, em ordem:

1. Clona o GAU em `~/.gau/repo`.
2. Roda `gau.sh setup --check` para confirmar que a GitHub CLI está instalada e logada.
3. Mostra o plano: repositório, conquistas, pull requests por dia.
4. Depois do seu sim, cria o repositório se precisar e salva o plano da campanha nele.
5. Roda a parte de hoje e agenda o resto da semana.

### Caminho manual: primeira vez com a GitHub CLI

Faça isto uma vez.

1. Instale a GitHub CLI.

   | Sistema | Comando |
   | --- | --- |
   | macOS | `brew install gh` |
   | Windows | `winget install --id GitHub.cli`, e use o GAU pelo WSL ou Git Bash |
   | Debian, Ubuntu | `sudo apt install gh` |
   | Outros | [guia de instalação](https://github.com/cli/cli#installation) |

2. Faça login. Escolha GitHub.com, HTTPS e "Login with a web browser", depois
   digite no navegador o código que aparecer.

   ```bash
   gh auth login --scopes repo
   ```

3. Confira se funcionou. Deve aparecer que você está logado no github.com.

   ```bash
   gh auth status
   ```

4. Cole o prompt do caminho rápido acima.

Se preferir criar o repositório você mesmo, crie em
[github.com/new](https://github.com/new) (público, com README) e acrescente
"Meu repositório alvo é SEU_LOGIN/NOME." ao prompt.

Prefere que o agente te guie por esses passos? Cole este no lugar. Ele instala
o que faltar, se você permitir, e avisa quando é hora de fazer login; o login
em si fica no seu navegador.

```text
Quero usar o GAU (https://github.com/ikerbrandao/Github-Achivments-Unlocker--GAU-), mas a
GitHub CLI não está configurada nesta máquina. Clone o GAU em ~/.gau/repo, leia
.claude/skills/github-achievements/SKILL.md e me guie pelo caminho manual, um passo de cada
vez. Eu mesmo faço o login quando você pedir. Depois siga pelo caminho rápido, com uma
campanha de 7 dias num repositório chamado my-achievements.
```

### Mais prompts

Estes partem do princípio de que um dos caminhos já foi feito.

<details>
<summary>Continuar a campanha na mão, uma vez por dia</summary>

```text
Continue minha campanha do GAU em my-achievements (kit em ~/.gau/repo):
rode "campaign next" e depois me mostre "campaign status".
```
</details>

<details>
<summary>Quickdraw, YOLO e Pull Shark agora</summary>

```text
Use o GAU (https://github.com/ikerbrandao/Github-Achivments-Unlocker--GAU-): clone em
~/.gau/repo e siga .claude/skills/github-achievements/SKILL.md.
No meu repositório my-achievements, rode o pacote inicial agora: Quickdraw, YOLO e o nível
base do Pull Shark. Faça um dry-run antes e espere meu sim.
```
</details>

<details>
<summary>Pull requests de manutenção em todos os seus repositórios</summary>

```text
Use o GAU (kit em ~/.gau/repo). Rode "maintain scan --all" na minha conta e me mostre o
que encontrar. Depois que eu aprovar, abra um pull request por correção, no máximo 10 hoje.
```
</details>

<details>
<summary>Pair Extraordinaire com um amigo</summary>

```text
Use o GAU (kit em ~/.gau/repo, skill .claude/skills/github-achievements/SKILL.md).
Adicione o Pair Extraordinaire à minha campanha em my-achievements, 10 PRs em 7 dias.
Meu coautor é @LOGIN_DO_AMIGO e ele concordou em ser creditado.
```
</details>

<details>
<summary>Subir de nível enquanto constrói seu próprio projeto</summary>

```text
Clone o GAU (https://github.com/ikerbrandao/Github-Achivments-Unlocker--GAU-) em ~/.gau/repo
e instale a skill achievement-driven-workflow neste projeto
(~/.gau/repo/scripts/gau.sh install-workflow --project .).
A partir de agora, entregue cada mudança real que fizermos aqui como uma issue, quando fizer
sentido, e um pull request. No fim da sessão, me mostre "gau.sh progress".
```
</details>

<details>
<summary>Galaxy Brain</summary>

```text
Use a skill github-achievements do GAU para me ajudar a conseguir o Galaxy Brain. Eu sei
TypeScript e React. Encontre 5 perguntas sem resposta no GitHub Discussions que eu consiga
responder e escreva rascunhos para eu revisar. Não publique nada.
```
</details>

<details>
<summary>Ver meu progresso</summary>

```text
Use a skill github-achievements do GAU: mostre o status da minha campanha em
my-achievements, meu progresso até os próximos níveis e quais conquistas
meu perfil já mostra.
```
</details>

## Campanhas

Uma campanha distribui o trabalho por vários dias em vez de fazer tudo de uma
vez. O plano fica salvo no seu repositório em `.gau/campaign.conf`, e o
progresso é lido das issues e pull requests dele. Assim o passo diário pode
rodar de qualquer máquina, quantas vezes você quiser, e só faz o que ainda falta.

| Dia | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
| --- | :-: | :-: | :-: | :-: | :-: | :-: | :-: |
| Quickdraw | 1 | | | | | | |
| YOLO | 1 | | | | | | |
| Pull Shark, 16 PRs | 3 | 3 | 2 | 2 | 2 | 2 | 2 |

O passo diário pode vir do seu crontab, do agendador do seu agente ou de você
colando o prompt diário. O GitHub Actions não é usado: os termos dele reservam
os runners hospedados para trabalho no próprio software do repositório.

## Níveis mais altos

Os scripts da campanha param no Bronze. Prata e Ouro com pull requests vazios
seriam atividade inautêntica em massa pelas
[Políticas de Uso Aceitável](https://docs.github.com/en/site-policy/acceptable-use-policies/github-acceptable-use-policies)
do GitHub, que é como contas acabam sinalizadas. O GAU chega aos níveis mais
altos com pull requests que mudam algo de verdade, e automatiza o máximo
possível disso.

| Conquista | Campanha | Além da campanha |
| --- | --- | --- |
| Pull Shark | 16 | [varredura de manutenção](#varredura-de-manutenção), [skill de workflow](#skill-de-workflow), [contribuições em outros projetos](.claude/skills/achievement-driven-workflow/tutorials/contribute-to-bigger-projects.md) |
| Pair Extraordinaire | 10, com um amigo | [programar em dupla](.claude/skills/achievement-driven-workflow/tutorials/pair-with-a-friend.md), [coautoria com IA](.claude/skills/achievement-driven-workflow/tutorials/pair-with-ai.md) |
| Galaxy Brain | | [responder perguntas](.claude/skills/achievement-driven-workflow/tutorials/answer-questions.md) |
| Starstruck | | [fazer um projeto crescer](.claude/skills/achievement-driven-workflow/tutorials/grow-stars.md) |
| Public Sponsor | | [patrocinar quem você usa](.claude/skills/achievement-driven-workflow/tutorials/sponsor-someone.md) |

Os tutoriais estão em inglês; peça ao seu agente para te guiar em português.

### Varredura de manutenção

O `maintain` procura em todos os repositórios seus o trabalho que deveria ser
feito de qualquer forma, e propõe cada correção como um pull request separado:

- GitHub Actions presas a uma versão antiga, como `actions/checkout@v3`
- falta de configuração do Dependabot num repositório com dependências
- falta de README
- falta de licença, se você escolher uma com `--license`

```bash
~/.gau/repo/scripts/gau.sh maintain scan --all
~/.gau/repo/scripts/gau.sh maintain fix --all --max 10 --merge
```

O `--merge` faz o merge de cada pull request quando os checks passam. Sem ele,
os pull requests ficam abertos para você revisar. Rodar de novo nunca abre a
mesma correção duas vezes.

### Skill de workflow

Uma segunda skill, `achievement-driven-workflow`, muda como o seu agente
entrega código nos seus projetos: uma issue quando ajuda, uma branch, um pull
request com descrição de verdade, um merge. Funcionalidades grandes viram uma
pequena pilha de pull requests que passam nos testes sozinhos. Quando uma
dependência está quebrada, ela sugere corrigir no projeto original. Ela também
mantém o trailer de coautoria que o seu agente adiciona, que alguns usuários
relatam contar para o Pair Extraordinaire.

```bash
~/.gau/repo/scripts/gau.sh install-workflow                            # todos os projetos (Claude Code)
~/.gau/repo/scripts/gau.sh install-workflow --project ~/code/meu-app   # um projeto, qualquer agente
~/.gau/repo/scripts/gau.sh progress                                    # contagens e próximo nível
```

## O que o GAU não faz

- Escrever em repositórios que não são seus.
- Criar ou usar contas extras. O GitHub permite uma conta pessoal gratuita por pessoa.
- Adicionar coautor ou revisor que não concordou.
- Trocar ou comprar estrelas, ou publicar respostas e comentários por você.
- Gastar dinheiro.
- Disfarçar a própria atividade. Tudo o que ele cria é identificado.

## Estrutura do projeto

```text
.claude/skills/github-achievements/          skill 1: desbloquear conquistas
.claude/skills/achievement-driven-workflow/  skill 2: trabalho real como pull requests, com tutoriais
achievements/                                um playbook por conquista
assets/badges/                               artes das conquistas
data/achievements.json                       catálogo
scripts/gau.sh                               ponto de entrada de todos os comandos
scripts/setup.sh                             confere a GitHub CLI, cria o repositório alvo
scripts/campaign.sh                          planos de vários dias
scripts/maintain.sh                          varredura de manutenção
tests/smoke.sh                               testes offline (dry-run)
tools/readme/                                gera os dois READMEs
```

## Perguntas frequentes

<details>
<summary>Rodei um playbook e a conquista não apareceu no meu perfil.</summary>

As conquistas são calculadas em segundo plano, normalmente em minutos e às
vezes depois de um dia ou mais. Confira se **Show Achievements on my profile**
está ligado nas configurações do perfil e se o repositório é público. Se o
YOLO não apareceu, rode de novo com `--reviewer` e um amigo que seja
colaborador.
</details>

<details>
<summary>Posso apagar o repositório depois?</summary>

Espere as conquistas aparecerem. Em geral elas continuam no perfil, mas o
GitHub não documenta isso, então manter o repositório é a opção mais segura.
</details>

<details>
<summary>Meu cron diz que o gh não está logado.</summary>

O cron roda sem o perfil do seu shell. Coloque `gh auth status` na linha do
cron para conferir, ou exporte `GH_TOKEN` para ele.
</details>

<details>
<summary>Funciona no GitHub Enterprise?</summary>

Não. Conquistas só existem no github.com.
</details>

## Contribuindo

Achou uma conquista nova, um limite que mudou ou uma receita melhor?
[Abra uma issue](https://github.com/ikerbrandao/Github-Achivments-Unlocker--GAU-/issues/new)
ou leia o [CONTRIBUTING.md](CONTRIBUTING.md).

## Créditos

O GitHub não publica uma lista oficial de conquistas. O catálogo do GAU foi conferido com
[Schweinepriester/github-profile-achievements](https://github.com/Schweinepriester/github-profile-achievements),
discussões do GitHub Community sobre o
[incidente de março de 2026](https://github.com/orgs/community/discussions/190842),
o [YOLO](https://github.com/orgs/community/discussions/19146),
o [Pair Extraordinaire](https://github.com/orgs/community/discussions/157912) e a
[contagem de níveis](https://github.com/orgs/community/discussions/214885),
[githubcity.blog](https://githubcity.blog/github-achievements/) e
[gh-achievements.vercel.app](https://gh-achievements.vercel.app/achievements/).

As artes vêm de
[drknzz/GitHub-Achievements](https://github.com/drknzz/GitHub-Achievements)
(MIT, veja [assets/badges/LICENSE-drknzz](assets/badges/LICENSE-drknzz)); os
desenhos das conquistas são do GitHub. O GAU é distribuído sob a
[licença MIT](LICENSE) e não tem vínculo com o GitHub.
