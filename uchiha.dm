mob/var
	aprendeugouka
	aprendeuryuuka
	aprendeuchidori1
	usandochidori1
	usandoms
	aprendeums
	aprendeuchidorinagashi
	aprendeucorrer
	aprendeukirin
mob/uchiha
	ObitoKun
		icon = 'Mestres.dmi'
		icon_state = "Uchiha"
		DblClick()
			set src in oview(2)
			if(usr.sclan == 0 && usr.sclan == 1)
				return
			if(usr.clan != "Uchiha")
				return
			var/Ninjustu = ((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos))
			if(usr.aprendeuKatonHousenka == 0)
				if(Ninjustu < 150)
					usr << "Você é fraco!"
					return
				usr.aprendeuKatonHousenka = 1
				usr.verbs += /mob/basicos/verb/KatonHousenkaNoJutsu
				usr << "Você aprendeu Katon Housenka No Jutsu!"
				return
			if(usr.aprendeugouka == 0)
				if(Ninjustu < 250)
					usr << "Você é fraco!"
					return
				usr.aprendeugouka= 1
				usr.verbs += /mob/uchiha/verb/KatonGoukakyuuNoJutsu
				usr << "Você aprendeu Katon Goukakyuu No Jutsu!"
				return
			if(usr.aprendeuryuuka == 0)
				if(Ninjustu < 300)
					usr << "Você é fraco!"
					return
				usr.aprendeuryuuka = 1
				usr.verbs += /mob/uchiha/verb/KatonRyuukaNoJutsu
				usr << "Você aprendeu Katon Ryuuka No Jutsu!"
				return
			if(usr.aprendeuChidori == 0)
				if(Ninjustu < 900)
					usr << "Você é fraco!"
					return
				usr.aprendeuChidori = 1
				usr.verbs += /mob/konoha/verb/Chidori
				usr << "Voce Aprendeu Chidori!"
				return
			if(usr.aprendeudarkchidori == 0)
				if(Ninjustu < 1200)
					usr << "Você é fraco!"
					return
				usr.aprendeudarkchidori = 1
				usr.verbs += /mob/konoha/verb/DarkChidori
				usr << "Voce Aprendeu Dark Chidori!"
				return
			if(usr.aprendeuchidorinagashi == 0)
				if(Ninjustu < 2000)
					usr << "Você é fraco!"
					return
				usr.aprendeuchidorinagashi = 1
				usr.verbs += /mob/Uchiha/verb/ChidoriNagashi
				usr << "Voce Aprendeu Chidori Nagashi!"
				return
			if(usr.aprendeums == 0)
				if(Ninjustu < 3000)
					usr << "Você é fraco!"
					return
				usr.aprendeums = 1
				usr.verbs += /mob/uchiha/verb/MS
				usr << "Voce Aprendeu o Mangekyou Sharigan!"
				return
			if(usr.aprendeukirin == 0)
				if(Ninjustu < 4000)
					usr << "Você é fraco!"
					return
				usr.aprendeukirin = 1
				usr.verbs += /mob/uchiha/verb/Kirin
				usr << "Voce Aprendeu o Kirin!"
				return
			else
				return
mob/uchiha/verb/Sharingan()
	set category = "Jutsus"
	set name="Sharigan"
	if(usr.usandoSharingan3 == 1)
		usr << "[usr.name] você desfez o <font color=red><b>Sharingan!"
		usr.usandoSharingan3 = 0
		usr.overlays -= 'Sharingan.dmi'
		return
	if(usr.usandoSharingan2 == 1)
		usr << "[usr.name] você desfez o <font color=red><b>Sharingan!"
		usr.usandoSharingan2 = 0
		usr.overlays -= 'Sharingan.dmi'
		return
	if(usr.usandoSharingan1 == 1)
		usr << "[usr.name] você desfez o <font color=red><b>Sharingan!"
		usr.usandoSharingan1 = 0
		usr.overlays -= 'Sharingan.dmi'
		return
	var/list/sharigan = new()
	if(usr.aprendeuSharigan1 == 1)
		sharigan += "Nivel 1"
	if(usr.aprendeuSharigan2 == 1)
		sharigan += "Nivel 2"
	if(usr.aprendeuSharigan3 == 1)
		sharigan += "Nivel 3"
	var/mob/nivel = input("Sharingan", "Jutsus") in sharigan

	if(nivel == "Nivel 1")
		usr.usandoSharingan1 = 1
		view(10) << "[usr.name] falou:<font color=red><b>Sharingan!"
		usr.overlays += 'Sharingan.dmi'
		usr.overlays+='sharinganthing1.dmi'
		sleep(30)
		usr.overlays-='sharinganthing1.dmi'
	if(nivel == "Nivel 2")
		usr.usandoSharingan2 = 1
		usr.usandoSharingan1 = 1
		view(10) << "[usr.name] falou:<font color=red><b>Sharingan!"
		usr.overlays += 'Sharingan.dmi'
		usr.overlays+='sharinganthing2.dmi'
		sleep(30)
		usr.overlays-='sharinganthing2.dmi'
	if(nivel == "Nivel 3")
		usr.usandoSharingan3 = 1
		usr.usandoSharingan2 = 1
		usr.usandoSharingan1 = 1
		view(10) << "[usr.name] falou:<font color=red><b>Sharingan!"
		usr.overlays += 'Sharingan.dmi'
		usr.overlays+='sharinganthing3.dmi'
		sleep(30)
		usr.overlays-='sharinganthing3.dmi'
obj/Gouka
	c1
		icon = 'Gouka.dmi'
		icon_state = "c1"
		density = 1
		layer = MOB_LAYER + 1000
		dir = 4
	c2
		icon = 'Gouka.dmi'
		icon_state = "c2"
		density = 1
		layer = MOB_LAYER + 1000
		dir = 4
	c3
		icon = 'Gouka.dmi'
		icon_state = "c3"
		density = 1
		layer = MOB_LAYER + 1000
		dir = 4
	b1
		icon = 'Gouka.dmi'
		icon_state = "b1"
		density = 1
		layer = MOB_LAYER + 1000
		dir = 4
	b2
		icon = 'Gouka.dmi'
		icon_state = "b2"
		density = 1
		layer = MOB_LAYER + 1000
		dir = 4
	b3
		icon = 'Gouka.dmi'
		icon_state = "b3"
		density = 1
		layer = MOB_LAYER + 100
		dir = 4
	a1
		icon = 'Gouka.dmi'
		icon_state = "a1"
		density = 1
		layer = MOB_LAYER + 1000
		dir = 4
	a2
		icon = 'Gouka.dmi'
		icon_state = "a2"
		density = 1
		layer = MOB_LAYER + 1000
		dir = 4
	a3
		icon = 'Gouka.dmi'
		icon_state = "a3"
		density = 1
		layer = MOB_LAYER + 1000
		dir = 4
	c1x
		icon = 'Gouka.dmi'
		icon_state = "c1"
		density = 1
		layer = MOB_LAYER + 1000
		dir = 8
	c2x
		icon = 'Gouka.dmi'
		icon_state = "c2"
		density = 1
		layer = MOB_LAYER + 1000
		dir = 8
	c3x
		icon = 'Gouka.dmi'
		icon_state = "c3"
		density = 1
		layer = MOB_LAYER + 1000
		dir = 8
	b1x
		icon = 'Gouka.dmi'
		icon_state = "b1"
		density = 1
		layer = MOB_LAYER + 1000
		dir = 8
	b2x
		icon = 'Gouka.dmi'
		icon_state = "b2"
		density = 1
		layer = MOB_LAYER + 1000
		dir = 8
	b3x
		icon = 'Gouka.dmi'
		icon_state = "b3"
		density = 1
		layer = MOB_LAYER + 1000
		dir = 8
	a1x
		icon = 'Gouka.dmi'
		icon_state = "a1"
		density = 1
		layer = MOB_LAYER + 1000
		dir = 8
	a2x
		icon = 'Gouka.dmi'
		icon_state = "a2"
		density = 1
		layer = MOB_LAYER + 1000
		dir = 8
	a3x
		icon = 'Gouka.dmi'
		icon_state = "a3"
		density = 1
		layer = MOB_LAYER + 1000
		dir = 8

mob/uchiha/verb/KatonGoukakyuuNoJutsu()
	set category = "Jutsus"
	set name="Katon Goukakyuu no Jutsu"
	if(usr.stamina <= 10)
		usr << "Você está sem energia!"
		return
	if(usr.chakra <= 100)
		usr << "Você está sem chakra!"
		return
	if(usr.ko == 1)
		usr << "Você está agonizado!"
		return
	if(usr.antiflood == 1)
		spawn(20)
			usr.antiflood = 0
		return
	usr.antiflood = 1

	usr.icon_state = "selo"
	usr.stamina -= 10
	usr.chakra -= 100
	usr.overlays += /obj/selos/rato
	sleep(3)
	usr.overlays -= /obj/selos/rato
	usr.overlays += /obj/selos/bode
	sleep(3)
	usr.overlays -= /obj/selos/bode
	usr.overlays += /obj/selos/cachorro
	sleep(3)
	usr.overlays -= /obj/selos/cachorro
	usr.overlays += /obj/selos/boi
	sleep(3)
	usr.overlays -= /obj/selos/boi
	usr.overlays += /obj/selos/coelho
	sleep(3)
	usr.overlays -= /obj/selos/coelho
	usr.overlays += /obj/selos/cavalo
	sleep(3)
	usr.overlays -= /obj/selos/cavalo
	usr.overlays += /obj/selos/tigre
	sleep(3)
	usr.overlays -= /obj/selos/tigre
	usr.overlays += /obj/fumaca/fumaca
	sleep(5)
	usr.overlays -= /obj/fumaca/fumaca
	usr.icon_state = ""
	view(10) << "[usr.name] falou:<font color=red><b>Katon Goukakyuu no Jutsu!"
	usr.icon_state = "sparforward"
	sleep(10)
	if(((VelocidadePontos + ControlePontos + InteligenciaPontos)) < 200)
		return
	if(usr.dir == 4)
		var/a1 = new/obj/Gouka/a1(locate(usr.x+1,usr.y-1,usr.z))
		var/a2 = new/obj/Gouka/a2(locate(usr.x+2,usr.y-1,usr.z))
		var/a3 = new/obj/Gouka/a3(locate(usr.x+3,usr.y-1,usr.z))
		var/b1 = new/obj/Gouka/b1(locate(usr.x+1,usr.y,usr.z))
		var/b2 = new/obj/Gouka/b2(locate(usr.x+2,usr.y,usr.z))
		var/b3 = new/obj/Gouka/b3(locate(usr.x+3,usr.y,usr.z))
		var/c1 = new/obj/Gouka/c1(locate(usr.x+1,usr.y+1,usr.z))
		var/c2 = new/obj/Gouka/c2(locate(usr.x+2,usr.y+1,usr.z))
		var/c3 = new/obj/Gouka/c3(locate(usr.x+3,usr.y+1,usr.z))
		sleep(13)
		usr.antiflood = 0
		del(a1)
		del(a2)
		del(a3)
		del(c1)
		del(c2)
		del(c3)
		del(b1)
		del(b2)
		del(b3)
		usr.icon_state = ""
		for(var/mob/personagens/M in oview(5))
			if(M.x > usr.x)
				var/dano1 = ((VelocidadePontos + ControlePontos + InteligenciaPontos)/100)
				var/dano2 = (dano1 * 20)
				if(dano2 > 350)
					M.hp -= dano2
					s_damage(M,dano2,"black")
					M.KO()
					return
				var/danoso = round(dano2)
				M.hp -= danoso
				s_damage(M,danoso,"black")
				M.KO()
	if(usr.dir == 8)
		var/a1 = new/obj/Gouka/a1x(locate(usr.x-1,usr.y-1,usr.z))
		var/a2 = new/obj/Gouka/a2x(locate(usr.x-2,usr.y-1,usr.z))
		var/a3 = new/obj/Gouka/a3x(locate(usr.x-3,usr.y-1,usr.z))
		var/b1 = new/obj/Gouka/b1x(locate(usr.x-1,usr.y,usr.z))
		var/b2 = new/obj/Gouka/b2x(locate(usr.x-2,usr.y,usr.z))
		var/b3 = new/obj/Gouka/b3x(locate(usr.x-3,usr.y,usr.z))
		var/c1 = new/obj/Gouka/c1x(locate(usr.x-1,usr.y+1,usr.z))
		var/c2 = new/obj/Gouka/c2x(locate(usr.x-2,usr.y+1,usr.z))
		var/c3 = new/obj/Gouka/c3x(locate(usr.x-3,usr.y+1,usr.z))
		sleep(13)
		usr.antiflood = 0
		del(a1)
		del(a2)
		del(a3)
		del(c1)
		del(c2)
		del(c3)
		del(b1)
		del(b2)
		del(b3)
		usr.icon_state = ""
		for(var/mob/personagens/M in oview(5))
			if(M.x < usr.x)
				var/dano1 = ((VelocidadePontos + ControlePontos + InteligenciaPontos)/100)
				var/dano2 = (dano1 * 20)
				if(dano2 > 350)
					M.hp -= dano2
					s_damage(M,dano2,"black")
					M.KO()
					return
				var/danoso = round(dano2)
				M.hp -= danoso
				s_damage(M,danoso,"black")
				M.KO()

obj/Ryuuka
	c1
		icon = 'ryuuka.dmi'
		icon_state = "1"
		density = 1
		layer = MOB_LAYER + 1000
		dir = 4
	c2
		icon = 'ryuuka.dmi'
		icon_state = "2"
		density = 1
		layer = MOB_LAYER + 1000
		dir = 4
	c3
		icon = 'ryuuka.dmi'
		icon_state = "3"
		density = 1
		layer = MOB_LAYER + 1000
		dir = 4
	c4
		icon = 'ryuuka.dmi'
		icon_state = "4"
		density = 1
		layer = MOB_LAYER + 1000
		dir = 4
	c5
		icon = 'ryuuka.dmi'
		icon_state = "5"
		density = 1
		layer = MOB_LAYER + 1000
		dir = 4
	c6
		icon = 'ryuuka.dmi'
		icon_state = "6"
		density = 1
		layer = MOB_LAYER + 100
		dir = 4
	c7
		icon = 'ryuuka.dmi'
		icon_state = "7"
		density = 1
		layer = MOB_LAYER + 1000
		dir = 8
	c8
		icon = 'ryuuka.dmi'
		icon_state = "8"
		density = 1
		layer = MOB_LAYER + 1000
		dir = 8
	c9
		icon = 'ryuuka.dmi'
		icon_state = "9"
		density = 1
		layer = MOB_LAYER + 1000
		dir = 8
	c10
		icon = 'ryuuka.dmi'
		icon_state = "10"
		density = 1
		layer = MOB_LAYER + 1000
		dir = 8
	c11
		icon = 'ryuuka.dmi'
		icon_state = "11"
		density = 1
		layer = MOB_LAYER + 1000
		dir = 8
	c12
		icon = 'ryuuka.dmi'
		icon_state = "12"
		density = 1
		layer = MOB_LAYER + 100
		dir = 8
mob/uchiha/verb/KatonRyuukaNoJutsu()
	set category = "Jutsus"
	set name="Katon Ryuuka no Jutsu"
	if(usr.stamina <= 10)
		usr << "Você está sem energia!"
		return
	if(usr.chakra <= 100)
		usr << "Você está sem chakra!"
		return
	if(usr.ko == 1)
		usr << "Você está agonizado!"
		return
	if(usr.antiflood == 1)
		spawn(20)
			usr.antiflood = 0
		return
	usr.antiflood = 1

	usr.icon_state = "selo"
	usr.stamina -= 10
	usr.chakra -= 100
	usr.overlays += /obj/selos/rato
	sleep(3)
	usr.overlays -= /obj/selos/rato
	usr.overlays += /obj/selos/bode
	sleep(3)
	usr.overlays -= /obj/selos/bode
	usr.overlays += /obj/selos/cachorro
	sleep(3)
	usr.overlays -= /obj/selos/cachorro
	usr.overlays += /obj/selos/boi
	sleep(3)
	usr.overlays -= /obj/selos/boi
	usr.overlays += /obj/selos/coelho
	sleep(3)
	usr.overlays -= /obj/selos/coelho
	usr.overlays += /obj/selos/cavalo
	sleep(3)
	usr.overlays -= /obj/selos/cavalo
	usr.overlays += /obj/selos/tigre
	sleep(3)
	usr.overlays -= /obj/selos/tigre
	usr.overlays += /obj/fumaca/fumaca
	sleep(5)
	usr.overlays -= /obj/fumaca/fumaca
	usr.icon_state = ""
	view(10) << "[usr.name] falou:<font color=red><b>Katon Ryuuka no Jutsu!"
	usr.icon_state = "sparforward"
	sleep(10)
	if(((VelocidadePontos + ControlePontos + InteligenciaPontos)) < 200)
		return
	if(usr.dir == 4)
		var/c1 = new/obj/Ryuuka/c1(locate(usr.x+1,usr.y,usr.z))
		var/c2 = new/obj/Ryuuka/c2(locate(usr.x+2,usr.y,usr.z))
		var/c3 = new/obj/Ryuuka/c3(locate(usr.x+3,usr.y,usr.z))
		var/c4 = new/obj/Ryuuka/c4(locate(usr.x+4,usr.y,usr.z))
		var/c5 = new/obj/Ryuuka/c5(locate(usr.x+5,usr.y,usr.z))
		var/c6 = new/obj/Ryuuka/c2(locate(usr.x+6,usr.y,usr.z))
		var/c7 = new/obj/Ryuuka/c3(locate(usr.x+7,usr.y,usr.z))
		var/c8 = new/obj/Ryuuka/c4(locate(usr.x+8,usr.y,usr.z))
		var/c9 = new/obj/Ryuuka/c5(locate(usr.x+9,usr.y,usr.z))
		var/c10 = new/obj/Ryuuka/c6(locate(usr.x+10,usr.y,usr.z))
		sleep(13)
		usr.antiflood = 0
		del(c1)
		del(c2)
		del(c3)
		del(c4)
		del(c5)
		del(c6)
		del(c7)
		del(c8)
		del(c9)
		del(c10)
		usr.icon_state = ""
		for(var/mob/personagens/M in oview(10))
			if(usr.dir == 1 && usr.x == M.x && usr.y < M.y)
				var/dano1 = ((VelocidadePontos + ControlePontos + InteligenciaPontos)/100)
				var/dano2 = (dano1 * 40)
				if(dano2 > 500)
					M.hp -= dano2
					s_damage(M,dano2,"black")
					M.KO()
					return
				var/danoso = round(dano2)
				M.hp -= danoso
				s_damage(M,danoso,"black")
				M.KO()
			if(usr.dir == 2 && usr.x == M.x && usr.y > M.y)
				var/dano1 = ((VelocidadePontos + ControlePontos + InteligenciaPontos)/100)
				var/dano2 = (dano1 * 40)
				if(dano2 > 500)
					M.hp -= dano2
					s_damage(M,dano2,"black")
					M.KO()
					return
				var/danoso = round(dano2)
				M.hp -= danoso
				s_damage(M,danoso,"black")
				M.KO()
			if(usr.dir == 4 && usr.x < M.x && usr.y == M.y)
				var/dano1 = ((VelocidadePontos + ControlePontos + InteligenciaPontos)/100)
				var/dano2 = (dano1 * 40)
				if(dano2 > 500)
					M.hp -= dano2
					s_damage(M,dano2,"black")
					M.KO()
					return
				var/danoso = round(dano2)
				M.hp -= danoso
				s_damage(M,danoso,"black")
				M.KO()
			if(usr.dir == 8 && usr.x > M.x && usr.y == M.y)
				var/dano1 = ((VelocidadePontos + ControlePontos + InteligenciaPontos)/100)
				var/dano2 = (dano1 * 40)
				if(dano2 > 500)
					M.hp -= dano2
					s_damage(M,dano2,"black")
					M.KO()
					return
				var/danoso = round(dano2)
				M.hp -= danoso
				s_damage(M,danoso,"black")
				M.KO()
	if(usr.dir == 8)
		var/c11 = new/obj/Ryuuka/c7(locate(usr.x-1,usr.y,usr.z))
		var/c12 = new/obj/Ryuuka/c8(locate(usr.x-2,usr.y,usr.z))
		var/c13 = new/obj/Ryuuka/c9(locate(usr.x-3,usr.y,usr.z))
		var/c14 = new/obj/Ryuuka/c10(locate(usr.x-4,usr.y,usr.z))
		var/c15 = new/obj/Ryuuka/c11(locate(usr.x-5,usr.y,usr.z))
		var/c16 = new/obj/Ryuuka/c8(locate(usr.x-6,usr.y,usr.z))
		var/c17 = new/obj/Ryuuka/c9(locate(usr.x-7,usr.y,usr.z))
		var/c18 = new/obj/Ryuuka/c10(locate(usr.x-8,usr.y,usr.z))
		var/c19 = new/obj/Ryuuka/c11(locate(usr.x-9,usr.y,usr.z))
		var/c20 = new/obj/Ryuuka/c12(locate(usr.x-10,usr.y,usr.z))
		sleep(13)
		usr.antiflood = 0
		del(c11)
		del(c12)
		del(c13)
		del(c14)
		del(c15)
		del(c16)
		del(c17)
		del(c18)
		del(c19)
		del(c20)
		usr.icon_state = ""
		for(var/mob/personagens/M in oview(10))
			if(usr.dir == 1 && usr.x == M.x && usr.y < M.y)
				var/dano1 = ((VelocidadePontos + ControlePontos + InteligenciaPontos)/100)
				var/dano2 = (dano1 * 40)
				if(dano2 > 500)
					M.hp -= 500
					s_damage(M,500,"black")
					M.KO()
					return
				var/danoso = round(dano2)
				M.hp -= danoso
				s_damage(M,danoso,"black")
				M.KO()
			if(usr.dir == 2 && usr.x == M.x && usr.y > M.y)
				var/dano1 = ((VelocidadePontos + ControlePontos + InteligenciaPontos)/100)
				var/dano2 = (dano1 * 40)
				if(dano2 > 500)
					M.hp -= 500
					s_damage(M,500,"black")
					M.KO()
					return
				var/danoso = round(dano2)
				M.hp -= danoso
				s_damage(M,danoso,"black")
				M.KO()
			if(usr.dir == 4 && usr.x < M.x && usr.y == M.y)
				var/dano1 = ((VelocidadePontos + ControlePontos + InteligenciaPontos)/100)
				var/dano2 = (dano1 * 40)
				if(dano2 > 500)
					M.hp -= 500
					s_damage(M,500,"black")
					M.KO()
					return
				var/danoso = round(dano2)
				M.hp -= danoso
				s_damage(M,danoso,"black")
				M.KO()
			if(usr.dir == 8 && usr.x > M.x && usr.y == M.y)
				var/dano1 = ((VelocidadePontos + ControlePontos + InteligenciaPontos)/100)
				var/dano2 = (dano1 * 40)
				if(dano2 > 500)
					M.hp -= 500
					s_damage(M,500,"black")
					M.KO()
					return
				var/danoso = round(dano2)
				M.hp -= danoso
				s_damage(M,danoso,"black")
				M.KO()

	usr.icon_state = ""

mob/uchiha/verb/Tsukyomi()
	set category = "Jutsus"
	set name="Tsukyomi"
	if(usr.stamina <= 5)
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.chakra <= 15)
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
	usr.icon_state = ""
	usr.stamina -= rand(5)
	usr.chakra -= rand(15)
	view(10) << "[usr.name] falou:<font color=white><b>Tsukyomi!"
	var/list/menux = new()
	for(var/mob/personagens/T in view(5))
		menux += T
	for(var/mob/rounnin/T in view(5))
		menux += T
	menux -= usr
	menux += "Nada"
	var/mob/M = input("Tsukyomi", "Jutsus") in menux
	if(M == "Nada")
		usr.antiflood = 0
		return
	else
		var/teste = rand(1,1)
		if(teste == 1)
			M.overlays += /obj/sousou/tsu
			M.move = 0
			M.x = 350
			M.y = 307
			M.z = 2
			M.x = 351
			M.y = 307
			M.z = 2
			M.loc = locate(M.x,M.y,M.z)
			M.Move(locate(M.loc))
			M.client.eye = M.loc
			sleep(150)
			M.overlays -= /obj/sousou/tsu
			M.x = usr.x-1
			M.y = usr.y
			M.z = usr.z
			M.loc = locate(M.x,M.y,M.z)
			M.Move(locate(M.loc))
			M.client.eye = M.loc
			usr.antiflood = 0
		if(ismob(M))
			M.move = 1
			var/dano1 = ((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos))
			var/danoso = round((dano1 - (M.VelocidadePontos + M.ForcaPontos)/5.0))
			M.hp -= danoso
			s_damage(M,danoso,"black")
			M.KO()

mob/uchiha/verb/Amaterasu()
	set category = "Jutsus"
	set name="Amaterasu"
	if(usr.stamina <= 5)
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.chakra <= 15)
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
	usr.icon_state = ""
	usr.stamina -= rand(5)
	usr.chakra -= rand(15)
	view(10) << "[usr.name] falou:<font color=silver><b>Amaterasu!"
	var/list/menux = new()
	for(var/mob/personagens/T in view(5))
		menux += T
	for(var/mob/rounnin/T in view(5))
		menux += T
	menux -= usr
	menux += "Nada"
	var/mob/M = input("Amaterasu", "Jutsus") in menux
	if(M == "Nada")
		usr.antiflood = 0
		return
	else
		var/teste = rand(1,1)
		if(teste == 1)
			M.overlays += /obj/sousou/ama
			sleep(50)
			M.overlays -= /obj/sousou/ama
			usr.antiflood = 0
		if(ismob(M))
			var/dano1 = ((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos))
			var/danoso = round((dano1 - (M.VelocidadePontos + M.ForcaPontos)/5.5))
			M.hp -= danoso
			s_damage(M,danoso,"black")
			M.KO()

mob/uchiha/verb/MS()
	set category = "Jutsus"
	set name="Mangekyou Sharingan"
	if(usr.stamina <= 100)
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.chakra <= 200)
		usr << "Você está sem chakra"
		return
	if(usr.ko == 1)
		usr << "Você está agonizado!"
		return
	if(((usr.ControlePontos + usr.InteligenciaPontos + usr.FolegoPontos)) < 300)
		return
	view(10) << "[usr.name] falou:<font color=red>Mangekyou Sharingan!"
	usr.ControlePontos += 50
	usr.verbs += /mob/uchiha/verb/Tsukyomi
	usr.verbs += /mob/uchiha/verb/Amaterasu
	usr.overlays += 'Sharingan.dmi'
	usr.overlays+='ms.dmi'
	sleep(30)
	usr.overlays-='ms.dmi'
	spawn(2000)
		usr.verbs -= /mob/uchiha/verb/Tsukyomi
		usr.verbs -= /mob/uchiha/verb/Amaterasu
		usr.ControlePontos -= 50
		usr.overlays -= 'Sharingan.dmi'
		usr << "<font color=red>Seu Mangekyou Sharingan Foi Desativado!"
mob/var
	corre
mob/verb/Correr()
	set name="Correr"
	if(usr.stamina <= 10)
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.ko == 1)
		usr << "Você está agonizado!"
		return
	if(usr.corre == 1)
		usr << "<font color=red>Você Parou De Correr!"
		usr.corre = 0
		usr.velocidade = 2
		return
	else
		usr.corre = 1
		usr << "<font color=white><b>Você está Correndo!!"
		usr.velocidade = 0
//			if(usr.stamina<=5)
//				usr << "<font color=red>Você Está Sem Energia e Parou de Correr!"
//				usr.corre = 0
//				usr.velocidade = 2
//				return
//			else
//				usr.stamina -= 5
//				sleep(30)
//				goto correr


//----------------------------------------------------------------------------------

// sasuke thunder

//-----------------------------------------------------------------------------------
obj/Thunder
	Parte1
		icon='Raio1.dmi'
		icon_state="1"
		layer=MOB_LAYER+10
		pixel_y=32
		pixel_x=-32
	Parte2
		icon='Raio1.dmi'
		icon_state="2"
		pixel_y=32
		layer=MOB_LAYER+10
	Parte3
		icon='Raio1.dmi'
		icon_state="3"
		layer=MOB_LAYER+10
		pixel_y=32
		pixel_x=32
	Parte4
		icon='Raio1.dmi'
		icon_state="4"
		pixel_y=32
		pixel_x=64
		layer=MOB_LAYER+10
	Parte5
		icon='Raio1.dmi'
		icon_state="5"
		pixel_x=-32
		layer=MOB_LAYER+10
	Parte6
		icon='Raio1.dmi'
		icon_state="6"
		layer=MOB_LAYER+10
	Parte7
		icon='Raio1.dmi'
		icon_state="7"
		pixel_x=32
		layer=MOB_LAYER+10
	Parte8
		icon='Raio1.dmi'
		icon_state="8"
		pixel_x=64
		layer=MOB_LAYER+10
	Parte9
		icon='Raio1.dmi'
		icon_state="9"
		pixel_y=-32
		pixel_x=-32
		layer=MOB_LAYER+10
	Parte10
		icon='Raio1.dmi'
		icon_state="10"
		pixel_y=-32
		layer=MOB_LAYER+10
	Parte11
		icon='Raio1.dmi'
		icon_state="11"
		pixel_y=-32
		pixel_x=32
		layer=MOB_LAYER+10
	Parte12
		icon='Raio1.dmi'
		icon_state="12"
		pixel_y=-32
		pixel_x=64
		layer=MOB_LAYER+10
	Parte13
		icon='Raio1.dmi'
		icon_state="13"
		pixel_y=-64
		pixel_x=-32
		layer=MOB_LAYER+10
	Parte14
		icon='Raio1.dmi'
		icon_state="14"
		pixel_y=-64
		layer=MOB_LAYER+10
	Parte15
		icon='Raio1.dmi'
		icon_state="15"
		pixel_y=-64
		pixel_x=32
		layer=MOB_LAYER+10
	Parte16
		icon='Raio1.dmi'
		icon_state="16"
		pixel_y=-64
		pixel_x=64
		layer=MOB_LAYER+10



mob/uchiha/verb/Kirin()
	set category = "Jutsus"
	set name="Kirin"
	if(usr.stamina <= usr.stamina/2)
		usr << "Você está sem energia Para Esse Jutsu!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.chakra <= usr.chakramax/2)
		usr << "Você está sem chakra Para Este Jutsu"
		return
	if(usr.ko == 1)
		usr << "Você está agonizado!"
		return
	if(usr.antiflood == 1)
		spawn(20)
			usr.antiflood = 0
		return
	usr.antiflood = 1
	usr.icon_state = "sparpunch"
	usr.stamina -= usr.stamina/2
	usr.chakra -= usr.chakramax/2
	view(10) << "[usr.name] falou:<font color=yellow><b>Kirin!"
	var/list/menux = new()
	for(var/mob/personagens/T in view(10))
		menux += T
	menux -= usr
	menux += "Nada"
	var/mob/M = input("Kirin", "Jutsus") in menux
	if(M == "Nada")
		usr.antiflood = 0
		return
	else
		var/teste = rand(1,1)
		if(teste == 1)
			M.overlays+= /obj/Thunder/Parte1
			M.overlays+= /obj/Thunder/Parte2
			M.overlays+= /obj/Thunder/Parte3
			M.overlays+= /obj/Thunder/Parte4
			M.overlays+= /obj/Thunder/Parte5
			M.overlays+= /obj/Thunder/Parte6
			M.overlays+= /obj/Thunder/Parte7
			M.overlays+= /obj/Thunder/Parte8
			M.overlays+= /obj/Thunder/Parte9
			M.overlays+= /obj/Thunder/Parte10
			M.overlays+= /obj/Thunder/Parte11
			M.overlays+= /obj/Thunder/Parte12
			M.overlays+= /obj/Thunder/Parte13
			M.overlays+= /obj/Thunder/Parte14
			M.overlays+= /obj/Thunder/Parte15
			M.overlays+= /obj/Thunder/Parte16
			sleep(20)
			usr.icon_state = ""
			M.overlays-= /obj/Thunder/Parte1
			M.overlays-= /obj/Thunder/Parte2
			M.overlays-= /obj/Thunder/Parte3
			M.overlays-= /obj/Thunder/Parte4
			M.overlays-= /obj/Thunder/Parte5
			M.overlays-= /obj/Thunder/Parte6
			M.overlays-= /obj/Thunder/Parte7
			M.overlays-= /obj/Thunder/Parte8
			M.overlays-= /obj/Thunder/Parte9
			M.overlays-= /obj/Thunder/Parte10
			M.overlays-= /obj/Thunder/Parte11
			M.overlays-= /obj/Thunder/Parte12
			M.overlays-= /obj/Thunder/Parte13
			M.overlays-= /obj/Thunder/Parte14
			M.overlays-= /obj/Thunder/Parte15
			M.overlays-= /obj/Thunder/Parte16
			usr.antiflood = 0
		if(ismob(M))
			var/dano1 = ((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos))
			var/danoso = round((dano1 - (M.VelocidadePontos + M.ForcaPontos)/1.5))
			M.hp -= danoso
			s_damage(M,danoso,"black")
			M.KO()



obj/ChidoriNagashi
	Parte1
		icon='ChidoriNagashi.dmi'
		icon_state="a1"
		layer=MOB_LAYER+10
	Parte2
		icon='ChidoriNagashi.dmi'
		icon_state="a2"
		layer=MOB_LAYER+10
	Parte3
		icon='ChidoriNagashi.dmi'
		icon_state="a3"
		layer=MOB_LAYER+10
	Parte4
		icon='ChidoriNagashi.dmi'
		icon_state="b1"
		layer=MOB_LAYER+10
	Parte5
		icon='ChidoriNagashi.dmi'
		icon_state="b2"
		layer=MOB_LAYER+10
	Parte6
		icon='ChidoriNagashi.dmi'
		icon_state="b3"
		layer=MOB_LAYER+10
	Parte7
		icon='ChidoriNagashi.dmi'
		icon_state="c1"
		layer=MOB_LAYER+10
	Parte8
		icon='ChidoriNagashi.dmi'
		icon_state="c2"
		layer=MOB_LAYER+10
	Parte9
		icon='ChidoriNagashi.dmi'
		icon_state="c3"
		layer=MOB_LAYER+10


mob/Uchiha/verb/ChidoriNagashi()
	set category = "Jutsus"
	set name="Chidori Nagashi"
	if(usr.stamina <= usr.maxstamina/4)
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.chakra <= usr.chakramax/4)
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
	usr.stamina -= usr.maxstamina/4
	usr.chakra -= usr.chakramax/4
	view(10) << "[usr.name] falou:<font color=blue><b>Chidori Nagashi!"
	usr.icon_state = "chidori nagashi"
	var/obj/ChidoriNagashi/Parte1/A = new /obj/ChidoriNagashi/Parte1
	var/obj/ChidoriNagashi/Parte2/B = new /obj/ChidoriNagashi/Parte2
	var/obj/ChidoriNagashi/Parte3/C = new /obj/ChidoriNagashi/Parte3
	var/obj/ChidoriNagashi/Parte4/D = new /obj/ChidoriNagashi/Parte4
	var/obj/ChidoriNagashi/Parte5/E = new /obj/ChidoriNagashi/Parte5
	var/obj/ChidoriNagashi/Parte6/F = new /obj/ChidoriNagashi/Parte6
	var/obj/ChidoriNagashi/Parte7/G = new /obj/ChidoriNagashi/Parte7
	var/obj/ChidoriNagashi/Parte8/H = new /obj/ChidoriNagashi/Parte8
	var/obj/ChidoriNagashi/Parte9/I = new /obj/ChidoriNagashi/Parte8
	if(A)
		A.loc = usr.loc
		A.y+=1
		A.x-=1
	if(B)
		B.loc = usr.loc
		B.y+=1
	if(C)
		C.loc = usr.loc
		C.y+=1
		C.x+=1
	if(D)
		D.loc = usr.loc
		D.x-=1
	if(E)
		E.loc = usr.loc
	if(F)
		F.loc = usr.loc
		F.x+=1
	if(G)
		G.loc = usr.loc
		G.y-=1
		G.x-=1
	if(H)
		H.loc = usr.loc
		H.y-=1
	if(I)
		I.loc = usr.loc
		I.y-=1
		I.x+=1
	sleep(25)
	del(A)
	del(B)
	del(C)
	del(D)
	del(E)
	del(F)
	del(G)
	del(H)
	del(I)
	usr.icon_state = ""
	for(var/mob/personagens/M in oview(3))
		if(get_dist(src,M) <= 1)
			var/dano1 = ((VelocidadePontos + ControlePontos + InteligenciaPontos))
			var/danoso = (dano1 / 5)
			M.hp -= danoso
			s_damage(M,danoso,"black")
			M.KO()