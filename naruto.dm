world
	mob = /mob/other/choosing_character
	hub = "Teteu4d.NarutoNinjaDattebayoBR"
	name="Naruto Ninja Dattebayo BR"
	status = "<font size=2><font face=verdana><font color=red>Naruto Ninja Dattebayo BR!! </font><font color=yellow>Rate:5x </font><font color=green>Versao:</font><font color=lime>1.8"
	view = 9
	tick_lag = 1
	loop_checks = 1
	New()
		OpenPort(3535)
		..()

client
	script ="<STYLE>BODY {background: black; color: white;font-size: -2;font-weight: bold;font-family:Verdana}</STYLE>"
	perspective = EDGE_PERSPECTIVE

/*mob
	proc
		Autosave()
			if(!ismob(src))
				return
			else
				while(ismob(src))
					if(!src.client) return
					if(!ismob(src)) return
					src.client.SaveMob()
					sleep(600)*/

client
	proc
		Autosave()
			while(src)
				SaveMob()
				sleep(100)
				Autosave()
client
	proc
		Save()
			SaveMob()


mob
	verb
		Bugado()
			set category = "Comunicação"
			set name = "Estou Bugado"
			set desc = "(msg) Qual e seu bug"
			switch(input("Qual seu bug?", "BuG", text) in list ("Minha tela está preta!","Meus portões estão bugado!","Não consigo fazer Bunshin","Não consigo fazer Henge","Não consigo fazer Kawamiri","Não consigo ler pergaminhos","Estou atravessando paredes","Não consigo usar jutsus","Sou mulher","Nara BUG","Estou Invisivel","Cancelar"))
				if("Cancelar")
					return
				if("Minha tela está preta!")
					if(usr.loc == locate(0,0,0))
						usr.loc = locate(455,661,1)
						return
					else
						usr << "Você não está bugado!"
						return
				if("Meus portões estão bugado!")
					if(usr.portao > 0)
						usr.VelocidadePontos -= 5
						usr.ForcaPontos -= 10
						usr.InteligenciaPontos -= 5
					if(usr.portao > 1)
						usr.VelocidadePontos -= 10
						usr.ForcaPontos -= 10
						usr.InteligenciaPontos -= 10
					if(usr.portao > 2)
						usr.VelocidadePontos -= 15
						usr.ForcaPontos -= 15
						usr.InteligenciaPontos -= 10
					if(usr.portao > 3)
						usr.VelocidadePontos -= 15
						usr.ForcaPontos -= 20
						usr.InteligenciaPontos -= 15
					if(usr.portao > 4)
						usr.VelocidadePontos -= 20
						usr.ForcaPontos -= 30
						usr.InteligenciaPontos -= 20
					if(usr.portao > 5)
						usr.VelocidadePontos -= 30
						usr.ForcaPontos -= 20
						usr.InteligenciaPontos -= 30
					if(usr.portao > 6)
						usr.VelocidadePontos -= 40
						usr.ForcaPontos -= 40
						usr.InteligenciaPontos -= 40
					if(usr.portao > 7)
						usr.VelocidadePontos -= 60
						usr.ForcaPontos -= 60
						usr.InteligenciaPontos -= 60
					usr.portao = 0
				if("Não consigo fazer Bunshin")
					usr.fazendo1 = 0
					usr << "Pronto!"
				if("Não consigo fazer Henge")
					usr.fazendo2 = 0
					usr << "Pronto!"
				if("Estou Invisivel")
					usr.invisibility = 0
					usr << "Pronto!"
				if("Não consigo fazer Kawamiri")
					usr.fazendo3 = 0
					usr.kawamiri = 0
					usr << "Pronto!"
				if("Não consigo ler pergaminhos")
					usr.fazendo = 0
					usr << "Pronto!"
				if("Estou atravessando paredes")
					usr.density = 1
					usr << "Pronto!"
				if("Não consigo usar jutsus")
					usr.antiflood = 0
					usr << "Pronto!"
				if("Sou mulher")
					usr.icon = 'female.dmi'
					usr << "Pronto!"
				if("Nara BUG")
					usr.underlays = ""
		/*OOC(msg as text)
			set category = "Comunicação"
			set name = "OOC"
			world <<"<font size = 2 color=green><b>{{<font size = 2 color=red>[usr.clan]<font size = 2 color=green>}}{{<font size = 2 color=red>[usr.name]<font size = 2 color=green>}}<font color=white></b><font color=white> <font size = 2 color=white>OOCs<font size = 2 color=green>:<font size = 2 color=white> <tt>[msg]</tt>"
*/
		Say(texto as text)
			set category = "Comunicação"
			set name = "Say"
			if(usr.speak == 2)
				usr<<"Você está mudo!"
				return
			if(!texto)
				alert("Sem mensagens em branco!")
				return
			if(lentext(texto) > 100)
				spawn() alert("Sua mensagem não pode ter mais de 100 caracteres")
				texto = copytext(texto,1,100)
			if(usr.GMlevel == 0)
				view(9) <<"<b><font size = 2 color=red>[usr.name]<font color=white></b><font color=white> <font size = 2 color=white>falou:<font size = 2 color=white> <tt>[texto]</tt>"
			if(usr.GMlevel > 0)
				view(9) <<"<b><font size = 2 color=red>[usr.name]<font color=white></b><font color=white> <font size = 2 color=white>falou:<font size = 2 color=white> <tt>[texto]</tt>"
			//sd_ImprovedWordBalloon(msg, src)
/*		Who()
			set category = "Comunicação"
			set name = "Users Online"
			var/total
			for(var/mob/personagens/M in world)
				if(M.key)
					total++
					if(usr.away == 0)
						usr << "<b><u><font color = red>[M.clan] [M.name]<font color = white></u></b><font color = blue><font color = white> ([M.key]) <font color = blue>-<font color = red><b><u>Nivel(beylade)</u>: [M.nvl]"
					else
						usr << "<b><u><font color = red>[M.clan] [M.name]<font color = white></u></b><font color = blue><font color = white> ([M.key]) <font color = blue>-<font color = red><b><u>Nivel(beylade)</u>: [M.nvl]<font color = blue>-<font color = red> AWAY([usr.motivo])"
			usr << "<br><u>Users online</u>: <b>[total]"*/

mob
	var
		ooc_delay
	verb
		/*Who()
			set category = "Comunicação"
			var/Number = 0
			for(var/mob/personagens/humano/M as mob in world)
				if(M.client)
					if(usr.vila == "Konoha")
						usr<<"<font color=#FF0000>[M.clan] [M.name]</font><font color=#FFFFFF>(</font><font color=#FF0000>[M.key]</font><font color=#FFFFFF>) - Vila: </font><font color=#0000FF>[M.vila]</font><font color=#FFFFFF> - Rank: </font><font color=#0000FF>[M.ninja]</b>"
					else
						usr<<"<font color=#FF0000>[M.clan] [M.name]</font><font color=#FFFFFF>(</font><font color=#FF0000>[M.key]</font><font color=#FFFFFF>) - Vila: </font><font color=#0000FF>[M.vila]</font><font color=#FFFFFF> - Rank: </font><font color=#0000FF>[M.ninja]</b>"
					Number ++
				continue
			usr<<"[Number] Shinobis Online!"*/
		Who()
			set category = "Comunicação"
			var/Number = 0
			var/menu_adicao = ""
			for(var/mob/personagens/humano/M as mob in world)
				if(M.client)
					menu_adicao += {"<tr><td align="center"><b><font color="#33CC33">[M.name]</font></b></a><td align="center"><b><font color="#33CC33">[M.ckey]</font></b></a><td align="center"><b><font color="#33CC33">[M.vila]</font></b></a><td align="center"><b><font color="#33CC33">[M.ninja]</font></b></a></tr>"}
					Number ++
				continue
			var/page = {"
			<title>Naruto Ninja Dattebayo BR</title>
			<body bgcolor=black scroll=yes>
			<center>
			<h2 style="margin-top: 0; margin-bottom: 0"><FONT SIZE="+1"><FONT COLOR="#32cd32">N</FONT><FONT COLOR="#47c02e">a</FONT><FONT COLOR="#5bb329">r</FONT><FONT COLOR="#70a524">u</FONT><FONT COLOR="#84971f">t</FONT><FONT COLOR="#998a1a">o</FONT><FONT COLOR="#ae7c14"> </FONT><FONT COLOR="#c26e0f">N</FONT><FONT COLOR="#d7600a">i</FONT><FONT COLOR="#eb5305">n</FONT><FONT COLOR="#ff4500">j</FONT><FONT COLOR="#f75105">a</FONT><FONT COLOR="#ed5e09"> </FONT><FONT COLOR="#e46a0e">D</FONT><FONT COLOR="#db7713">a</FONT><FONT COLOR="#d28317">t</FONT><FONT COLOR="#c8901c">t</FONT><FONT COLOR="#bf9c20">e</FONT><FONT COLOR="#b6a925">b</FONT><FONT COLOR="#adb52a">a</FONT><FONT COLOR="#a3c22e">y</FONT><FONT COLOR="#9acd32">o</FONT></h2>
			<p style="margin-top: 0; margin-bottom: 0">&nbsp;</p>
			<p style="margin-top: 0; margin-bottom: 0">&nbsp;</p>
			<font color="#FF3300"><i>
			<b><font size="4">Quem está Online:</font></b></i></font><p style="margin-top: 0; margin-bottom: 0"><br>
			</p>
			<table border=1 cellpadding=3>
			<tr><td align="center"><b><font color="#33CC33">Nome</font></b></a>
			<td align="center"><b><font color="#33CC33">Conta</font></b></a>
			<td align="center"><b><font color="#33CC33">Vila</font></b></a>
			<td align="center"><b><font color="#33CC33">Rank Ninja</font></b></a></tr>
			[menu_adicao]
			</table>
			<p><b><font color="#FF0000" size="4"><i>Quantidade de Pessoas Online: </i></font></b>
			<font color="#99CCFF" size="4">[Number]</font></p>
			</center>
			"}
			src << browse(page, "window=CharacterMenu;titlebar=1;can_close=1;can_minimize=0;size=650x600")
		PM(var/mob/personagens/humano/M as mob in world,texto as text)
			set category = "Comunicação"
			if(usr.speak == 1)
				usr<<"Você está mudo!"
				spawn(80)
					src.speak = 0
			else
				if(src.ooc_delay > 20)
					src.speak = 1
					usr<<"Proteção anti flood! 8 segundos!"
					src.Delay()
					return
				if(!texto)
					alert("Sem mensagens em branco!")
					return
				if(lentext(texto) > 100)
					spawn() alert("Sua mensagem não pode ter mais de 100 caracteres")
					texto = copytext(texto,1,100)
					return
				if(usr.vila == "Konoha")
					usr<<"(</font><font size=2 color=#008000>Konoha</font><font size=2 color=#7C7C7C>)</font><font size=2 color=#FF0000>{</font><font size=2 color=#FFFFFF>[usr.clan]</font><font size=2 color=#FF0000>}</font><font size=2 color=#FFFFFF>[usr.name]</font><font size=2 color=#ffffff>: [texto]"
					M<<"(</font><font size=2 color=#008000>Konoha</font><font size=2 color=#7C7C7C>)</font><font size=2 color=#FF0000>{</font><font size=2 color=#FFFFFF>[usr.clan]</font><font size=2 color=#FF0000>}</font><font size=2 color=#FFFFFF>[usr.name]</font><font size=2 color=#ffffff>: [texto]"
					src.ooc_delay += 1
					spawn(80)
						src.ooc_delay = 0
					return
				if(usr.vila == "Suna")
					usr<<"(</font><font size=2 color=#CC6600>Suna</font><font size=2 color=#7C7C7C>)</font><font size=2 color=#FF0000>{</font><font size=2 color=#FFFFFF>[usr.clan]</font><font size=2 color=#FF0000>}</font><font size=2 color=#FFFFFF>[usr.name]</font><font size=2 color=#ffffff>: [texto]"
					M<<"(</font><font size=2 color=#CC6600>Suna</font><font size=2 color=#7C7C7C>)</font><font size=2 color=#FF0000>{</font><font size=2 color=#FFFFFF>[usr.clan]</font><font size=2 color=#FF0000>}</font><font size=2 color=#FFFFFF>[usr.name]</font><font size=2 color=#ffffff>: [texto]"
					src.ooc_delay += 1
					spawn(80)
						src.ooc_delay = 0
					return
				if(usr.vila == "Nevoa")
					usr<<"(</font><font size=2 color=silver>Nevoa</font><font size=2 color=#7C7C7C>)</font><font size=2 color=#FF0000>{</font><font size=2 color=#FFFFFF>[usr.clan]</font><font size=2 color=#FF0000>}</font><font size=2 color=#FFFFFF>[usr.name]</font><font size=2 color=#ffffff>: [texto]"
					M<<"(</font><font size=2 color=silver>Nevoa</font><font size=2 color=#7C7C7C>)</font><font size=2 color=#FF0000>{</font><font size=2 color=#FFFFFF>[usr.clan]</font><font size=2 color=#FF0000>}</font><font size=2 color=#FFFFFF>[usr.name]</font><font size=2 color=#ffffff>: [texto]"
					src.ooc_delay += 1
					spawn(80)
						src.ooc_delay = 0
					return
				else
					usr<<"(</font><font size=2 color=red>[usr.vila]</font><font size=2 color=#7C7C7C>)</font><font size=2 color=#FF0000>{</font><font size=2 color=#FFFFFF>[usr.clan]</font><font size=2 color=#FF0000>}</font><font size=2 color=#FFFFFF>[usr.name]</font><font size=2 color=#ffffff>: [texto]"
					M<<"(</font><font size=2 color=red>[usr.vila]</font><font size=2 color=#7C7C7C>)</font><font size=2 color=#FF0000>{</font><font size=2 color=#FFFFFF>[usr.clan]</font><font size=2 color=#FF0000>}</font><font size=2 color=#FFFFFF>[usr.name]</font><font size=2 color=#ffffff>: [texto]"
					src.ooc_delay += 1
					spawn(80)
						src.ooc_delay = 0
					return
		AFK()
			set category = "Comunicação"
			set name = "Ficar AFK"
			if(usr.AFK==1)
				usr.AFK=0
				usr.overlays-='AFK.dmi'
				world<<"<font size='1'><font color=green><b>[usr] Não Está Mais AFK!</font>"
			else
				switch(input("Você quer ficar AFK???", "AFK")in list("Sim","Não"))
					if("Sim")
						usr.AFK=1
						usr.overlays+='AFK.dmi'
						world<<"<font size='1'><font color=green><b>[usr] Está AFK</font>"
					if("Não")
						usr.AFK=0
		COROOC()
			set category = "Comunicação"
			set name = "Cor Letra OOC"
			var/T = input("Insira Aqui O Codigo HTML Da Cor Pretendida Para o OOC Ex:Branco=#FFFFFF !!", "Naruto A Lenda Shinobi BR") as null|text
			if(!T)
				return
			if(lentext(T) > 7)
				usr << "Este não é um código aceitável!"
				return
			else
				usr.COROOC = T
				return
	proc/Delay()
		spawn(60)
			src.speak = 0
obj/var
	dono
	addressx
obj/dinheiro/goldbag
	name="Dinheiro"
	icon='dinheiro.dmi'
	icon_state="saco"
	verb
		Pegar()
			set src in oview(0)
			if(src.addressx == usr.client.address)
				if(src.dono == usr)
					usr << "Você pegou <b>[src.dinheiro]</b>de yens."
					usr:dinheiro += src.dinheiro
					del(src)
				else
					usr << "Você não pode pegar esse dinheiro!"
					return
			usr << "Você pegou <b>[src.dinheiro]</b>de yens."
			usr:dinheiro += src.dinheiro
			del(src)

client/proc
	sd_ScreenHeight()
		if(istext(view))
			return text2num(copytext(view,findtext(view,"x")+1,0))
		else
			return view * 2 + 1

	sd_ScreenWidth()
		if(istext(view))
			return text2num(copytext(view,1,findtext(view,"x")))
		else
			return view * 2 + 1
mob/var
	COROOC = "#FFFFFF"
mob/verb/OOC(T as text)
	var/list/L
	if(usr.speak == 2)
		usr<<"Você está mudo!"
		return
	if(src.dinheiro < 0)
		usr << "Você não tem creditos para usar o OOC"
		return
	if(src.say_delay >= 3)
		alert("Suspeita de Flood: Voce precisa esperar 8 segundos antes de usar o OOC dinovo.")
		return
	for(var/X in L)
		if(findtext(T,X))
			alert("Voce nao pode alterar a fonte.")
			return
	if(!T)
		alert("Sua mensagem nao pode ser em branco.")
		return
	if(lentext(T) > 100)
		spawn() alert("Sua mensagem nao pode exceder 100 caracteres.")
		T = copytext(T,1,100)
	if(usr.vila == "Konoha")
		world << {"<pre><strong><font size='1'><font color="silver">{<font color="#FFFFFF"><font face = verdana><font size='1'><font color = #00CC00>[src.vila]</font><font color="silver">}{<font color="#FFFFFF"><font face = verdana><font size='1'><font color = green>[src.clan]</font><font color="silver">}</font></font></font></strong></pre> <font color = blue><font size='1'><font size='1'>[src.name] OOC:<font color = [COROOC]> [(T)]</font>"}
		src.dinheiro -= 0
		src.say_delay += 0
		sleep(80)
		src.say_delay = 0
	if(usr.vila == "Suna")
		world << {"<pre><strong><font size='1'><font color="silver">{<font color="#FFFFFF"><font face = verdana><font size='1'><font color = #FFCC00>[src.vila]</font><font color="silver">}{<font color="#FFFFFF"><font face = verdana><font size='1'><font color = green>[src.clan]</font><font color="silver">}</font></font></font></strong></pre> <font color = blue><font size='1'><font size='1'>[src.name] OOC:<font color = [COROOC]> [(T)]</font>"}
		src.dinheiro -= 0
		src.say_delay += 0
		sleep(80)
		src.say_delay = 0
	if(usr.vila == "Nevoa")
		world << {"<pre><strong><font size='1'><font color="silver">{<font color="#FFFFFF"><font face = verdana><font size='1'><font color = #33CCFF>[src.vila]</font><font color="silver">}{<font color="#FFFFFF"><font face = verdana><font size='1'><font color = green>[src.clan]</font><font color="silver">}</font></font></font></strong></pre> <font color = blue><font size='1'><font size='1'>[src.name] OOC:<font color = [COROOC]> [(T)]</font>"}
		src.dinheiro -= 0
		src.say_delay += 0
		sleep(80)
		src.say_delay = 0
	if(usr.vila == "Nukenin")
		world << {"<pre><strong><font size='1'><font color="silver">{<font color="#FFFFFF"><font face = verdana><font size='1'><font color = #FF0000>[src.vila]</font><font color="silver">}{<font color="#FFFFFF"><font face = verdana><font size='1'><font color = green>[src.clan]</font><font color="silver">}</font></font></font></strong></pre> <font color = blue><font size='1'><font size='1'>[src.name] OOC:<font color = [COROOC]> [(T)]</font>"}
		src.dinheiro -= 0
		src.say_delay += 0
		sleep(80)
		src.say_delay = 0
mob/var/AFK=0
