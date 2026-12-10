import sys
lang = sys.argv[1]
B = "assets/badges/"
T = {"en": dict(badge="", name="Achievement", how="How to get it", tiers="Tiers", gau="GAU",
                default="Default", bronze="Bronze", silver="Silver", gold="Gold", single="One tier", status="Status"),
     "pt": dict(badge="", name="Conquista", how="Como conseguir", tiers="Níveis", gau="GAU",
                default="Padrão", bronze="Bronze", silver="Prata", gold="Ouro", single="Nível único", status="Situação")}[lang]

def tiers(slug, counts, default_img=None):
    d = default_img or f"{slug}.png"
    imgs = [d, f"{slug}-bronze.png", f"{slug}-silver.png", f"{slug}-gold.png"]
    head = "".join(f"<th>{h}</th>" for h in (T['default'], T['bronze'], T['silver'], T['gold']))
    row1 = "".join(f'<td align="center"><img src="{B}{i}" width="44"></td>' for i in imgs)
    row2 = "".join(f'<td align="center">{c}</td>' for c in counts)
    return f"<table><tr>{head}</tr><tr>{row1}</tr><tr>{row2}</tr></table>"

def single(img):
    return T["single"]

def badge(img, alt):
    return f'<img src="{B}{img}" alt="{alt}" width="64">'

en = lang == "en"
TUT = ".claude/skills/achievement-driven-workflow/tutorials/"
def link(href, en_label, pt_label):
    return f'<a href="{href}">{en_label if en else pt_label}</a>'
def tut(file, en_label, pt_label):
    return link(TUT + file, en_label, pt_label)
WF = link(".claude/skills/achievement-driven-workflow/SKILL.md", "workflow skill", "skill de workflow")
MAINT = link("#maintenance-sweep" if en else "#varredura-de-manutenção", "maintenance sweep", "varredura de manutenção")

AUTO = "Automated" if en else "Automática"
auto = [
 ("quickdraw.png", "Quickdraw",
  "Close an issue or a pull request within 5 minutes of opening it" if en else "Fechar uma issue ou um PR em até 5 minutos depois de abrir",
  single("quickdraw.png"), AUTO),
 ("yolo.png", "YOLO",
  "Merge a pull request without a code review" if en else "Fazer merge de um PR sem code review",
  single("yolo.png"), AUTO),
 ("pull-shark.png", "Pull Shark",
  "Get pull requests merged" if en else "Ter pull requests mesclados",
  tiers("pull-shark", [2, 16, 128, 1024]),
  ("Script up to Bronze. Silver and Gold through the " + MAINT + " and the " + WF + "." if en
   else "Script até o Bronze. Prata e Ouro pela " + MAINT + " e pela " + WF + ".")),
 ("pair-extraordinaire.png", "Pair Extraordinaire",
  "Co-author a merged pull request" if en else "Ser coautor de um PR mesclado",
  tiers("pair-extraordinaire", [1, 10, 24, 48]),
  ("Script up to Bronze with a friend. Beyond: " + tut("pair-with-a-friend.md", "pairing", "") + " or " + tut("pair-with-ai.md", "an AI agent", "") + "." if en
   else "Script até o Bronze com um amigo. Além disso: " + tut("pair-with-a-friend.md", "", "em dupla") + " ou " + tut("pair-with-ai.md", "", "com um agente de IA") + ".")),
]
guided = [
 ("galaxy-brain.png", "Galaxy Brain",
  "Answers accepted in GitHub Discussions" if en else "Respostas aceitas no GitHub Discussions",
  tiers("galaxy-brain", [2, 8, 16, 32]), tut("answer-questions.md", "Tutorial", "Tutorial")),
 ("starstruck.png", "Starstruck",
  "A repository of yours gets stars" if en else "Um repositório seu recebe estrelas",
  tiers("starstruck", [16, 128, 512, 4096], "starstruck.png"), tut("grow-stars.md", "Tutorial", "Tutorial")),
 ("public-sponsor.png", "Public Sponsor",
  "Sponsor someone through GitHub Sponsors" if en else "Patrocinar alguém pelo GitHub Sponsors",
  single("public-sponsor.png"), tut("sponsor-someone.md", "Tutorial", "Tutorial")),
]
DISABLED = "Disabled since 2026 (experimental)" if en else "Desativada desde 2026 (experimental)"
RETIRED = "Retired" if en else "Aposentada"
off = [
 ("heart-on-your-sleeve.png", "Heart On Your Sleeve",
  "React to something with a heart" if en else "Reagir a algo com um coração",
  tiers("heart-on-your-sleeve", ["1", "16", "128", "?"]), DISABLED),
 ("open-sourcerer.png", "Open Sourcerer",
  "PRs merged in several public repositories" if en else "PRs mesclados em vários repositórios públicos",
  tiers("open-sourcerer", ["1", "8", "16", "64"]), DISABLED),
 ("arctic-code-vault-contributor.png", "Arctic Code Vault Contributor",
  "Code in the 2020 GitHub Archive Program" if en else "Código no GitHub Archive Program de 2020",
  single("arctic-code-vault-contributor.png"), RETIRED),
 ("mars-2020-contributor.png", "Mars 2020 Contributor",
  "Code used by the Ingenuity helicopter" if en else "Código usado pelo helicóptero Ingenuity",
  single("mars-2020-contributor.png"), RETIRED),
]
def table(rows, last):
    out = [f"| {T['badge']} | {T['name']} | {T['how']} | {T['tiers']} | {last} |", "| :-: | --- | --- | :-: | --- |"]
    for img, name, how, tier, st in rows:
        out.append(f"| {badge(img, name)} | {name} | {how} | {tier} | {st} |")
    return "\n".join(out)
which = sys.argv[2]
print(table({"auto":auto,"guided":guided,"off":off}[which], T['status'] if which=="off" else ("Reach" if lang=="en" else "Alcance")))
