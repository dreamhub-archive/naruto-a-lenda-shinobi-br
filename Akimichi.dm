mob/var
	aprendeuNikudanSensha
	aprendeuBubunBaikaNoJutsu
	aprendeuChoukaihou
	NikudanHariSensha
	aprendeuNikudanHariSensha
	Hourengan1
	Hourengan2
	Hourengan3
	aprendeuHourengan1
	aprendeuHourengan2
	aprendeuHourengan3
	aprendeuZanzoken
mob/NPCClan
	Batou
		name = "Batou"
		icon = 'Mestres.dmi'
		icon_state = "Akimichi"
		DblClick()
			set src in oview(2)
			if(usr.sclan == 0 && usr.sclan == 1)
				return
			if(usr.clan != "Akimichi")
				return
			var/Ninjustu = ((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos))
			if(usr.aprendeuNikudanSensha == 0)
				if(Ninjustu < 150)
					usr << "Você é fraco!"
					return
				usr.aprendeuNikudanSensha = 1
				usr.verbs += /mob/Akimichi/verb/NikudanSensha
				usr << "Você aprendeu Nikudan Sensha!"
				return
			if(usr.aprendeuBubunBaikaNoJutsu == 0)
				if(Ninjustu < 300)
					usr << "Você é fraco!"
					return
				usr.aprendeuBubunBaikaNoJutsu = 1
				usr.verbs += /mob/Akimichi/verb/BubunBaikaNoJutsu
				usr << "Você aprendeu Bubun Baika no Jutsu!"
				return
			if(usr.aprendeuHourengan1 == 0)
				if(Ninjustu < 500)
					usr << "Você é fraco!"
					return
				usr.aprendeuHourengan1 = 1
				usr.verbs += /mob/Akimichi/verb/Hourengan1
				usr << "Você aprendeu Hourengan 1!"
				return
			if(usr.aprendeuNikudanHariSensha == 0)
				if(Ninjustu < 700)
					usr << "Você é fraco!"
					return
				usr.aprendeuNikudanHariSensha = 1
				usr.verbs += /mob/Akimichi/verb/NikudanHariSensha
				usr << "Você aprendeu Nikudan Hari Sensha!"
				return
			if(usr.aprendeuHourengan2 == 0)
				if(Ninjustu < 900)
					usr << "Você é fraco!"
					return
				usr.aprendeuHourengan2 = 1
				usr.verbs += /mob/Akimichi/verb/Hourengan2
				usr << "Você aprendeu Hourengan 2!"
				return
			if(usr.aprendeuHourengan3 == 0)
				if(Ninjustu < 1200)
					usr << "Você é fraco!"
					return
				usr.aprendeuHourengan3 = 1
				usr.verbs += /mob/Akimichi/verb/Hourengan3
				usr << "Você aprendeu Hourengan 3!"
				return
			if(usr.aprendeuChoukaihou == 0)
				if(Ninjustu < 1500)
					usr << "Você é fraco!"
					return
				usr.aprendeuChoukaihou = 1
				usr.verbs += /mob/Akimichi/verb/Choukaihou
				usr << "Você aprendeu Choukaihou!"
				return
mob/Akimichi
	Choukaihou
		icon = 'Choukaihou.dmi'
mob/Akimichi/verb/Choukaihou()
	set category = "Jutsus"
	set name="Choukaihou"
	if(usr.stamina <= 10)
		usr << "Você está sem energia!"
		return
	if(usr.Hourengan3 == 0)
		usr << "Você Nao Ingeriu a Terceira Pilula(Hourengan3)!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.chakra <= 40)
		usr << "Você está sem chakra"
		return
	if(usr.ko == 1)
		usr << "Você está agonizado!"
		return
	view(10) << "[usr.name] falou:<font color=red><b>Choukaihou!"
	if(((VelocidadePontos + ControlePontos + InteligenciaPontos)) < 1000)
		return
	usr.chakra -= 40
	usr.stamina -= 10
	var/t = new /mob/Akimichi/Choukaihou
	usr.overlays += t
	usr.VelocidadePontos += 350
	usr.ForcaPontos += 350
	spawn(500)
		usr.overlays -= t
		usr.VelocidadePontos -= 350
		usr.ForcaPontos -= 350

mob/Akimichi/verb/Hourengan1()
	set category = "Jutsus"
	set name="Hourengan1"
	if(usr.stamina <= 30)
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.chakra <= 60)
		usr << "Você está sem chakra"
		return
	if(usr.ko == 1)
		usr << "Você está agonizado!"
		return
	view(10) << "<font color=red><b>[usr.name] Ingeriu A Primeira Pilula!"
	if(((VelocidadePontos + ControlePontos + InteligenciaPontos)) < 500)
		return
	usr.chakra -= 40
	usr.stamina -= 10
	usr.VelocidadePontos += 70
	usr.ForcaPontos += 70
	usr.ControlePontos += 70
	usr.Hourengan1 = 1
	spawn(500)
		usr.VelocidadePontos -= 70
		usr.ForcaPontos -= 70
		usr.ControlePontos -= 70
		usr.Hourengan1 = 0
mob/Akimichi/verb/Hourengan2()
	set category = "Jutsus"
	set name="Hourengan2"
	if(usr.stamina <= 60)
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.chakra <= 80)
		usr << "Você está sem chakra"
		return
	if(usr.ko == 1)
		usr << "Você está agonizado!"
		return
	view(10) << "<font color=red><b>[usr.name] Ingeriu A Segunda Pilula!"
	if(((VelocidadePontos + ControlePontos + InteligenciaPontos)) < 700)
		return
	usr.chakra -= 80
	usr.stamina -= 60
	usr.VelocidadePontos += 120
	usr.ForcaPontos += 120
	usr.ControlePontos += 120
	usr.Hourengan2 = 1
	spawn(500)
		usr.VelocidadePontos -= 120
		usr.ForcaPontos -= 120
		usr.ControlePontos -= 120
		usr.Hourengan2 = 0
mob/Akimichi/verb/Hourengan3()
	set category = "Jutsus"
	set name="Hourengan3"
	if(usr.stamina <= 90)
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.chakra <= 120)
		usr << "Você está sem chakra"
		return
	if(usr.ko == 1)
		usr << "Você está agonizado!"
		return
	view(10) << "<font color=red><b>[usr.name] Ingeriu A Terceira Pilula!"
	if(((VelocidadePontos + ControlePontos + InteligenciaPontos)) < 900)
		return
	usr.chakra -= 120
	usr.stamina -= 90
	usr.VelocidadePontos += 70
	usr.ForcaPontos += 70
	usr.ControlePontos += 70
	usr.Hourengan3 = 1
	spawn(500)
		usr.VelocidadePontos -= 70
		usr.ForcaPontos -= 70
		usr.ControlePontos -= 70
		usr.Hourengan3 = 0

mob/Akimichi/verb/ChouBaika()
	set category = "Jutsus"
	set name="Chou Baika"
	usr.bigicon(list(usr.icon,'chou baika.dmi'))
mob/Akimichi/verb/NikudanSensha()
	set category = "Jutsus"
	set name="Nikudan Sensha"
	if(usr.stamina <= 20)
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.chakra <= 40)
		usr << "Você está sem chakra"
		return
	if(usr.ko == 1)
		usr << "Você está agonizado!"
		return
	if(usr.NikudanSensha == 1)
		usr.NikudanSensha = 0
		usr.overlays -= 'tanque de carne.dmi'
		usr << "Voce Desativou O Nikudan Sensha"
	else
		usr.stamina -= 25
		usr.chakra -= 30
		usr.chakra -= 20
		usr.stamina -= 5
		usr.icon_state = "selo"
		usr.overlays += /obj/selos/concentrando
		sleep(3)
		usr.overlays -= /obj/selos/concentrando
		usr.icon_state = ""
		usr.chakra -= 20
		view(10) << "[usr.name] falou:<font color=red><b>Nikudan Sensha!"
		if(((VelocidadePontos + ControlePontos + InteligenciaPontos)) < 200)
			return
		usr.NikudanSensha = 1
		usr.overlays += 'tanque de carne.dmi'

mob/personagens/humano
	Bump(mob/personagens/M)
		..()
		if(istype(M,/mob/personagens))
			if(usr.NikudanSensha == 1)
				spawn(10)
					var/ataque = round((((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos) + (usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) / 5))
					var/dano1 = (ataque * 3)
					var/defesa = ((M.VelocidadePontos + M.ControlePontos))
					var/dano2 = (defesa)
					var/dano3 = (dano1 - dano2)
					if(dano3 < 0)
						return
					if(dano3 > dano3)
						M.hp -= round(((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos) / 10))
						M.KO()
					M.hp -= round(dano3 * 1.5)
					M.KO()
obj/bubun
	sparfury2
		icon = 'bubunbaika.dmi'
		icon_state = "sparfury2"
		density = 1
		dir = 4
	sparfury3
		icon = 'bubunbaika.dmi'
		icon_state = "sparfury3"
		density = 1
		dir = 4
	sparfury2x
		icon = 'bubunbaika.dmi'
		icon_state = "sparfury2"
		density = 1
		dir = 8
	sparfury3x
		icon = 'bubunbaika.dmi'
		icon_state = "sparfury3"
		density = 1
		dir = 8
mob/Akimichi/verb/BubunBaikaNoJutsu()
	set category = "Jutsus"
	set name="Bubun Baika no Jutsu"
	if(usr.stamina <= 5)
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.chakra <= 20)
		usr << "Você está sem chakra"
		return
	if(usr.ko == 1)
		usr << "Você está agonizado!"
		return
	usr.icon_state = "selo"
	usr.overlays += /obj/selos/concentrando
	sleep(3)
	usr.overlays -= /obj/selos/concentrando
	usr.overlays += /obj/fumaca/fumaca
	spawn(5)
	usr.overlays -= /obj/fumaca/fumaca
	usr.icon_state = ""
	view(10) << "[usr.name] falou:<font color=red><b>Bubun Baika No Jutsu!"
	usr.chakra -= 20

	if(((VelocidadePontos + ControlePontos + InteligenciaPontos)) < 200)
		return
	if(usr.dir == 4)
		for(var/mob/personagens/M in oview(3))
			if(M.x == usr.x+3)
				usr.icon_state = "bubun"
				var/mob/i = new/obj/bubun/sparfury2(locate(usr.x+1,usr.y,usr.z))
				var/mob/ix = new/obj/bubun/sparfury3(locate(usr.x+2,usr.y,usr.z))
				sleep(8)
				del(i)
				del(ix)
				usr.icon_state = ""
				usr.stamina -= 10

				var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)/10)
				var/dano1 = (ataque * 3)
				var/defesa = ((M.VelocidadePontos + M.ForcaPontos))
				var/dano2 = (defesa)
				var/dano3 = (dano1 - dano2)
				if(dano3 < 0)
					return
				var/danoso = (dano3 * 2)
				M.hp -= danoso

				s_damage(M,danoso,"black")
				M.KO()
	if(usr.dir == 8)
		for(var/mob/personagens/M in oview(3))
			if(M.x == usr.x-2)
				usr.icon_state = "bubun"
				var/mob/i = new/obj/bubun/sparfury2x(locate(usr.x-1,usr.y,usr.z))
				var/mob/ix = new/obj/bubun/sparfury3x(locate(usr.x-2,usr.y,usr.z))
				sleep(8)
				del(i)
				del(ix)
				usr.icon_state = ""
				usr.stamina -= 10

				var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)/10)
				var/dano1 = (ataque * 3)
				var/defesa = ((M.VelocidadePontos + M.ForcaPontos))
				var/dano2 = (defesa)
				var/dano3 = (dano1 - dano2)
				if(dano3 < 0)
					return
				var/danoso = (dano3 * 2)
				M.hp -= danoso

				s_damage(M,danoso,"black")
				M.KO()




obj/tanque
	hari
		icon = 'tanque de carne.dmi'
		icon_state = "kunai"
		density = 0
		layer = MOB_LAYER + 2000


mob/Akimichi/verb/NikudanHariSensha()
	set category = "Jutsus"
	set name="Nikudan Hari Sensha"
	if(usr.stamina <= 20)
		usr << "Você está sem energia!"
		return
	if(usr.Hourengan1 == 0)
		usr << "Você Nao Ingeriu a Primeira Pilula(Hourengan1)!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.chakra <= 40)
		usr << "Você está sem chakra"
		return
	if(usr.ko == 1)
		usr << "Você está agonizado!"
		return
	if(usr.NikudanHariSensha == 1)
		usr.NikudanHariSensha = 0
		usr.overlays -= /obj/tanque/hari
		usr << "Voce Desativou O Nikudan Hari Sensha"
	else
		usr.stamina -= 50
		usr.chakra -= 60
		usr.chakra -= 20
		usr.stamina -= 5
		usr.icon_state = "selo"
		usr.overlays += /obj/selos/concentrando
		sleep(3)
		usr.overlays -= /obj/selos/concentrando
		usr.icon_state = ""
		usr.chakra -= 20
		view(10) << "[usr.name] falou:<font color=blue><b>Nikudan Hari Sensha!"
		if(((VelocidadePontos + ControlePontos + InteligenciaPontos)) < 800)
			return
		usr.NikudanHariSensha = 1
		usr.overlays += /obj/tanque/hari

mob/personagens/humano
	Bump(mob/personagens/M)
		..()
		if(istype(M,/mob/personagens))
			if(usr.NikudanHariSensha == 1)
				spawn(10)
					var/ataque = round((((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos) + (usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) / 2))
					var/dano1 = (ataque * 3)
					var/defesa = ((M.VelocidadePontos + M.ControlePontos))
					var/dano2 = (defesa)
					var/dano3 = (dano1 - dano2)
					if(dano3 < 0)
						return
					if(dano3 > dano3)
						M.hp -= round(((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos) / 7))
						M.KO()
					M.hp -= round(dano3 * 3.5)
					M.KO()