mob/var
	aprendeuKonohaNoSepuu
	aprendeuLotusSecundario
	aprendeuAbrirPortao
	aprendeuKonohaNoRepuu
	aprendeuCombo1
	aprendeuCombo2
	aprendeuChiyute1
	aprendeuChiyute2
	aprendeuChiyute3
	aprendeuChakranoMesu
	aprendeuShousen
	aprendeuDekopin
	aprendeuChuusuuseiBiribiri
mob/NPCClan
	Kiosti
		name = "Kiosti"
		icon = 'medico.dmi'
		icon_state = ""
		DblClick()
			set src in oview(2)
			if(usr.clan != "Medico")
				return
			var/Ninjustu = ((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos))
			if(usr.aprendeuChiyute1 == 0)
				if(Ninjustu < 100)
					usr << "Você é fraco!"
					return
				usr.aprendeuChiyute1 = 1
				usr.verbs += /mob/Medicos/verb/Chiyute1
				usr << "Você aprendeu o primeiro Nivel de Chiyute!"
				return
			if(usr.aprendeuChiyute2 == 0)
				if(Ninjustu < 150)
					usr << "Você é fraco!"
					return
				usr.aprendeuChiyute2 = 1
				usr.verbs += /mob/Medicos/verb/Chiyute2
				usr << "Você aprendeu o segundo Nivel de Chiyute!"
				return
			if(usr.aprendeuChiyute3 == 0)
				if(Ninjustu < 200)
					usr << "Você é fraco!"
					return
				usr.aprendeuChiyute3 = 1
				usr.verbs += /mob/Medicos/verb/Chiyute3
				usr << "Você aprendeu o Terceiro Nivel de Chiyute!"
				return
			if(usr.aprendeuShousen == 0)
				if(Ninjustu < 250)
					usr << "Você é fraco!"
					return
				usr.aprendeuShousen = 1
				usr.verbs += /mob/Medicos/verb/Shousen
				usr << "Você aprendeu o Shousen!"
				return
			if(usr.aprendeuChakranoMesu == 0)
				if(Ninjustu < 300)
					usr << "Você é fraco!"
					return
				usr.aprendeuChakranoMesu = 1
				usr.verbs += /mob/Medicos/verb/ChakranoMesu
				usr << "Você aprendeu Chakra no Mesu!"
				return
			if(usr.aprendeuShousen2 == 0)
				if(Ninjustu < 550)
					usr << "Você é fraco!"
					return
				usr.aprendeuShousen2 = 1
				usr.verbs += /mob/Medicos/verb/Shousen2
				usr << "Você aprendeu o Shousen2!"
				return
			if(usr.aprendeuChakranoMesu2 == 0)
				if(Ninjustu < 700)
					usr << "Você é fraco!"
					return
				usr.aprendeuChakranoMesu2 = 1
				usr.verbs += /mob/Medicos/verb/ChakranoMesu2
				usr << "Você aprendeu Chakra no Mesu2!"
				return
			if(usr.aprendeuChuusuuseiBiribiri == 0)
				if(Ninjustu < 1000)
					usr << "Você é fraco!"
					return
				usr.aprendeuChuusuuseiBiribiri = 1
				usr.verbs += /mob/Medicos/verb/ChuusuuseiBiribiri
				usr << "Você aprendeu Chuusuusei Biribiri!"
				return
			if(usr.aprendeuDekopin == 0)
				if(Ninjustu < 1500)
					usr << "Você é fraco!"
					return
				usr.aprendeuDekopin = 1
				usr.verbs += /mob/Medicos/verb/Dekopin
				usr << "Você aprendeu Dekopin!"
				return
mob/taijutsu/verb/Portoes()
	set category = "Jutsus"
	set name="Abrir Portões"
	var/tai = (usr.VelocidadePontos + usr.ForcaPontos + usr.FolegoPontos)
	var/icon/I = usr.icon
	if(usr.portao > 0)
		usr << "Os portões já estão abertos!"
		return
	if(tai > 200)
		view(9) << "[usr] falou: Portão Inicial: Aberto!"
		usr.portao = 1
		usr.VelocidadePontos += 5
		usr.ForcaPontos += 10
		usr.InteligenciaPontos += 5
		spawn(100)
			usr.hp -= 10

			usr.VelocidadePontos -= 5
			usr.ForcaPontos -= 10
			usr.InteligenciaPontos -= 5
		switch(input("Você deseja continuar abrindo os portoes?", "Criação de Personagem", text) in list ("Sim", "Não"))
			if("Sim")
				..()
			if("Não")
				return
	if(tai > 300)
		view(9) << "[usr] falou: Portão da Energia: Aberto!"
		usr.portao = 2
		usr.VelocidadePontos += 10
		usr.ForcaPontos += 10
		usr.InteligenciaPontos += 10
		spawn(100)
			usr.hp -= 15

			usr.VelocidadePontos -= 10
			usr.ForcaPontos -= 10
			usr.InteligenciaPontos -= 10
		switch(input("Você deseja continuar abrindo os portoes?", "Criação de Personagem", text) in list ("Sim", "Não"))
			if("Sim")
				..()
			if("Não")
				return
	if(tai > 500)

		usr.icon = 'Portoes.dmi'
		flick("Transformando",usr)
		view(9) << "[usr] falou: Portão da Vida: Aberto!"
		usr.portao = 3
		usr.VelocidadePontos += 15
		usr.ForcaPontos += 15
		usr.InteligenciaPontos += 10
		spawn(100)
			usr.hp -= 20

			usr.VelocidadePontos -= 15
			usr.ForcaPontos -= 15
			usr.InteligenciaPontos -= 10
		switch(input("Você deseja continuar abrindo os portoes?", "Criação de Personagem", text) in list ("Sim", "Não"))
			if("Sim")
				..()
			if("Não")
				return
	if(tai > 600)
		view(9) << "[usr] falou: Portão do Ferimento: Aberto!"
		usr.portao = 4
		usr.VelocidadePontos += 15
		usr.ForcaPontos += 20
		usr.InteligenciaPontos += 15
		spawn(100)
			usr.hp -= 25

			usr.VelocidadePontos -= 15
			usr.ForcaPontos -= 20
			usr.InteligenciaPontos -= 15
		switch(input("Você deseja continuar abrindo os portoes?", "Criação de Personagem", text) in list ("Sim", "Não"))
			if("Sim")
				..()
			if("Não")
				return
	if(tai > 800)
		view(9) << "[usr] falou: Portão da Floresta: Aberto!"
		usr.portao = 5
		usr.VelocidadePontos += 20
		usr.ForcaPontos += 30
		usr.InteligenciaPontos += 20
		spawn(200)
			usr.hp -= 30

			usr.VelocidadePontos -= 20
			usr.ForcaPontos -= 30
			usr.InteligenciaPontos -= 20
		switch(input("Você deseja continuar abrindo os portoes?", "Criação de Personagem", text) in list ("Sim", "Não"))
			if("Sim")
				..()
			if("Não")
				return
	if(tai > 1000)
		view(9) << "[usr] falou: Portão da Visão: Aberto!"
		usr.portao = 6
		usr.VelocidadePontos += 30
		usr.ForcaPontos += 20
		usr.InteligenciaPontos += 30
		spawn(100)
			usr.hp -= 35

			usr.VelocidadePontos -= 30
			usr.ForcaPontos -= 20
			usr.InteligenciaPontos -= 30
		switch(input("Você deseja continuar abrindo os portoes?", "Criação de Personagem", text) in list ("Sim", "Não"))
			if("Sim")
				..()
			if("Não")
				return
	if(tai > 1500)
		view(9) << "[usr] falou: Portão da Insanidade: Aberto!"
		usr.portao = 7
		usr.VelocidadePontos += 40
		usr.ForcaPontos += 40
		usr.InteligenciaPontos += 40
		spawn(100)
			usr.hp -= 50

			usr.VelocidadePontos -= 40
			usr.ForcaPontos -= 40
			usr.InteligenciaPontos -= 40
		switch(input("Você deseja continuar abrindo os portoes?", "Criação de Personagem", text) in list ("Sim", "Não"))
			if("Sim")
				..()
			if("Não")
				return
	if(tai > 2000)
		view(9) << "[usr] falou: Portão da Morte: Aberto!"
		usr.portao = 8
		usr.VelocidadePontos += 60
		usr.ForcaPontos += 60
		usr.InteligenciaPontos += 60
		spawn(100)
			usr.hp -= usr.hp

			usr.VelocidadePontos -= 60
			usr.ForcaPontos -= 60
			usr.InteligenciaPontos -= 60
	spawn(150)
		usr.portao = 0
		usr.icon = I


mob/taijutsu/verb/KonohaNoSepuu()
	set category = "Jutsus"
	set name="Konoha No Senpuu"
	if(usr.stamina <= 40)
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.chakra <= 5)
		usr << "Você está sem chakra"
		return
	if(usr.ko == 1)
		usr << "Você está agonizado!"
		return
	if(usr.antiflood == 1)
		spawn(20)
			usr.antiflood = 0
		return
	usr.antiflood = 1
	usr.stamina -= 40

	usr.chakra -= 5

	view(10) << "[usr.name] falou:<font color=red><b>Konoha No Senpuu!"
	for(var/mob/personagens/S in oview(9))
		if(S.usandoSharingan2 == 1)
			S.verbs += /mob/taijutsu/verb/KonohaNoSepuu
	var/list/menu = new()
	var/list/niguem = "Niguem"
	for(var/mob/personagens/T in oview(9))
		menu += T
	for(var/mob/rounnin/T in view(9))
		menu += T
	menu += niguem
	var/A = input("Quem você deseja atacar?", "Konoha No Senpuu") in menu
	var/mob/ataque = A
	if(ataque == niguem)
		usr.antiflood = 0
		..()
	else
		usr.icon_state = "zan"
		sleep(5)
		usr.Move(locate(ataque.x,ataque.y+1,ataque.z))
		usr.icon_state = "sparkick2"
		sleep(10)
		usr.icon_state = "zan"
		sleep(10)
		usr.icon_state = "zan"
		sleep(5)
		ataque.Move(locate(ataque.x,ataque.y-1,ataque.z))
		usr.Move(locate(ataque.x-1,ataque.y,ataque.z))
		usr.icon_state = "sparkick2"
		sleep(10)
		usr.icon_state = ""
		usr.antiflood = 0

		var/ataquex = ((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)/10)
		var/dano1 = (ataquex)
		var/defesa = ((ataque.VelocidadePontos + ataque.ForcaPontos)/10)
		var/dano2 = (defesa)
		var/dano3 = (dano1 - dano2)
		if(dano3 < 0)
			return
		var/danoso = round(round(dano3) * 2)
		ataque.hp -= danoso

		s_damage(ataque,danoso,"black")
		ataque.KO()

mob/taijutsu/verb/KonohaNoRepuu()
	set category = "Jutsus"
	set name="Konoha No Renpuu"
	if(usr.stamina <= 60)
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.chakra <= 10)
		usr << "Você está sem chakra"
		return
	if(usr.ko == 1)
		usr << "Você está agonizado!"
		return
	if(usr.antiflood == 1)
		spawn(20)
			usr.antiflood = 0
		return
	usr.antiflood = 1
	usr.stamina -= 60

	usr.chakra -= 10

	view(10) << "[usr.name] falou:<font color=red><b>Konoha No Repuu!"
	for(var/mob/personagens/S in oview(9))
		if(S.usandoSharingan2 == 1)
			S.verbs += /mob/taijutsu/verb/KonohaNoRepuu
	usr.icon_state = "sparround"
	sleep(10)
	usr.icon_state = ""
	usr.antiflood = 0
	for(var/mob/personagens/T in oview(1))
		var/mob/ataque = T

		var/ataquex = ((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)/10)
		var/dano1 = (ataquex * 1)
		var/defesa = ((ataque.VelocidadePontos + ataque.ForcaPontos)/5)
		var/dano2 = (defesa)
		var/dano3 = (dano1 - dano2)
		if(dano3 < 0)
			return
		var/danoso = round(round(dano3) * 3)
		ataque.hp -= danoso

		s_damage(ataque,danoso,"black")
		ataque.KO()
mob/taijutsu/verb/LotusSecundario()
	set category = "Jutsus"
	set name="Lotus Secundario"
	if(usr.stamina <= 50)
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.chakra <= 10)
		usr << "Você está sem chakra"
		return
	if(usr.ko == 1)
		usr << "Você está agonizado!"
		return
	if(usr.portao < 2)
		usr << "Abra os portões primeiro!"
		return
	if(usr.antiflood == 1)
		spawn(20)
			usr.antiflood = 0
		return
	usr.antiflood = 1
	usr.stamina -= 50

	usr.chakra -= 10

	for(var/mob/personagens/S in oview(9))
		if(S.usandoSharingan2 == 1)
			S.verbs += /mob/taijutsu/verb/LotusSecundario
	view(10) << "[usr.name] falou:<font color=red><b>Lotus Secundario!"
	var/list/menu = new()
	var/list/niguem = "Niguem"
	for(var/mob/personagens/T in oview(3))
		menu += T
	for(var/mob/rounnin/X in oview(3))
		menu += X
	menu += niguem
	var/A = input("Quem você deseja atacar?", "Lotus") in menu
	var/mob/M = A
	if(M == niguem)
		usr.antiflood = 0
		..()
	else
		usr.density = 0
		usr.move = 0
		M.move = 0
		var/a1 = new/obj/lotuss/ventu1(locate(M.x-1,M.y+1,M.z))
		var/a2 = new/obj/lotuss/ventu2(locate(M.x,M.y+1,M.z))
		var/a3 = new/obj/lotuss/ventu3(locate(M.x+1,M.y+1,M.z))
		var/b1 = new/obj/lotuss/ventu4(locate(M.x-1,M.y,M.z))
		var/b2 = new/obj/lotuss/ventu5(locate(M.x,M.y,M.z))
		var/b3 = new/obj/lotuss/ventu6(locate(M.x+1,M.y,M.z))
		var/c1 = new/obj/lotuss/ventu7(locate(M.x-1,M.y-1,M.z))
		var/c2 = new/obj/lotuss/ventu8(locate(M.x,M.y-1,M.z))
		var/c3 = new/obj/lotuss/ventu9(locate(M.x+1,M.y-1,M.z))
		usr.icon_state = "zan"
		usr.Move(locate(M.x-1,M.y,M.z))
		sleep(2)
		usr.Move(locate(M.x+1,M.y,M.z))
		sleep(1)
		usr.Move(locate(M.x,M.y-1,M.z))
		sleep(1)
		usr.Move(locate(M.x,M.y+1,M.z))
		sleep(1)
		usr.Move(locate(M.x-1,M.y,M.z))
		sleep(2)
		usr.Move(locate(M.x+1,M.y,M.z))
		sleep(1)
		usr.Move(locate(M.x,M.y-1,M.z))
		sleep(1)
		usr.Move(locate(M.x,M.y+1,M.z))
		sleep(1)
		usr.Move(locate(M.x-1,M.y,M.z))
		sleep(2)
		usr.Move(locate(M.x+1,M.y,M.z))
		sleep(1)
		usr.Move(locate(M.x,M.y-1,M.z))
		sleep(1)
		usr.Move(locate(M.x,M.y+1,M.z))
		sleep(1)
		usr.Move(locate(M.x-1,M.y,M.z))
		sleep(2)
		usr.Move(locate(M.x+1,M.y,M.z))
		sleep(1)
		usr.Move(locate(M.x,M.y-1,M.z))
		sleep(1)
		usr.Move(locate(M.x,M.y+1,M.z))
		del(a1)
		del(a2)
		del(a3)
		del(b1)
		del(b2)
		del(b3)
		del(c1)
		del(c2)
		del(c3)
		usr.icon_state = "chutealto"
		sleep(5)
		usr.icon_state = ""
		usr.icon_state = "levantando"
		M.Move(locate(M.x,M.y+3,M.z))
		usr.Move(locate(usr.x,usr.y+3,usr.z))
		var/o = new /obj/sombra(locate(M.x,M.y-3,M.z))
		var/o1 = new /obj/sombra(locate(usr.x,usr.y-3,usr.z))
		usr.icon_state = "sparkick2"
		sleep(5)
		usr.icon_state = ""
		M.Move(locate(M.x,M.y+2,M.z))
		usr.Move(locate(usr.x,usr.y+1,usr.z))
		usr.icon_state = "chutealto"
		sleep(5)
		usr.icon_state = ""
		M.Move(locate(M.x,M.y+2,M.z))
		usr.Move(locate(usr.x,usr.y+1,usr.z))
		M.client.eye = M.loc
		usr.client.eye = usr.loc
		usr.icon_state = "sparkick2"
		sleep(5)
		usr.icon_state = ""
		M.Move(locate(M.x,M.y,M.z))
		usr.Move(locate(M.x,M.y,M.z))
		M.client.eye = M.loc
		usr.client.eye = M.loc
		M.layer = MOB_LAYER + 1
		M.icon_state = "lotusrenge1"
		usr.icon_state = "lotusrenge1"
		sleep(5)
		M.Move(locate(M.x,M.y-1,M.z))
		usr.Move(locate(M.x,M.y,M.z))
		sleep(5)
		M.icon_state = "lotusrenge2"
		usr.icon_state = "lotusrenge2"
		del(o)
		del(o1)
		M.Move(locate(M.x,M.y-1,M.z))
		usr.Move(locate(M.x,M.y,M.z))
		M.client.eye = M.loc
		usr.client.eye = usr.loc
		sleep(5)
		M.Move(locate(M.x,M.y-1,M.z))
		usr.Move(locate(M.x,M.y,M.z))
		M.client.eye = M.loc
		usr.client.eye = usr.loc
		sleep(3)
		M.Move(locate(M.x,M.y-1,M.z))
		usr.Move(locate(M.x,M.y,M.z))
		M.client.eye = M.loc
		usr.client.eye = usr.loc
		sleep(5)
		M.Move(locate(M.x,M.y-1,M.z))
		usr.Move(locate(M.x,M.y,M.z))
		M.client.eye = M.loc
		usr.client.eye = usr.loc
		sleep(3)
		M.Move(locate(M.x,M.y-1,M.z))
		usr.Move(locate(M.x,M.y,M.z))
		M.client.eye = M.loc
		usr.client.eye = usr.loc
		sleep(5)
		M.Move(locate(M.x,M.y-1,M.z))
		usr.Move(locate(M.x,M.y,M.z))
		M.client.eye = M.loc
		usr.client.eye = usr.loc
		sleep(3)
		M.Move(locate(M.x,M.y-1,M.z))
		usr.Move(locate(M.x,M.y,M.z))
		M.client.eye = M.loc
		usr.client.eye = usr.loc
		sleep(5)
		M.Move(locate(M.x,M.y-1,M.z))
		usr.Move(locate(M.x,M.y,M.z))
		M.client.eye = M.loc
		usr.client.eye = usr.loc

		usr.density = 1
		usr.Move(locate(usr.x,usr.y-2,usr.z))
		M.KO()
		usr.icon_state = ""
		M.icon_state = ""
		M.layer = MOB_LAYER - 1
		usr.move = 1
		usr.density = 1
		M.density = 1
		M.move = 1
		var/ataquex = round((usr.VelocidadePontos + usr.ForcaPontos + usr.FolegoPontos)/10)
		var/dano1 = (ataquex * 3)
		var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/10)
		var/dano2 = (defesa)
		var/dano3 = (dano1 - dano2)
		if(dano3 < 0)
			return
		if(dano3 > 999)
			M.hp -= 1000

			s_damage(M,1000,"black")
			M.KO()
			usr.density = 1
			usr.antiflood = 0
			return
		usr.hp -= 200

		var/danoso = (dano3 * 3)
		M.hp -= danoso

		s_damage(M,danoso,"black")
		M.KO()
		usr.density = 1
		usr.antiflood = 0

obj
	sombra
		icon = 'sombra.dmi'
		density = 0
obj/lotuss
	ventu1
		icon = 'lotusobj.dmi'
		icon_state = "ventu1"
		density = 0
		layer = MOB_LAYER - 1
	ventu2
		icon = 'lotusobj.dmi'
		icon_state = "ventu2"
		density = 0
		layer = MOB_LAYER - 1
	ventu3
		icon = 'lotusobj.dmi'
		icon_state = "ventu3"
		density = 0
		layer = MOB_LAYER - 1
	ventu4
		icon = 'lotusobj.dmi'
		icon_state = "ventu4"
		density = 0
		layer = MOB_LAYER - 1
	ventu5
		icon = 'lotusobj.dmi'
		icon_state = "ventu5"
		density = 0
		layer = MOB_LAYER - 1
	ventu6
		icon = 'lotusobj.dmi'
		icon_state = "ventu6"
		density = 0
		layer = MOB_LAYER - 1
	ventu7
		icon = 'lotusobj.dmi'
		icon_state = "ventu7"
		density = 0
		layer = MOB_LAYER - 1
	ventu8
		icon = 'lotusobj.dmi'
		icon_state = "ventu8"
		density = 0
		layer = MOB_LAYER - 1
	ventu9
		icon = 'lotusobj.dmi'
		icon_state = "ventu9"
		density = 0
		layer = MOB_LAYER - 1


mob/taijutsu/verb/Combo_1()
	set category = "Jutsus"
	set name="Kage Rendan"
	if(usr.stamina <= 60)
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.chakra <= 10)
		usr << "Você está sem chakra"
		return
	if(usr.ko == 1)
		usr << "Você está agonizado!"
		return
	if(usr.antiflood == 1)
		spawn(20)
			usr.antiflood = 0
		return
	var/list/menux = new()
	for(var/mob/personagens/T in view(10))
		menux += T
	for(var/mob/rounnin/X in oview(3))
		menux += X
	menux -= usr
	usr.antiflood = 1
	menux += "Nada"
	var/mob/M = input("Em quem voce vai usar o Combo?", "Combo") in menux
	if(M == "Nada")
		usr.antiflood = 0
		return
	view(9) << "Kage Rendan"
	for(var/mob/personagens/S in oview(3))
		if(S.usandoSharingan2 == 1)
			S.verbs += /mob/taijutsu/verb/Combo_2
	usr.stamina -= 60

	usr.chakra -= 10

	usr.move = 0
	usr.Move(locate(M.x,M.y+1,M.z))
	usr.icon_state = "sparfury"
	sleep(15)
	usr.Move(locate(M.x,M.y-1,M.z))
	usr.icon_state = "sparfury"
	sleep(15)
	usr.Move(locate(M.x-1,M.y,M.z))
	usr.icon_state = "sparfury"
	sleep(15)
	usr.Move(locate(M.x+1,M.y,M.z))
	usr.icon_state = "sparfury"
	sleep(15)
	usr.Move(locate(M.x,M.y-3,M.z))
	usr.icon_state = ""
	usr.move = 1
	usr.antiflood = 0
	var/ataquex = ((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)/10)
	var/dano1 = (ataquex * 1.5)
	var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/10)
	var/dano2 = (defesa)
	var/dano3 = (dano1 - dano2)
	if(dano3 < 0)
		return
	var/danoso = (dano3 + 40)
	M.hp -= danoso

	s_damage(M,danoso,"black")
	M.KO()

mob/taijutsu/verb/Combo_2()
	set category = "Jutsus"
	set name="Rendan Personalizado"
	if(usr.stamina <= 90)
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.chakra <= 10)
		usr << "Você está sem chakra"
		return
	if(usr.ko == 1)
		usr << "Você está agonizado!"
		return
	if(usr.antiflood == 1)
		spawn(20)
			usr.antiflood = 0
		return
	usr.antiflood = 1
	var/list/menux = new()
	for(var/mob/personagens/T in view(3))
		menux += T
	for(var/mob/rounnin/X in oview(3))
		menux += X
	menux -= usr
	menux += "Nada"
	var/mob/M = input("Em quem voce vai usar o Combo?", "Combo") in menux
	if(M == "Nada")
		usr.antiflood = 0
		return
	view(9) << "[clan] [usr] Rendan"
	for(var/mob/personagens/S in oview(9))
		if(S.usandoSharingan2 == 1)
			S.verbs += /mob/taijutsu/verb/Combo_2
	usr.stamina -= 90

	usr.chakra -= 10

	usr.move = 0
	usr.Move(locate(M.x-1,M.y,M.z))
	usr.icon_state = "sparkick2"
	sleep(15)
	usr.Move(locate(M.x+1,M.y,M.z))
	usr.icon_state = "sparfury"
	sleep(15)
	usr.Move(locate(M.x,M.y-1,M.z))
	usr.icon_state = "sparfury"
	sleep(15)
	usr.Move(locate(M.x,M.y+1,M.z))
	usr.icon_state = "sparkick2"
	sleep(15)
	usr.icon_state = ""
	usr.move = 1
	usr.antiflood = 0
	var/ataquex = ((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)/10)
	var/dano1 = (ataquex * 2)
	var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/10)
	var/dano2 = (defesa)
	var/dano3 = (dano1 - dano2)
	if(dano3 < 0)
		return
	M.hp -= (dano3)

	s_damage(M,dano3,"black")
	M.KO()