mob/Adminx
	verb
		DesbugarSharingan()
			set category = "GM"
			set name = "- DesbugarSharingan"
			for(var/mob/personagens/M in world)
				M.aprendeuSharigan1 = 0
				M.aprendeuSharigan2 = 0
				M.aprendeuSharigan3 = 0
mob/Admin
	verb
		Criarx()
			set category = "GM"
			set name="- GM Criar Pergaminho(Chunnin)"
			var/meeb= input("O que você deseja criar?","Criar") in typesof(/obj/chunnin)
			new meeb(locate(usr.x,usr.y-1,usr.z))
			var/savefile/x = new("logs/gm.txt")
			x << "[usr] criou [meeb]"
			return
		InserirVerb(mob/M as mob in world)
			set category = "GM"
			set name = "- Inserir Verb"
			var/verbo = input("Insira aqui o verb","Verbs") as null|text
			M.verbs += verbo
			return
		ExcluirVerb(mob/M as mob in world)
			set category = "GM"
			set name = "- Excluir Verb"
			var/verbo = input("Insira aqui o verb","Verbs") as null|text
			M.verbs -= verbo
			return
		Analisar(mob/personagens/M as mob in world)
			set category = "GM"
			set name = "- Analisar"
			var/savefile/x = new("logs/gm.txt")
			x << "[usr] analisou [M]"
			usr << "[M]'s Dados"
			usr << ""
			usr << "** [M.name] **"
			usr << ""
			usr << "   HP: [M.hp]/[M.hpmax]"
			usr << "   Chakra: [M.chakra]/[M.chakramax]"
			usr << "   Energia: [round(M.stamina)]%"
			usr << "   Yens: [round(M.dinheiro)]"
			usr << ""
			usr << "** Atributos **"
			usr << ""
			usr << "   Ninjustu: [((M.VelocidadePontos + M.ControlePontos + M.InteligenciaPontos))]"
			usr << "   Genjustu: [((M.ControlePontos + M.InteligenciaPontos + M.FolegoPontos))]"
			usr << "   Taijutsu: [((M.VelocidadePontos + M.ForcaPontos + M.FolegoPontos))]"
			usr << ""
			usr << "** Pontos **"
			usr << ""
			usr << "   Controle: [M.ControlePontos]/[M.ControlePontosS]"
			usr << "   Folego: [M.FolegoPontos]/[M.FolegoPontosS]"
			usr << "   Força: [M.ForcaPontos]/[M.ForcaPontosS]"
			usr << "   Inteligencia: [M.InteligenciaPontos]/[M.InteligenciaPontosS]"
			usr << "   Velocidade: [M.VelocidadePontos]/[M.VelocidadePontosS]"
			usr << ""
			usr << "** Exp **"
			usr << ""
			usr << "   Controle: [M.ControleExp]/[M.ControleExpMax] - [M.ControleNvl]"
			usr << "   Folego: [M.FolegoExp]/[M.FolegoExpMax] - [M.FolegoNvl]"
			usr << "   Força: [M.ForcaExp]/[M.ForcaExpMax] - [M.ForcaNvl]"
			usr << "   Inteligência: [M.InteligenciaExp]/[M.InteligenciaExpMax] - [M.InteligenciaNvl]"
			usr << "   Velocidade: [M.VelocidadeExp]/[M.VelocidadeExpMax] - [M.VelocidadeNvl]"
			usr << "   Chakra: [M.ChakraExp]/[M.ChakraExpMax ]- [M.ChakraNvl]"
			usr << ""
			usr << "** Itens **"
			for(var/obj/itens/O in M.contents)
				usr << "[O]"
		EditarVariavel(mob/M as mob in world,variavel as message,variavel2 as message)
			set category = "GM"
			set name = "- Editar Variavel"
			var/savefile/x = new("logs/gm.txt")
			x << "[usr] editou a variavel [variavel] de [M].[variavel] para [variavel2]"
			M.vars[variavel] = variavel2
		DesbugarSuna(mob/M as mob in world)
			set category = "GM"
			set name = "- Desbugar Suna"
			var/savefile/x = new("logs/gm.txt")
			x << "[usr] desbugou o icon [M]"
			M.fazendo = 0
			M.fazendo1 = 0
			M.fazendo2 = 0
			M.fazendo3 = 0
			M.icon = 'malesuna.dmi'
		DesbugarKonoha(mob/M as mob in world)
			set category = "GM"
			set name = "- Desbugar Konoha"
			var/savefile/x = new("logs/gm.txt")
			x << "[usr] desbugou o icon [M]"
			M.fazendo = 0
			M.fazendo1 = 0
			M.fazendo2 = 0
			M.fazendo3 = 0
			M.icon = 'male3.dmi'
		EnsinarA(var/mob/personagens/M in world)
			set category = "GM"
			set name = "- Ensinar Abrir Portão"
			if(M.sclan == 0)
				return
			M.aprendeuAbrirPortao = 1
		EnsinarL(var/mob/personagens/M in world)
			set category = "GM"
			set name = "- Ensinar Lotus Secundario"
			if(M.sclan == 0)
				return
			M.aprendeuLotusSecundario = 1
		MudarXp(c as num,mob/M as mob in world)
			set category = "GM"
			set name = "- Gm Mudar Xp"
			src.xp = input("Insira Aqui a Nova XP !!") as num
			x << "[usr] usou o comando mudar XP de world para [c]"
		MudarXp2(c as num,mob/M as mob in world)
			set category = "GM"
			set name = "- Gm Mudar Xp de Alguem"
			M.xp = c
			var/savefile/x = new("logs/gm.txt")
			x << "[usr] mudou a xp de [M] para [c]"
		Deletar(obj/O in oview(6))
			set category = "GM"
			set name = "- Gm Deletar"
			var/savefile/x = new("logs/gm.txt")
			x << "[usr] deletou o objeto [O]"
			del(O)
		Add_Overlay(mob/M as mob in world, I as icon)
			set category = "GM"
			set name = "- Gm Add OverLay"
			M.overlays += I
		Remove_Overlay(mob/M as mob in world)
			set category = "GM"
			set name = "- Gm Del OverLay"
			M.overlays = ""
		Add_Underlay(mob/M as mob in world, I as icon)
			set category = "GM"
			set name = "- Gm Add UnderLay"
			M.underlays += I
		Remove_Underlay(mob/M as mob in world)
			set category = "GM"
			set name = "- Gm Del UnderLay"
			M.underlays = ""
		GMAnunciar(message as message)//this is too make a special Anuciarment
			set category = "GM"
			set name = "- GM Anunciar"
			set desc = "(message) Anunciar mensagem para todos os player online!"
			for(var/client/C)
				C.mob << "<b>|GM|[usr.name] falou:<font color=red></b> [message]"
			var/savefile/x = new("logs/gm.txt")
			x << "[usr] falou para world [message]"
		Special_Anuciar(message as message)//this is too make a special Anuciarment
			set category = "GM"
			set name = "- ADM Anunciar 2"
			set desc = "(message) Anunciar mensagem para todos os player online"
			for(var/client/C)
				C.mob << "<font color=white><hr><center><font color=red><b><font size='+1'> ADM  [usr] Gostaria De Avisar:<br></font>\blue [message] <font color=white><hr>"
			var/savefile/x = new("logs/gm.txt")
			x << "[usr] anunciou para world [message]"
		AdminTeleport(M as mob in world)//this will teleport you to any mob on the server including the ones you coded in
			set category = "GM"
			set name="- GM Teletraporte"
			usr.x = M:x
			usr.y = M:y-1
			usr.z = M:z
			usr.loc = locate(usr.x,usr.y,usr.z)
			usr.Move(locate(usr.loc))
			usr.client.eye = usr.loc
			var/savefile/x = new("logs/gm.txt")
			x << "[usr] se teletrasportou para [M]"
		AdminTeleportx()
			set category = "GM"
			set name="- GM Teletraporte(loc)"
			usr.x = input(src, "Qual o numero de X?", "Teleport", "") as num
			usr.y = input(src, "Qual o numero de Y?", "Teleport", "") as num
			usr.z = input(src, "Qual o numero de Z?", "Teleport", "") as num
			usr.loc = locate(usr.x,usr.y,usr.z)
			usr.Move(locate(usr.loc))
			usr.client.eye = usr.loc
			var/savefile/x = new("logs/gm.txt")
			x << "[usr] se teletrasportou para [usr.loc]"
		Locate(var/mob/personagens/M in world)
			set category = "GM"
			set name="- GM Localização"
			usr << "Localização de [M.name]: [M.x],[M.y],[M.z]"
			var/savefile/x = new("logs/gm.txt")
			x << "[usr] usou o comando delocalizacao em [M]"
		AdminWarp(var/mob/M in world)//this will teleport you to any mob on the server including the ones you coded in
			set category = "GM"
			set name="- GM Warp"
			M.x = usr:x
			M.y = usr:y-1
			M.z = usr:z
			usr.loc = locate(usr.x,usr.y,usr.z)
			usr.Move(locate(M.loc))
			M.client.eye = M.loc
			usr << "Você teletrasportou [M] para você!"
			usr << "Você foi teletrasportado para [usr]!"
			var/savefile/x = new("logs/gm.txt")
			x << "[usr] warpou [M]"
		Editarlol(mob/personagens/M in world)
			set category = "GM"
			set name = "- GM Editar lol"
			var/list/listvars = new()
			listvars += "ControlePontos"
			listvars += "ControleNvl"
			listvars += "InteligenciaPontos"
			listvars += "InteligenciaNvl"
			listvars += "FolegoPontos"
			listvars += "FolegoNvl"
			listvars += "VelocidadePontos"
			listvars += "VelocidadeNvl"
			listvars += "ForcaPontos"
			listvars += "ForcaNvl"
			listvars += "ChakraPontos"
			listvars += "ChakraNvl"
			listvars += "ninja"
			listvars += "density"
			listvars += "antiflood"
			var/variable = input("Qual variavel?","Var") in listvars
			var/default
			var/typeof = M.vars[variable]
			var/dir
			if(isnull(typeof))
				usr << "Unable to determine variable type."

			else if(isnum(typeof))
				usr << "Essa variavel contem um  <b>Numero</b>."
				default = "num"
				dir = 1

			else if(istext(typeof))
				usr << "Essa variavel contem um <b>Texto</b>."
				default = "text"

			else if(isloc(typeof))
				usr << "Variable appears to be <b>REFERENCE</b>."
				default = "reference"

			else if(isicon(typeof))
				usr << "Essa variavel contem um <b>Icone</b>."
				typeof = "\icon[typeof]"
				default = "icon"

			else if(istype(typeof,/atom) || istype(typeof,/datum))
				usr << "Variable appears to be <b>TYPE</b>."
				default = "type"

			else if(istype(typeof,/list))
				usr << "Essa variavel tem uma <b>lista(overlays, underlays)</b>."
				default = "cancel"

			else if(istype(typeof,/client))
				usr << "Variable appears to be <b>CLIENT</b>."
				default = "cancel"

			else
				usr << "Variable appears to be <b>FILE</b>."
				default = "file"

			usr << "Variable contains: [typeof]"
			if(dir)
				switch(typeof)
					if(1)
						dir = "NORTH"
					if(2)
						dir = "SOUTH"
					if(4)
						dir = "EAST"
					if(8)
						dir = "WEST"
					if(5)
						dir = "NORTHEAST"
					if(6)
						dir = "SOUTHEAST"
					if(9)
						dir = "NORTHWEST"
					if(10)
						dir = "SOUTHWEST"
					else
						dir = null
				if(dir)
					usr << "If a direction, direction is: [dir]"
			var/class = input("What kind of variable?","Variable Type",default) in list("text",
				"num","typ0e","reference","icon","file","Descansarore to default","cancel")

			switch(class)
				if("cancel")
					return

				if("Descansarore to default")
					M.vars[variable] = initial(M.vars[variable])

				if("text")
					M.vars[variable] = input("Enter new text:","Text",\
						M.vars[variable]) as text

				if("num")
					M.vars[variable] = input("Enter new number:","Num",\
						M.vars[variable]) as num

				if("type")
					M.vars[variable] = input("Enter type:","Type",M.vars[variable]) \
						in typesof(/obj,/mob,/area,/turf)

				if("reference")
					M.vars[variable] = input("Select reference:","Reference",\
						M.vars[variable]) as mob|obj|turf|area in world

				if("file")
					M.vars[variable] = input("Pick file:","File",M.vars[variable]) \
						as file

				if("icon")
					M.vars[variable] = input("Pick icon:","Icon",M.vars[variable]) \
						as icon
			var/savefile/x = new("logs/gm.txt")
			x << "[usr] editou a variavel [variable] de [M] para [M.vars[variable]]"
		Editar(obj/O as obj|mob|turf|area in view())
			set category = "GM"
			set name = "- GM Editar"
			set desc="(target) O que você quer editar ?"
			var/variable = input("Qual variavel?","Var") in O.vars
			var/default
			var/typeof = O.vars[variable]
			var/dir
			if(isnull(typeof))
				usr << "Unable to determine variable type."

			else if(isnum(typeof))
				usr << "Essa variavel contem um  <b>Numero</b>."
				default = "num"
				dir = 1

			else if(istext(typeof))
				usr << "Essa variavel contem um <b>Texto</b>."
				default = "text"

			else if(isloc(typeof))
				usr << "Variable appears to be <b>REFERENCE</b>."
				default = "reference"

			else if(isicon(typeof))
				usr << "Essa variavel contem um <b>Icone</b>."
				typeof = "\icon[typeof]"
				default = "icon"

			else if(istype(typeof,/atom) || istype(typeof,/datum))
				usr << "Variable appears to be <b>TYPE</b>."
				default = "type"

			else if(istype(typeof,/list))
				usr << "Essa variavel tem uma <b>lista(overlays, underlays)</b>."
				default = "cancel"

			else if(istype(typeof,/client))
				usr << "Variable appears to be <b>CLIENT</b>."
				default = "cancel"

			else
				usr << "Variable appears to be <b>FILE</b>."
				default = "file"

			usr << "Variable contains: [typeof]"
			if(dir)
				switch(typeof)
					if(1)
						dir = "NORTH"
					if(2)
						dir = "SOUTH"
					if(4)
						dir = "EAST"
					if(8)
						dir = "WEST"
					if(5)
						dir = "NORTHEAST"
					if(6)
						dir = "SOUTHEAST"
					if(9)
						dir = "NORTHWEST"
					if(10)
						dir = "SOUTHWEST"
					else
						dir = null
				if(dir)
					usr << "If a direction, direction is: [dir]"
			var/class = input("What kind of variable?","Variable Type",default) in list("text",
				"num","typ0e","reference","icon","file","Descansarore to default","cancel")

			switch(class)
				if("cancel")
					return

				if("Descansarore to default")
					O.vars[variable] = initial(O.vars[variable])

				if("text")
					O.vars[variable] = input("Enter new text:","Text",\
						O.vars[variable]) as text

				if("num")
					O.vars[variable] = input("Enter new number:","Num",\
						O.vars[variable]) as num

				if("type")
					O.vars[variable] = input("Enter type:","Type",O.vars[variable]) \
						in typesof(/obj,/mob,/area,/turf)

				if("reference")
					O.vars[variable] = input("Select reference:","Reference",\
						O.vars[variable]) as mob|obj|turf|area in world

				if("file")
					O.vars[variable] = input("Pick file:","File",O.vars[variable]) \
						as file

				if("icon")
					O.vars[variable] = input("Pick icon:","Icon",O.vars[variable]) \
						as icon
			var/savefile/x = new("logs/gm.txt")
			x << "[usr] editou a variavel [variable] de [O] para [O.vars[variable]]"

		Rename(mob/personagens/M as mob in world, ID as text)
			set category="GM"
			set name = "- GM Renomear"
			set desc="Mude o nome de alguem."
			M.name=ID
			var/savefile/x = new("logs/gm.txt")
			x << "[usr] renomeou [M] para [ID]"
		Ban(mob/M as mob in world)//this is a sumup of the codeabove
			set name="- GM XBan"
			set category="GM"
			BanGuy(M)
			alert("Você baniu [M]!","Ban")
			world << "<b>[M] foi banido por [usr]"
			del(M)
			var/savefile/x = new("logs/gm.txt")
			x << "[usr] baniu [M]"
		Onotice(msg as text)
			set category = "GM"
			set name="- GM Onotice"
			for(var/mob/personagens/M in world)
				if(M.GMlevel != 0)
					M <<"<font color = red>Onotice([usr]):<font color = white> [msg]"
		/*Criar()
			set category = "GM"
			set name="- GM Criar"
			var/meeb= input("O que você deseja criar?","Criar") in typesof(/mob,/obj)
			new meeb(locate(usr.x,usr.y-1,usr.z))*/
		Criar()
			set category = "GM"
			set name="- GM Criar"
			var/meeb= input("O que você deseja criar?","Criar") in typesof(/obj/itens)
			new meeb(locate(usr.x,usr.y-1,usr.z))
			var/savefile/x = new("logs/gm.txt")
			x << "[usr] criou [meeb]"
		CriarMob()
			set category = "GM"
			set name="- GM Criar Mob"
			var/savefile/x = new("logs/gm.txt")
			var/meeb= input("O que você deseja criar?","Criar mob") in typesof(/mob)
			x << "[usr] criou [meeb]"
			var/number = input("Quantos?","Criar mob") as num
			var/numberx = 1
			loop
			if(numberx < number)
				spawn(20)
					new meeb(locate(usr.x,usr.y-1,usr.z))
					numberx += 1
					goto loop
		Comecar_Musica(S as sound)
			set category = "GM"
			set name = "- GM Musica"
			world << sound(S,0)
			var/savefile/x = new("logs/gm.txt")
			x << "[usr] colocou a musica [S]"
		Parar_Musica()
			set category = "GM"
			set name = "- GM Parar Musica"
			world << sound(null)
			var/savefile/x = new("logs/gm.txt")
			x << "[usr] parou a musica"

		Investigar(var/mob/personagens/M in world)
			set category = "GM"
			set name = "- GM Investigar"
			usr.client.eye = M.client.eye
			var/savefile/x = new("logs/gm.txt")
			x << "[usr] investigou [M]"


		MCC(mob/personagens/M as mob in world)
			set category = "GM"
			set name = "- GM Mudar Cor do Cabelo"
			M.vermelho = input("Qual a tonicidade do vermelho que você quer em seu cabelo ? Preto; 0 0 0 - Branco; 255 255 255") as num
			M.azul = input("Qual a tonicidade do azul que você quer em seu cabelo ? Preto; 0 0 0 - Branco; 255 255 255") as num
			M.verde = input("Qual a tonicidade do verde que você quer em seu cabelo ? Preto; 0 0 0 - Branco; 255 255 255") as num

		SG(mob/personagens/M as mob in world)
			set category = "GM"
			set name = "- GM Screen Grande"
			M.client.view = 9
		SP(mob/personagens/M as mob in world)
			set category = "GM"
			set name = "- GM Screen Pequeno"
			M.client.view = 6
		GenninKonoha()
			set category = "GM"
			set name = "- GM Exame Gennin Konoha"
			new /mob/GenninNPC/Jounnin(locate(usr.x,usr.y-1,usr.z))
			var/savefile/x = new("logs/gm.txt")
			x << "[usr] fez exame gennin em konoha!"
		GenninSuna()
			set category = "GM"
			set name = "- GM Exame Gennin Suna"
			new /mob/GenninNPC/Jounnin(locate(usr.x,usr.y-1,usr.z))
			var/savefile/x = new("logs/gm.txt")
			x << "[usr] fez exame gennin em suna!"
		GenninNevoa()
			set category = "GM"
			set name = "- GM Exame Gennin Nevoa"
			new /mob/GenninNPC/Jounnin(locate(usr.x,usr.y-1,usr.z))
			var/savefile/x = new("logs/gm.txt")
			x << "[usr] fez exame gennin em Nevoa!"
		ColocarChunnin(var/mob/M as mob in world)
			set category = "GM"
			set name = "- Colocar Chunnin"
			world<<"<center><font color=#607B8B><b><font size='3'>[M] Agora é Chunnin!"
			M.ninja = "Chunnin"
			M.xp = 8
			M.contents += new /obj/itens/Chunnin
		ColocarJounnin(var/mob/M as mob in world)
			set category = "GM"
			set name = "- Colocar Jounnin"
			world<<"<center><font color=#607B8B><b><font size='3'>[M] Agora é Jounnin!"
			M.ninja = "Jounnin"
			M.xp = 11
			M.verbs += /mob/jounnin/verb/Zanzoken
			M.aprendeuZanzoken = 1

mob/Adminx/verb
	AddBan(key as text, ip as text, reason as text)
		set category = "GM"
		if(key)
			AddKeyBan(key, reason, ip)
		if(ip)
			AddIPBan(ip, reason, key)

	AddKeyBan(key as text, reason as text, linked_ip as text)
		set category = "GM"
		if(!key) return
		var/params[0]
		if(linked_ip) params["reason"] = linked_ip //the "reason" parameter is used becuse it is for internal information
		if(reason) params["desc"] = "You have been banned from [world.name]: [reason]" //"desc" is displayed to the user
		else params["desc"] = "You have been banned from [world.name]."

		world.SetConfig("APP/keyban", key, list2params(params))

	AddIPBan(ip as text, reason as text, linked_key as text)
		set category = "GM"
		if(!ip) return
		var/params[0]
		if(linked_key) params["reason"] = linked_key //the "reason" parameter is used becuse it is for internal information
		if(reason) params["desc"] = "You have been banned from [world.name]: [reason]" //"desc" is displayed to the user
		else params["desc"] = "You have been banned from [world.name]."

		world.SetConfig("APP/ipban", ip, list2params(params))

	RemoveBan(key as text, ip as text)
		set category = "GM"
		if(key)
			RemoveKeyBan(key)
		if(ip)
			RemoveIPBan(ip)

	RemoveKeyBan(key as text)
		set category = "GM"
		if(!key) return
		world.SetConfig("APP/keyban", key, null)
		if(world.GetConfig("keyban", key))
			world.SetConfig("HOME/keyban", key, null)
			world.log << "Warning: Had to remove [key] from HOME-level keyban list"
		if(world.GetConfig("keyban", key))
			world.SetConfig("USER/keyban", key, null)
			world.log << "Warning: Had to remove [key] from USER-level keyban list"
		if(world.GetConfig("keyban", key))
			world.SetConfig("SYSTEM/keyban", key, null)
			world.log << "Warning: Had to remove [key] from SYSTEM-level keyban list"

	RemoveIPBan(ip as text)
		set category = "GM"
		if(!ip) return
		world.SetConfig("APP/ipban", ip, null)
		if(world.GetConfig("ipban", ip))
			world.SetConfig("HOME/ipban", ip, null)
			world.log << "Warning: Had to remove [ip] from HOME-level ipban list"
		if(world.GetConfig("ipban", ip))
			world.SetConfig("USER/ipban", ip, null)
			world.log << "Warning: Had to remove [ip] from USER-level ipban list"
		if(world.GetConfig("ipban", ip))
			world.SetConfig("SYSTEM/ipban", ip, null)
			world.log << "Warning: Had to remove [ip] from SYSTEM-level ipban list"

	BannedKeyList()
		set category = "GM"
		var/keys = world.GetConfig("keyban")
		for(var/key in keys)
			var/params = world.GetConfig("keyban", key)
			var/params_list[] = params2list(params)
			if(params_list["reason"] == "pager ban") keys -= key
		return keys

	BannedIPList()
		set category = "GM"
		return world.GetConfig("ipban")

	BannedPairList()
		set category = "GM"
		var
			pairs[0]
			keys[] = BannedKeyList()
			ips[] = BannedIPList()
		for(var/ip in ips)
			var/params = world.GetConfig("ipban", ip)
			var/params_list[] = params2list(params)
			if(params_list["reason"] && (params_list["reason"] in keys))
				pairs[ip] = params_list["reason"]
		return pairs




mob/missao
	verb
		Aceitar_Missao()
			set category = "Missão"
			usr.x = 1
			usr.y = 1
			usr.z = 1
			usr.verbs -= /mob/missao/verb/Aceitar_Missao
			usr.verbs -= /mob/missao/verb/Rejeitar_Missao
		Rejeitar_Missao()
			set category = "Missão"
			usr.verbs -= /mob/missao/verb/Aceitar_Missao
			usr.verbs -= /mob/missao/verb/Rejeitar_Missao
mob/genjutsu
mob/GM
	verb
		ADM_Edit(obj/O as obj|mob|turf|area in world)
			set name = "- ADM Edit"
			set category = "GM"
			set desc="Editar"
			var/variable = input("Qual variavel?","Variavel") in O.vars
			var/default
			var/typeof = O.vars[variable]
			var/dir
			if(variable == "gm_lvl")
				usr << "Não se pode mudar o nivel de GM pelo editar!"
				usr << "Valor de gm_lvl de [O] : [O.vars[variable]]"
				return
			if(isnull(typeof))
				usr << "Unable to determine variable type."
			else if(isnum(typeof))
				usr << "Essa variavel contem um  <b>Numero</b>."
				default = "num"
				dir = 1

			else if(istext(typeof))
				usr << "Essa variavel contem um <b>Texto</b>."
				default = "text"

			else if(isloc(typeof))
				usr << "Variable appears to be <b>REFERENCE</b>."
				default = "reference"

			else if(isicon(typeof))
				usr << "Essa variavel contem um <b>Icone</b>."
				typeof = "\icon[typeof]"
				default = "icon"

			else if(istype(typeof,/atom) || istype(typeof,/datum))
				usr << "Variable appears to be <b>TYPE</b>."
				default = "type"

			else if(istype(typeof,/list))
				usr << "Essa variavel tem uma <b>lista(overlays, underlays)</b>."
				default = "cancel"

			else if(istype(typeof,/client))
				usr << "Variable appears to be <b>CLIENT</b>."
				default = "cancel"

			else
				usr << "Variable appears to be <b>FILE</b>."
				default = "file"

			usr << "Variable contains: [typeof]"
			if(dir)
				switch(typeof)
					if(1)
						dir = "NORTH"
					if(2)
						dir = "SOUTH"
					if(4)
						dir = "EAST"
					if(8)
						dir = "WEST"
					if(5)
						dir = "NORTHEAST"
					if(6)
						dir = "SOUTHEAST"
					if(9)
						dir = "NORTHWEST"
					if(10)
						dir = "SOUTHWEST"
					else
						dir = null
				if(dir)
					usr << "If a direction, direction is: [dir]"
			var/class = input("What kind of variable?","Variable Type",default) in list("text",
				"num","type","reference","icon","file","restore to default","cancel")

			switch(class)
				if("cancel")
					return

				if("restore to default")
					O.vars[variable] = initial(O.vars[variable])

				if("text")
					O.vars[variable] = input("Enter new text:","Text",\
						O.vars[variable]) as text

				if("num")
					O.vars[variable] = input("Enter new number:","Num",\
						O.vars[variable]) as num

				if("type")
					O.vars[variable] = input("Enter type:","Type",O.vars[variable]) \
						in typesof(/obj,/mob,/area,/turf)

				if("reference")
					O.vars[variable] = input("Select reference:","Reference",\
						O.vars[variable]) as mob|obj|turf|area in world

				if("file")
					O.vars[variable] = input("Pick file:","File",O.vars[variable]) \
						as file

				if("icon")
					O.vars[variable] = input("Pick icon:","Icon",O.vars[variable]) \
						as icon

	//		var/savefile/x = new("logs/gm.txt")
		//	x << "[usr] editou a variavel [varible] de [O] para [O.vars[variable]"
		ADM_Create(O as null|anything in typesof(/obj,/mob))
			set category = "GM";
			set name="- ADM Criar"
			set category = "GM"
			if(!O)return; new O(usr.loc);
			view() << ""
			var/savefile/x = new("logs/gm.txt")
			x << "[usr] criou [O]"
			return
		GM_TELEPORT(mob/M as mob in world)
			set name = "- GM Teleport"
			set category = "GM"
			usr.x = M.x
			usr.y = M.y-1
			usr.z = M.z
			usr.client.eye = usr.loc
			return
		GM_WARP(mob/M as mob in world)
			set category = "GM"
			set name = "- GM Warp"
			M.x = usr.x
			M.y = usr.y-1
			M.z = usr.z
			M.client.eye = M.loc
			return
		GM_Renomear(mob/M as mob in world, TXT as text)
			set name = "- GM Renomear"
			set category = "GM"
			usr<<"Você renomeou [M] para [TXT]."
			M.name = TXT
			return
		GM_Kick(mob/M as mob in world)
			set name = "- GM Kick"
			set category = "GM"
			if(M.key == "Hunter" || M.key == "other" || M.key == "other2")
				usr<<"Você não pode bootar ele!"
				return
			else
				world<<"[M.name] foi kickado por [usr]!"
				del(M)
				return
		GM_Reboot()
			set name = "- GM Reboot"
			set category = "GM"
			if(alert("Você tem certeza?","","Sim","Não") == "Sim")
				world<<"REBOOT EM 30 SEGUNDOS!"
				sleep(150)
				world<<"REBOOT EM 5 SEGUNDOS!"
				sleep(50)
				world.Reboot()
		GM_Fechar_Server()
			set name = "- ADM Fechar Server"
			set category = "GM"
			if(alert("Você tem certeza?","","Sim","Não") == "Sim")
				world<<"Jogo será fechado em 30 segundos!"
				sleep(150)
				world<<"Jogo será fechado em 5 segundos!"
				sleep(50)
				del(world)
		GM_Anuncio(msg as text)
			set name = "- ADM Anunciar"
			set category = "GM"
			world << "<font color=#607B8B><center>--------------------------\
			------------------------------\
			<b><font color=#607B8B><center>Anuncio:</b><font color=#607B8B><center>[msg]<br><br>\
			<font color=#607B8B>by ADM [usr]<center><b>--------------------------\
			------------------------------"
		GM_Add_Overlay(mob/M as mob in world, I as icon)
			set name = "- GM Adicionar Overlay"
			set category = "GM"
			M.overlays += I
		GM_Add_Underlay(mob/M as mob in world, I as icon)
			set name = "- GM Adicionar Underlay"
			set category = "GM"
			M.underlays += I
		GM_Fix_Overlays(mob/M in world)
			set name = "- GM Deletar Overlays"
			set category = "GM"
			switch(alert("Você quer remover overlays de [M]?","Remover Overlays","Sim","Não"))
				if("Sim")
					M.overlays -= M.overlays
				else
					return
		GM_Fix_Underlays(mob/M in world)
			set name = "- GM Deletar Underlays"
			set category = "GM"
			switch(alert("Você quer tirar as underlays de [M]","Remover underlays","Sim","Não"))
				if("Sim")
					M.underlays -= M.underlays
		ADM_Dar_GM(mob/M as mob in world)
			set name = "- ADM Dar GM"
			set category = "GM"
			switch(input("Dar GM a [M]") in list ("GM 1","GM 2","GM 3","Admin1","Admin2"))
				if("GM 1")
					switch(alert("Você quer dar GM nivel 1 a [M]?","Dar GM","Sim","Não"))
						if("Sim")
							M.gm_lvl = 1
						else
							return
				if("GM 2")
					switch(alert("Você quer dar GM nivel 2 a [M]?","Dar GM","Sim","Não"))
						if("Sim")
							M.gm_lvl = 2
						else
							return
				if("GM 3")
					switch(alert("Você quer dar GM nivel 3 a [M]?","Dar GM","Sim","Não"))
						if("Sim")
							M.gm_lvl = 3
						else
							return
				if("Admin")
					switch(alert("Você quer dar GM nivel 4 a [M]?","Dar GM","Sim","Não"))
						if("Sim")
							M.gm_lvl = 4
						else
							return
				if("Admin2")
					switch(alert("Você quer dar GM nivel 5 a [M]?","dar GM","Sim","Não"))
						if("Sim")
							M.gm_lvl = 5
							M.verbs += /mob/GM/verb/ADM_Edit
							M.verbs += /mob/GM/verb/ADM_Create
							M.verbs += /mob/GM/verb/GM_WARP
							M.verbs += /mob/ban/verb/Ban
							M.verbs += /mob/ban/verb/UnBan
							M.verbs += /mob/GM/verb/GM_TELEPORT
							M.verbs += /mob/GM/verb/GM_Renomear
							M.verbs += /mob/GM/verb/GM_Kick
							M.verbs += /mob/GM/verb/GM_Reboot
							M.verbs += /mob/GM/verb/GM_Fechar_Server
							M.verbs += /mob/GM/verb/GM_Add_Overlay
							M.verbs += /mob/GM/verb/GM_Add_Underlay
							M.verbs += /mob/GM/verb/GM_Fix_Overlays
							M.verbs += /mob/GM/verb/GM_Fix_Underlays
							M.verbs += /mob/GM/verb/ADM_Dar_GM
							M.verbs += /mob/GM/verb/GM_Chamar_Todos
							M.verbs += /mob/GM/verb/GM_Mute
							M.verbs += /mob/GM/verb/GM_Mute_All
							M.verbs += /mob/GM/verb/GM_Desmute_All
							M.verbs += /mob/GM/verb/GM_Desmute
							M.verbs += /mob/GM/verb/GM_Bloquear_Movimento
							M.verbs += /mob/GM/verb/GM_Bloquear_Movimentos_De_Todos
							M.verbs += /mob/GM/verb/GM_Desbloquear_Movimentos
							M.verbs += /mob/GM/verb/GM_Desbloquear_Movimentos_de_Todos
							M.verbs += /mob/GM/verb/ADM_Tirar_GM
							M.verbs += /mob/GM/verb/GM_ver_clones
							M.verbs += /mob/GM/verb/GM_Especial_Who
							M.verbs += /mob/GM/verb/GM_Invocar_Missao_Gennin
							M.verbs += /mob/GM/verb/GM_Invocar_Missao_Chounnin
							M.verbs += /mob/GM/verb/GM_Espiar
							M.verbs += /mob/GM/verb/GM_Copiar
							M.verbs += /mob/GM/verb/GM_Criar_Roupa
							M.verbs += /mob/GM/verb/GM_Trocar_Icon
							M.verbs += /mob/GM/verb/GM_Teleport_Cords
							M.verbs += /mob/GM/verb/GM_Localizacao
							M.verbs += /mob/GM/verb/GM_Prender
							M.verbs += /mob/GM/verb/GM_Anuncio

		GM_Chamar_Todos()
			set name = "- GM Chamar todos"
			set category = "GM"
			for(var/mob/personagens/m as mob in world)
				if(m.client)
					m.x = usr.x
					m.y = usr.y-1
					m.z = usr.z
					continue
				else
					continue
		GM_Mute_All()
			set name = "- GM Mutar Todos"
			set category = "GM"
			for(var/mob/personagens/M as mob in world)
				if(M.client)
					if(M.gm_lvl < 1)
						M.speak = 2 //2 eh o mute de GM
						world<<"[usr] mutou todos!"
						continue
					else
						continue
				else
					continue
		GM_Mute(var/mob/M as mob in world)
			set name = "- GM Mutar"
			set category = "GM"
			if(M.gm_lvl < 1)
				M.speak = 2
				world<<"[usr] mutou [M]!"
			else
				usr<<"Você não pode mutar GMs"
		GM_Desmute(var/mob/M as mob in world)
			set name = "- GM Desmutar"
			set category = "GM"
			if(M.speak == 2)
				M.speak = 0
				world<<"[usr] desmutou [M]"
			else
				M.speak = 0
		GM_Desmute_All()
			set name = "- GM Desmutar Todos"
			set category = "GM"
			for(var/mob/personagens/M as mob in world)
				if(M.client)
					if(M.speak == 2)
						M.speak = 0
						world<<"[usr] desmutou todos!"
						continue
					else
						continue
				else
					continue

		GM_Bloquear_Movimento(var/mob/M as mob in world)
			set name = "- GM Travar Movimento"
			set category = "GM"
			if(M.gm_lvl < 1)
				M.move = 2
				world<<"[M] teve seus movimentos travados por [usr]!"
				return
			else
				usr<<"Você não pode bloquear movimento de GM's!"
				return
		GM_Bloquear_Movimentos_De_Todos()
			set name = "- GM Travar Movimento de todos"
			set category = "GM"
			for(var/mob/personagens/M as mob in world)
				if(M.client)
					if(M.gm_lvl < 1)
						M.move = 2 //2 eh o bloqueado por GM
						world<<"[usr] bloqueou o movimento  de todos!"
						continue
					else
						continue
				else
					continue
		GM_Desbloquear_Movimentos(var/mob/M as mob in world)
			set name = "- GM Destravar Movimento"
			set category = "GM"
			if(M.move == 2)
				M.move = 1
				world<<"[usr] destravou os movimentos de [M]!"
				return
			else
				usr<<"Ele não está com os movimentos bloqueados!"
				return
		GM_Desbloquear_Movimentos_de_Todos()
			set name = "- GM Destravar Movimento de Todos"
			set category = "GM"
			for(var/mob/personagens/M as mob in world)
				if(M.client)
					if(M.move == 2)
						M.move = 1
						world<<"[usr] destravou o movimento de todos!"
						continue
					else
						continue
				else
					continue
		ADM_Tirar_GM(var/mob/M as mob in world)
			set name = "- ADM Tirar GM"
			set category = "GM"
			if(M.gm_lvl > 1)
				if(M.gm_lvl < 4)
					M.gm_lvl = 0
					del(src)
				else
					usr<<"Você não pode tirar GM de um ADMIN!"
			else
				usr<<"Ele não é GM!"

		GM_ver_clones()
			set name = "- GM Procura clones"
			set category = "GM"

			var/Found[0]
			for(var/mob/M in world)
				if(Found.Find(M))continue
				if(M.client)
					for(var/mob/M2 in world)
						if(!M2.client)continue
						if(!M2)continue
						if(M == M2)continue
						if(M.client.address == M2.client.address)
							Found += M
							Found += M2
							usr << "[M.name] - Key: [M.key] - IP: [M.client.address]."
							usr << "[M2.name] - Key: [M2.key] - IP: [M2.client.address]."
		GM_Especial_Who()
			set name = "- GM Especial Who"
			set category = "GM"
			for(var/mob/personagens/M as mob in world)
				if(M.client)
					usr<<"[M.name] - key: [M.key] - IP: [M.client.address]"
					continue
				else
					continue
		GM_Invocar_Missao_Gennin()
			set name = "- ADM Missão Gennin"
			set category = "GM"
			for(var/mob/personagens/M in world)
				if(M.client)
					if(M.ninja == "Gennin")
						usr.verbs += /mob/missao/verb/Aceitar_Missao
						usr.verbs += /mob/missao/verb/Rejeitar_Missao
						spawn(600)
							usr.verbs -= /mob/missao/verb/Aceitar_Missao
							usr.verbs -= /mob/missao/verb/Rejeitar_Missao
							continue
		GM_Invocar_Missao_Chounnin()
			set name = "- ADM Missão Chounnin"
			set category = "GM"
			for(var/mob/personagens/M in world)
				if(M.client)
					if(M.ninja == "Chunnin")
						usr.verbs += /mob/missao/verb/Aceitar_Missao
						usr.verbs += /mob/missao/verb/Rejeitar_Missao
						spawn(600)
							usr.verbs -= /mob/missao/verb/Aceitar_Missao
							usr.verbs -= /mob/missao/verb/Rejeitar_Missao
		GM_Espiar(mob/M as mob in world)
			set category = "GM"
			set name = "- GM Espiar"
			if(M == usr)
				usr.client:perspective = MOB_PERSPECTIVE
			else
				usr.client:perspective = EYE_PERSPECTIVE
			usr.client:eye = M
		GM_Copiar(mob/M as mob in world , mob/M2 as mob in world)
			set name = "- ADM Copiar Variavel"
			set category = "GM"
			var/variavel = input("Qual variavel?","Variavel") in M.vars
			if(variavel == "gm_lvl")
				usr<<"Não se pode copiar o gm_lvl!"
				return
			else
				switch(alert("Você deseja passar o valor da variavel [variavel] de [M] para [M2]?","[M] [variavel] [M2]","Sim","Não"))
					if("Sim")
						usr<<"Pronto!"
						M2.vars[variavel] = M.vars[variavel]
					else
						return
		GM_Trocar_Icon(mob/M as mob in world, I as icon)
			set name = "- GM Trocar Icon"
			set category = "GM"
			M.icon = I
		GM_Criar_Roupa(I as icon)
			set name = "- ADM Criar Roupa"
			set category = "GM"
			var/T = new /obj/Teste(locate(usr.x,usr.y-1,usr.z))
			T:name = input("Nome da roupa?")
			T:icon = I
		GM_Prender(var/mob/M as mob in world)
			set name = "- GM Prender Jutsus"
			set category = "GM"
			if(M.antiflood == 1)
				M.antiflood = 0
				return
			M.antiflood = 1
		GM_Teleport_Cords()
			set name = "- GM Teleporte Coordenadas"
			set category = "GM"
			usr.x = input(src, "Qual o numero de X?", "Teleport", "") as num
			usr.y = input(src, "Qual o numero de Y?", "Teleport", "") as num
			usr.z = input(src, "Qual o numero de Z?", "Teleport", "") as num
			usr.loc = locate(usr.x,usr.y,usr.z)
			usr.Move(locate(usr.loc))
			usr.client.eye = usr.loc
			var/savefile/x = new("logs/gm.txt")
			x << "[usr] se teletrasportou para [usr.loc]"
		GM_Localizacao(var/mob/M as mob in world)
			set name = "- GM Localizar"
			set category = "GM"
			usr<<"Localização de [M]: [M.x],[M.y],[M.z]"
		ADM_Controle(var/mob/personagens/humano/M as mob in world)
			set name = "- Dar nivel de Controle"
			set category = "GM"
			M.ControleExp = (M.ControleExpMax + 1)
			M.LevelUp()
		ADM_Forca(var/mob/personagens/humano/M as mob in world)
			set name = "- Dar nivel de Forca"
			set category = "GM"
			M.ControleExp = (M.ControleExpMax + 1)
			M.LevelUp()
		ADM_Folego(var/mob/personagens/humano/M as mob in world)
			set name = "- Dar nivel de Folego"
			set category = "GM"
			M.ControleExp = (M.ControleExpMax + 1)
			M.LevelUp()
		ADM_Inteligencia(var/mob/personagens/humano/M as mob in world)
			set name = "- Dar nivel de Inteligencia"
			set category = "GM"
			M.ControleExp = (M.ControleExpMax + 1)
			M.LevelUp()
		ADM_Chakra(var/mob/personagens/humano/M as mob in world)
			set name = "- Dar nivel de Chakra"
			set category = "GM"
			M.ControleExp = (M.ControleExpMax + 1)
			M.LevelUp()
		ADM_Velocidade(var/mob/personagens/humano/M as mob in world)
			set name = "- Dar nivel de Chakra"
			set category = "GM"
			M.ControleExp = (M.ControleExpMax + 1)
			M.LevelUp()
		ADM_CriarPergaminho(texto as text)
			set name = "- Criar Pergaminho"
			set category = "GM"
			var/obj/M = new /obj/itens/Pergaminho(locate(usr.x,usr.y,usr.z))
			M.name = texto
		ADM_add_Chunnin(var/mob/M as mob in world)
			set name = "- Add chunnin"
			set category = "GM"
			M.ControleNvl = 200
			M.ForcaNvl = 200
			M.VelocidadeNvl = 200
			M.InteligenciaNvl = 200
			M.ChakraNvl = 200
			M.FolegoNvl = 200

			M.ControlePontos = 250
			M.ForcaPontos = 250
			M.VelocidadePontos = 250
			M.InteligenciaPontos = 250
			M.ChakraPontos = 250
			M.FolegoPontos = 250

			M.ControlePontosS = 250
			M.ForcaPontosS = 250
			M.VelocidadePontosS = 250
			M.InteligenciaPontosS = 250
			M.ChakraPontosS = 250
			M.FolegoPontosS = 250

			M.ControleExp = 0
			M.ForcaExp = 0
			M.VelocidadeExp = 0
			M.InteligenciaExp = 0
			M.ChakraExp = 0
			M.FolegoExp = 0

			M.ControleExpMax = (200 * 50)
			M.ForcaExpMax = (200 * 50)
			M.VelocidadeExpMax = (200 * 50)
			M.InteligenciaExpMax = (200 * 50)
			M.ChakraExpMax = (200 * 50)
			M.FolegoExpMax = (200 * 50)
			M.hp = 350
			M.hpmax = 350
			M.chakra = 250
			M.chakramax = 250
			M.stamina = 200
			M.maxstamina = 200
		ADM_add_Chunnin1(var/mob/M as mob in world)
			set name = "- Add chunnin1"
			set category = "GM"
			M.ControleNvl = 300
			M.ForcaNvl = 300
			M.VelocidadeNvl = 300
			M.InteligenciaNvl = 300
			M.ChakraNvl = 300
			M.FolegoNvl = 300

			M.ControlePontos = 350
			M.ForcaPontos = 350
			M.VelocidadePontos = 350
			M.InteligenciaPontos = 350
			M.ChakraPontos = 350
			M.FolegoPontos = 350

			M.ControlePontosS = 350
			M.ForcaPontosS = 350
			M.VelocidadePontosS = 350
			M.InteligenciaPontosS = 350
			M.ChakraPontosS = 350
			M.FolegoPontosS = 350

			M.ControleExp = 0
			M.ForcaExp = 0
			M.VelocidadeExp = 0
			M.InteligenciaExp = 0
			M.ChakraExp = 0
			M.FolegoExp = 0

			M.ControleExpMax = (300 * 50)
			M.ForcaExpMax = (300 * 50)
			M.VelocidadeExpMax = (300 * 50)
			M.InteligenciaExpMax = (300 * 50)
			M.ChakraExpMax = (300 * 50)
			M.FolegoExpMax = (300 * 50)
			M.hp = 450
			M.hpmax = 450
			M.chakra = 350
			M.chakramax = 350
			M.stamina = 300
			M.maxstamina = 300
		ADM_add_Jounnin(var/mob/M as mob in world)
			set name = "- Add Jounnin"
			set category = "GM"
			M.ControleNvl = 400
			M.ForcaNvl = 400
			M.VelocidadeNvl = 400
			M.InteligenciaNvl = 400
			M.ChakraNvl = 400
			M.FolegoNvl = 400

			M.ControlePontos = 450
			M.ForcaPontos = 450
			M.VelocidadePontos = 450
			M.InteligenciaPontos = 450
			M.ChakraPontos = 450
			M.FolegoPontos = 450

			M.ControlePontosS = 450
			M.ForcaPontosS = 450
			M.VelocidadePontosS = 450
			M.InteligenciaPontosS = 450
			M.ChakraPontosS = 450
			M.FolegoPontosS = 450

			M.ControleExp = 0
			M.ForcaExp = 0
			M.VelocidadeExp = 0
			M.InteligenciaExp = 0
			M.ChakraExp = 0
			M.FolegoExp = 0

			M.ControleExpMax = (450 * 50)
			M.ForcaExpMax = (450 * 50)
			M.VelocidadeExpMax = (450 * 50)
			M.InteligenciaExpMax = (450 * 50)
			M.ChakraExpMax = (450 * 50)
			M.FolegoExpMax = (450 * 50)
			M.hp = 550
			M.hpmax = 550
			M.chakra = 450
			M.chakramax = 450
			M.stamina = 400
			M.maxstamina = 400
		ADM_add_Jounnin1(var/mob/M as mob in world)
			set name = "- Add Jounnin1"
			set category = "GM"
			M.ControleNvl = 500
			M.ForcaNvl = 500
			M.VelocidadeNvl = 500
			M.InteligenciaNvl = 500
			M.ChakraNvl = 500
			M.FolegoNvl = 500

			M.ControlePontos = 550
			M.ForcaPontos = 550
			M.VelocidadePontos = 550
			M.InteligenciaPontos = 550
			M.ChakraPontos = 550
			M.FolegoPontos = 550

			M.ControlePontosS = 550
			M.ForcaPontosS = 550
			M.VelocidadePontosS = 550
			M.InteligenciaPontosS = 550
			M.ChakraPontosS = 550
			M.FolegoPontosS = 550

			M.ControleExp = 0
			M.ForcaExp = 0
			M.VelocidadeExp = 0
			M.InteligenciaExp = 0
			M.ChakraExp = 0
			M.FolegoExp = 0

			M.ControleExpMax = (500 * 50)
			M.ForcaExpMax = (500 * 50)
			M.VelocidadeExpMax = (500 * 50)
			M.InteligenciaExpMax = (500 * 50)
			M.ChakraExpMax = (500 * 50)
			M.FolegoExpMax = (500 * 50)
			M.hp = 650
			M.hpmax = 650
			M.chakra = 550
			M.chakramax = 550
			M.stamina = 500
			M.maxstamina = 500
		ADM_add_Hokage(var/mob/M as mob in world)
			set name = "- Add Hokage"
			set category = "GM"
			M.ControleNvl = 800
			M.ForcaNvl = 800
			M.VelocidadeNvl = 800
			M.InteligenciaNvl = 800
			M.ChakraNvl = 800
			M.FolegoNvl = 800

			M.ControlePontos = 850
			M.ForcaPontos = 850
			M.VelocidadePontos = 850
			M.InteligenciaPontos = 850
			M.ChakraPontos = 850
			M.FolegoPontos = 850

			M.ControlePontosS = 850
			M.ForcaPontosS = 850
			M.VelocidadePontosS = 850
			M.InteligenciaPontosS = 850
			M.ChakraPontosS = 850
			M.FolegoPontosS = 850

			M.ControleExp = 0
			M.ForcaExp = 0
			M.VelocidadeExp = 0
			M.InteligenciaExp = 0
			M.ChakraExp = 0
			M.FolegoExp = 0

			M.ControleExpMax = (800 * 50)
			M.ForcaExpMax = (800 * 50)
			M.VelocidadeExpMax = (800 * 50)
			M.InteligenciaExpMax = (800 * 50)
			M.ChakraExpMax = (800 * 50)
			M.FolegoExpMax = (800 * 50)
			M.hp = 20000
			M.hpmax = 20000
			M.chakra = 5000
			M.chakramax = 5000
			M.stamina = 5000
			M.maxstamina = 5000
		Gm_Dar_Missao(mob/personagens/M in world)
			set category = "GM"
			set name = "- GM Dar Missao"
			switch(input("Qual nivel?", "Missao", text) in list ("Rank D", "Rank C", "Rank B"))
				if("Rank D")
					M.dinheiro += 50
					var/randx = rand(1,7)
					if(randx == 1)
						M.ControleExp = M.ControleExpMax + 1
						M.LevelUp()
						M.ControleExp = M.ControleExpMax + 1
						M.LevelUp()
					if(randx == 2)
						M.ForcaExp = M.ForcaExpMax + 1
						M.LevelUp()
						M.ForcaExp = M.ForcaExpMax + 1
						M.LevelUp()
					if(randx == 3)
						M.FolegoExp = M.FolegoExpMax + 1
						M.LevelUp()
						M.FolegoExp = M.FolegoExpMax + 1
						M.LevelUp()
					if(randx == 4)
						M.InteligenciaExp = M.InteligenciaExpMax + 1
						M.LevelUp()
						M.InteligenciaExp = M.InteligenciaExpMax + 1
						M.LevelUp()
					if(randx == 5)
						M.ChakraExp = M.ChakraExpMax + 1
						M.LevelUp()
						M.ChakraExp = M.ChakraExpMax + 1
						M.LevelUp()
					if(randx == 6)
						M.VelocidadeExp = M.VelocidadeExpMax + 1
						M.LevelUp()
						M.VelocidadeExp = M.VelocidadeExpMax + 1
						M.LevelUp()
					if(randx == 7)
						M.dinheiro += 20
				if("Rank C")
					M.dinheiro += 100
					var/randx = rand(1,7)
					if(randx == 1)
						M.ControleExp = M.ControleExpMax + 1
						M.LevelUp()
						M.ControleExp = M.ControleExpMax + 1
						M.LevelUp()
						M.ControleExp = M.ControleExpMax + 1
						M.LevelUp()
						M.ControleExp = M.ControleExpMax + 1
						M.LevelUp()
					if(randx == 2)
						M.ForcaExp = M.ForcaExpMax + 1
						M.LevelUp()
						M.ForcaExp = M.ForcaExpMax + 1
						M.LevelUp()
						M.ForcaExp = M.ForcaExpMax + 1
						M.LevelUp()
						M.ForcaExp = M.ForcaExpMax + 1
						M.LevelUp()
					if(randx == 3)
						M.FolegoExp = M.FolegoExpMax + 1
						M.LevelUp()
						M.FolegoExp = M.FolegoExpMax + 1
						M.LevelUp()
						M.FolegoExp = M.FolegoExpMax + 1
						M.LevelUp()
						M.FolegoExp = M.FolegoExpMax + 1
						M.LevelUp()
					if(randx == 4)
						M.InteligenciaExp = M.InteligenciaExpMax + 1
						M.LevelUp()
						M.InteligenciaExp = M.InteligenciaExpMax + 1
						M.LevelUp()
						M.InteligenciaExp = M.InteligenciaExpMax + 1
						M.LevelUp()
						M.InteligenciaExp = M.InteligenciaExpMax + 1
						M.LevelUp()
					if(randx == 5)
						M.ChakraExp = M.ChakraExpMax + 1
						M.LevelUp()
						M.ChakraExp = M.ChakraExpMax + 1
						M.LevelUp()
						M.ChakraExp = M.ChakraExpMax + 1
						M.LevelUp()
						M.ChakraExp = M.ChakraExpMax + 1
						M.LevelUp()
					if(randx == 6)
						M.VelocidadeExp = M.VelocidadeExpMax + 1
						M.LevelUp()
						M.VelocidadeExp = M.VelocidadeExpMax + 1
						M.LevelUp()
						M.VelocidadeExp = M.VelocidadeExpMax + 1
						M.LevelUp()
						M.VelocidadeExp = M.VelocidadeExpMax + 1
						M.LevelUp()
					if(randx == 7)
						M.dinheiro += 40
				if("Rank B")
					M.dinheiro += 150
					var/randx = rand(1,7)
					if(randx == 1)
						M.ControleExp = M.ControleExpMax + 1
						M.LevelUp()
						M.ControleExp = M.ControleExpMax + 1
						M.LevelUp()
						M.ControleExp = M.ControleExpMax + 1
						M.LevelUp()
						M.ControleExp = M.ControleExpMax + 1
						M.LevelUp()
						M.ControleExp = M.ControleExpMax + 1
						M.LevelUp()
						M.ControleExp = M.ControleExpMax + 1
						M.LevelUp()
					if(randx == 2)
						M.ForcaExp = M.ForcaExpMax + 1
						M.LevelUp()
						M.ForcaExp = M.ForcaExpMax + 1
						M.LevelUp()
						M.ForcaExp = M.ForcaExpMax + 1
						M.LevelUp()
						M.ForcaExp = M.ForcaExpMax + 1
						M.LevelUp()
						M.ForcaExp = M.ForcaExpMax + 1
						M.LevelUp()
						M.ForcaExp = M.ForcaExpMax + 1
						M.LevelUp()
					if(randx == 3)
						M.FolegoExp = M.FolegoExpMax + 1
						M.LevelUp()
						M.FolegoExp = M.FolegoExpMax + 1
						M.LevelUp()
						M.FolegoExp = M.FolegoExpMax + 1
						M.LevelUp()
						M.FolegoExp = M.FolegoExpMax + 1
						M.LevelUp()
						M.FolegoExp = M.FolegoExpMax + 1
						M.LevelUp()
						M.FolegoExp = M.FolegoExpMax + 1
						M.LevelUp()
					if(randx == 4)
						M.InteligenciaExp = M.InteligenciaExpMax + 1
						M.LevelUp()
						M.InteligenciaExp = M.InteligenciaExpMax + 1
						M.LevelUp()
						M.InteligenciaExp = M.InteligenciaExpMax + 1
						M.LevelUp()
						M.InteligenciaExp = M.InteligenciaExpMax + 1
						M.LevelUp()
						M.InteligenciaExp = M.InteligenciaExpMax + 1
						M.LevelUp()
						M.InteligenciaExp = M.InteligenciaExpMax + 1
						M.LevelUp()
					if(randx == 5)
						M.ChakraExp = M.ChakraExpMax + 1
						M.LevelUp()
						M.ChakraExp = M.ChakraExpMax + 1
						M.LevelUp()
						M.ChakraExp = M.ChakraExpMax + 1
						M.LevelUp()
						M.ChakraExp = M.ChakraExpMax + 1
						M.LevelUp()
						M.ChakraExp = M.ChakraExpMax + 1
						M.LevelUp()
						M.ChakraExp = M.ChakraExpMax + 1
						M.LevelUp()
					if(randx == 6)
						M.VelocidadeExp = M.VelocidadeExpMax + 1
						M.LevelUp()
						M.VelocidadeExp = M.VelocidadeExpMax + 1
						M.LevelUp()
						M.VelocidadeExp = M.VelocidadeExpMax + 1
						M.LevelUp()
						M.VelocidadeExp = M.VelocidadeExpMax + 1
						M.LevelUp()
						M.VelocidadeExp = M.VelocidadeExpMax + 1
						M.LevelUp()
						M.VelocidadeExp = M.VelocidadeExpMax + 1
						M.LevelUp()
					if(randx == 7)
						M.dinheiro += 60

obj/Teste
mob/ban
	Login()
		..()
		if(ban.Find(src.client.address))//Searches the ban list, then matches it to the persons client
			src << "Você está banido =D"//If found, tells them there banned.
			del src//boots them.
	verb
		UnBan()
			set category = "GM"
			set name = "- ADM Desbanir"
			var/check_letter=1
			banlist+="Cancel"//Adds Cancel to the ban list.
			var/T=input("Which address would you like to unban?")in banlist//Asks which person they wish to Unban
			if(T=="Cancel"){return}//If they select cancel, stop it there.
			world<<"[usr] Un Ip / Key ban [T] from the save file!"//Tells the world that [person] was unbanned.
			var/banip//Defines banip var
			start://start, used for goto
			if(copytext(T,check_letter,check_letter+1)=="-")//checks if the person was banned
				goto unban//sends the person to the "unban" section
			else//else statment =P
				banip+=copytext(T,check_letter,check_letter+1)//checks if "T" is alright
				check_letter+=1//adds one to check_letter
				goto start//sends the person back to start:
			unban://unban, used for goto unban
			ban.Remove(banip)//removed the person from the banlist
			usr<<"Unban."//tells the person they've been unbanned.
		Ban(mob/M in world)
			set name = "- ADM Banir"
			set category = "GM"
			var/list/peoples//defines peoples as a list
			if(M.client)//if the persons client ain't null
				peoples+=M//adds the person to the peoples list
			ban+=M.client.address//adds the persons client to the ban list
			M<<"Você foi banido."//tells the person they have been banned
			world<<"[usr] Ip / Key ban [M]!"//tells the world the person was banned
			banlist+="[M.client.address]-[M.key]"//adds the persons name and key to the banlist
			del M//deleted the person
var/list{ban=list();banlist=list()}//Vars used for the code.