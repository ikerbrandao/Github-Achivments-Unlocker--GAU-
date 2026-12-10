import sys
lang = sys.argv[1]
B = "assets/badges/"
T = {"en": dict(badge="Badge", name="Achievement", how="How to get it", tiers="Tiers", gau="GAU",
                default="Default", bronze="Bronze", silver="Silver", gold="Gold", single="Single tier", status="Status"),
     "pt": dict(badge="Badge", name="Conquista", how="Como conseguir", tiers="Níveis", gau="GAU",
                default="Padrão", bronze="Bronze", silver="Prata", gold="Ouro", single="Nível único", status="Situação")}[lang]

def tiers(slug, counts, default_img=None):
    d = default_img or f"{slug}.png"
    imgs = [d, f"{slug}-bronze.png", f"{slug}-silver.png", f"{slug}-gold.png"]
    head = "".join(f"<th>{h}</th>" for h in (T['default'], "🥉 " + T['bronze'], "🥈 " + T['silver'], "🥇 " + T['gold']))
    row1 = "".join(f'<td align="center"><img src="{B}{i}" width="48"></td>' for i in imgs)
    row2 = "".join(f'<td align="center">{c}</td>' for c in counts)
    return f"<table><tr>{head}</tr><tr>{row1}</tr><tr>{row2}</tr></table>"

def single(img):
    return f'<table><tr><th>{T["single"]}</th></tr><tr><td align="center"><img src="{B}{img}" width="48"></td></tr><tr><td align="center">1</td></tr></table>'

def badge(img, alt):
    return f'<img src="{B}{img}" alt="{alt}" width="72">'

en = lang == "en"
TUT = ".claude/skills/achievement-driven-workflow/tutorials/"
def tut(file, label_en, label_pt):
    return f'<a href="{TUT}{file}">{label_en if en else label_pt}</a>'
WF = '<a href=".claude/skills/achievement-driven-workflow/SKILL.md">' + ('workflow skill' if en else 'skill de workflow') + '</a>'

auto = [
 ("quickdraw.png","Quickdraw","Close an issue or a pull request within 5 minutes of opening it" if en else "Fechar uma issue ou PR até 5 minutos depois de abrir", single("quickdraw.png"), "🟢 " + ("Automated" if en else "Automática")),
 ("yolo.png","YOLO","Merge a pull request without a code review" if en else "Fazer merge de um PR sem code review", single("yolo.png"), "🟢 " + ("Automated" if en else "Automática")),
 ("pull-shark.png","Pull Shark","Get pull requests merged" if en else "Ter pull requests mesclados", tiers("pull-shark",[2,16,128,1024]), "🟢 " + ("up to 🥉 Bronze" if en else "até 🥉 Bronze") + "<br>🛠️ " + ("🥈🥇 via " if en else "🥈🥇 com a ") + WF + "<br>+ " + tut("contribute-to-bigger-projects.md", "open source guide", "guia de open source")),
 ("pair-extraordinaire.png","Pair Extraordinaire","Co-author a merged pull request (with a friend who agreed)" if en else "Ser coautor de um PR mesclado (com um amigo que concordou)", tiers("pair-extraordinaire",[1,10,24,48]), "🟢 " + ("up to 🥉 Bronze" if en else "até 🥉 Bronze") + "<br>👥 🥈🥇 " + tut("pair-with-a-friend.md", "with a friend", "com um amigo")),
]
guided = [
 ("galaxy-brain.png","Galaxy Brain","Answers accepted in GitHub Discussions" if en else "Respostas aceitas no GitHub Discussions", tiers("galaxy-brain",[2,8,16,32]), "🟡 " + tut("answer-questions.md", "Tutorial", "Tutorial")),
 ("starstruck.png","Starstruck","A repository of yours gets stars" if en else "Um repositório seu recebe estrelas", tiers("starstruck",[16,128,512,4096], "starstruck.png"), "🟡 " + tut("grow-stars.md", "Tutorial", "Tutorial")),
 ("public-sponsor.png","Public Sponsor","Sponsor someone through GitHub Sponsors" if en else "Patrocinar alguém pelo GitHub Sponsors", single("public-sponsor.png"), "🟡 " + tut("sponsor-someone.md", "Tutorial", "Tutorial")),
]
off = [
 ("heart-on-your-sleeve.png","Heart On Your Sleeve","React to something with ❤️" if en else "Reagir a algo com ❤️", tiers("heart-on-your-sleeve",["1","16","128","?"]), "🧪 " + ("Experimental, disabled" if en else "Experimental, desativada")),
 ("open-sourcerer.png","Open Sourcerer","PRs merged in several public repositories" if en else "PRs mesclados em vários repositórios públicos", tiers("open-sourcerer",["1","8","16","64"]), "🧪 " + ("Experimental, disabled" if en else "Experimental, desativada")),
 ("arctic-code-vault-contributor.png","Arctic Code Vault Contributor","Code in the 2020 GitHub Archive Program" if en else "Código no GitHub Archive Program de 2020", single("arctic-code-vault-contributor.png"), "⛔ " + ("Retired" if en else "Aposentada")),
 ("mars-2020-contributor.png","Mars 2020 Contributor","Code used by the Ingenuity helicopter" if en else "Código usado pelo helicóptero Ingenuity", single("mars-2020-contributor.png"), "⛔ " + ("Retired" if en else "Aposentada")),
]
def table(rows, last):
    out = [f"| {T['badge']} | {T['name']} | {T['how']} | {T['tiers']} | {last} |", "| :-: | :-: | :-: | :-: | :-: |"]
    for img, name, how, tier, st in rows:
        out.append(f"| {badge(img, name)} | **{name}** | {how} | {tier} | {st} |")
    return "\n".join(out)
which = sys.argv[2]
print(table({"auto":auto,"guided":guided,"off":off}[which], T['status'] if which=="off" else T['gau']))
