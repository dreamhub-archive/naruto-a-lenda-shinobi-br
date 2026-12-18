obj/medicos
	medic
		icon = 'medic.dmi'
		icon_state = ""
		density = 0
		layer = MOB_LAYER + 2000
	medic2
		icon = 'medic2.dmi'
		icon_state = ""
		density = 0
		layer = MOB_LAYER + 2000
	medic6
		icon = 'medic3.dmi'
		icon_state = ""
		density = 0
		layer = MOB_LAYER + 2000
	medic4
		icon = 'medic4.dmi'
		icon_state = ""
		density = 0
		layer = MOB_LAYER + 2000
	medic5
		icon = 'medic5.dmi'
		icon_state = ""
		density = 0
		layer = MOB_LAYER + 2000
mob/Medicos/verb/Chiyute1()
	set category = "Jutsus"
	set name="Chiyute no Justu Nivel 1"
	if(usr.stamina <= 10)
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.chakra <= 30)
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
	view(10) << "[usr.name] falou:<font color=green><b>Chiyute no Justu!"
	if(((VelocidadePontos + ControlePontos + InteligenciaPontos)) < 100)
		return
	if(usr.dir == 1)
		for(var/mob/personagens/M in oview(1))
			if(M.y == usr.y+1)
				if(M.hp >= M.hpmax)
					usr << "Ele ja esta curado!"
					return
				if(M.hp == M.hpmax)
					usr << "Ele ja esta curado!"
					return
				usr.icon_state = "sparpunch"
				usr.move = 0
				M.move = 0
				usr.overlays += /obj/medicos/medic
				sleep(40)
				usr.overlays -= /obj/medicos/medic
				usr.move = 1
				M.move = 1
				usr.icon_state = ""
				usr.stamina -= 10
				usr.chakra -= 30
				M.hp += 30
				if(M.hp > M.hpmax)
					M.hp = M.hpmax
						return
	if(usr.dir == 2)
		for(var/mob/personagens/M in oview(1))
			if(M.y == usr.y-1)
				if(M.hp >= M.hpmax)
					usr << "Ele ja esta curado!"
					return
				if(M.hp == M.hpmax)
					usr << "Ele ja esta curado!"
					return
				usr.icon_state = "sparpunch"
				usr.move = 0
				M.move = 0
				usr.overlays += /obj/medicos/medic
				sleep(40)
				usr.overlays -= /obj/medicos/medic
				usr.move = 1
				M.move = 1
				usr.icon_state = ""
				usr.stamina -= 10
				usr.chakra -= 30
				M.hp += 30
				if(M.hp > M.hpmax)
					M.hp = M.hpmax
						return
	if(usr.dir == 4)
		for(var/mob/personagens/M in oview(1))
			if(M.x == usr.x+1)
				if(M.hp >= M.hpmax)
					usr << "Ele ja esta curado!"
					return
				if(M.hp == M.hpmax)
					usr << "Ele ja esta curado!"
					return
				usr.icon_state = "sparpunch"
				usr.move = 0
				M.move = 0
				usr.overlays += /obj/medicos/medic
				sleep(40)
				usr.overlays -= /obj/medicos/medic
				usr.move = 1
				M.move = 1
				usr.icon_state = ""
				usr.stamina -= 10
				usr.chakra -= 30
				M.hp += 30
				if(M.hp > M.hpmax)
					M.hp = M.hpmax
						return
	if(usr.dir == 8)
		for(var/mob/personagens/M in oview(1))
			if(M.x == usr.x-1)
				if(M.hp >= M.hpmax)
					usr << "Ele ja esta curado!"
					return
				if(M.hp == M.hpmax)
					usr << "Ele ja esta curado!"
					return
				usr.icon_state = "sparpunch"
				usr.move = 0
				M.move = 0
				usr.overlays += /obj/medicos/medic
				sleep(40)
				usr.overlays -= /obj/medicos/medic
				usr.move = 1
				M.move = 1
				usr.icon_state = ""
				usr.stamina -= 10
				usr.chakra -= 30
				M.hp += 30
				if(M.hp > M.hpmax)
					M.hp = M.hpmax
						return

mob/Medicos/verb/Chiyute2()
	set category = "Jutsus"
	set name="Chiyute no Justu Nivel 2"
	if(usr.stamina <= 20)
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.chakra <= 50)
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
	view(10) << "[usr.name] falou:<font color=green><b>Chiyute no Justu!"
	if(((VelocidadePontos + ControlePontos + InteligenciaPontos)) < 150)
		return
	if(usr.dir == 1)
		for(var/mob/personagens/M in oview(1))
			if(M.y == usr.y+1)
				if(M.hp >= M.hpmax)
					usr << "Ele ja esta curado!"
					return
				if(M.hp == M.hpmax)
					usr << "Ele ja esta curado!"
					return
				usr.icon_state = "sparpunch"
				usr.move = 0
				M.move = 0
				usr.overlays += /obj/medicos/medic
				sleep(40)
				usr.overlays -= /obj/medicos/medic
				usr.move = 1
				M.move = 1
				usr.icon_state = ""
				usr.stamina -= 20
				usr.chakra -= 50
				M.hp += 80
				M.chakra += 40
				M.stamina += 20
				if(M.hp > M.hpmax)
					M.hp = M.hpmax
						return
				if(M.chakra > M.chakramax)
					M.chakra = M.chakramax
						return
				if(M.stamina > M.maxstamina)
					M.stamina = M.maxstamina
						return
	if(usr.dir == 2)
		for(var/mob/personagens/M in oview(1))
			if(M.y == usr.y-1)
				if(M.hp >= M.hpmax)
					usr << "Ele ja esta curado!"
					return
				if(M.hp == M.hpmax)
					usr << "Ele ja esta curado!"
					return
				usr.icon_state = "sparpunch"
				usr.move = 0
				M.move = 0
				usr.overlays += /obj/medicos/medic
				sleep(40)
				usr.overlays -= /obj/medicos/medic
				usr.move = 1
				M.move = 1
				usr.icon_state = ""
				usr.stamina -= 20
				usr.chakra -= 50
				M.hp += 80
				M.chakra += 40
				M.stamina += 20
				if(M.hp > M.hpmax)
					M.hp = M.hpmax
						return
				if(M.chakra > M.chakramax)
					M.chakra = M.chakramax
						return
				if(M.stamina > M.maxstamina)
					M.stamina = M.maxstamina
						return
	if(usr.dir == 4)
		for(var/mob/personagens/M in oview(1))
			if(M.x == usr.x+1)
				if(M.hp >= M.hpmax)
					usr << "Ele ja esta curado!"
					return
				if(M.hp == M.hpmax)
					usr << "Ele ja esta curado!"
					return
				usr.icon_state = "sparpunch"
				usr.move = 0
				M.move = 0
				usr.overlays += /obj/medicos/medic
				sleep(40)
				usr.overlays -= /obj/medicos/medic
				usr.move = 1
				M.move = 1
				usr.icon_state = ""
				usr.stamina -= 20
				usr.chakra -= 50
				M.hp += 80
				M.chakra += 40
				M.stamina += 20
				if(M.hp > M.hpmax)
					M.hp = M.hpmax
						return
				if(M.chakra > M.chakramax)
					M.chakra = M.chakramax
						return
				if(M.stamina > M.maxstamina)
					M.stamina = M.maxstamina
						return
	if(usr.dir == 8)
		for(var/mob/personagens/M in oview(1))
			if(M.x == usr.x-1)
				if(M.hp >= M.hpmax)
					usr << "Ele ja esta curado!"
					return
				if(M.hp == M.hpmax)
					usr << "Ele ja esta curado!"
					return
				usr.icon_state = "sparpunch"
				usr.move = 0
				M.move = 0
				usr.overlays += /obj/medicos/medic
				sleep(40)
				usr.overlays -= /obj/medicos/medic
				usr.move = 1
				M.move = 1
				usr.icon_state = ""
				usr.stamina -= 20
				usr.chakra -= 50
				M.hp += 80
				M.chakra += 40
				M.stamina += 20
				if(M.hp > M.hpmax)
					M.hp = M.hpmax
						return
				if(M.chakra > M.chakramax)
					M.chakra = M.chakramax
						return
				if(M.stamina > M.maxstamina)
					M.stamina = M.maxstamina
						returnx
						return

mob/Medicos/verb/Chiyute3()
	set category = "Jutsus"
	set name="Chiyute no Justu Nivel 3"
	if(usr.stamina <= 100)
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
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
	usr.icon_state = "selo"
	usr.overlays += /obj/selos/concentrando
	sleep(3)
	usr.overlays -= /obj/selos/concentrando
	usr.overlays += /obj/fumaca/fumaca
	spawn(5)
	usr.overlays -= /obj/fumaca/fumaca
	usr.icon_state = ""
	view(10) << "[usr.name] falou:<font color=green><b>Chiyute no Justu!"
	if(((VelocidadePontos + ControlePontos + InteligenciaPontos)) < 200)
		return
	if(usr.dir == 1)
		for(var/mob/personagens/M in oview(1))
			if(M.y == usr.y+1)
				if(M.hp >= M.hpmax)
					usr << "Ele ja esta curado!"
					return
				if(M.hp == M.hpmax)
					usr << "Ele ja esta curado!"
					return
				usr.icon_state = "sparpunch"
				usr.move = 0
				M.move = 0
				usr.overlays += /obj/medicos/medic6
				sleep(40)
				usr.overlays -= /obj/medicos/medic6
				usr.move = 1
				M.move = 1
				usr.icon_state = ""
				usr.stamina -= 30
				usr.chakra -= 80
				M.hp += 300
				M.chakra += 300
				M.stamina += 300
				if(M.hp > M.hpmax)
					M.hp = M.hpmax
						return
				if(M.chakra > M.chakramax)
					M.chakra = M.chakramax
						return
				if(M.stamina > M.maxstamina)
					M.stamina = M.maxstamina
						return
	if(usr.dir == 2)
		for(var/mob/personagens/M in oview(1))
			if(M.y == usr.y-1)
				if(M.hp >= M.hpmax)
					usr << "Ele ja esta curado!"
					return
				if(M.hp == M.hpmax)
					usr << "Ele ja esta curado!"
					return
				usr.icon_state = "sparpunch"
				usr.move = 0
				M.move = 0
				usr.overlays += /obj/medicos/medic6
				sleep(40)
				usr.overlays -= /obj/medicos/medic6
				usr.move = 1
				M.move = 1
				usr.icon_state = ""
				usr.stamina -= 30
				usr.chakra -= 80
				M.hp += 300
				M.chakra += 300
				M.stamina += 300
				if(M.hp > M.hpmax)
					M.hp = M.hpmax
						return
				if(M.chakra > M.chakramax)
					M.chakra = M.chakramax
						return
				if(M.stamina > M.maxstamina)
					M.stamina = M.maxstamina
						return
	if(usr.dir == 4)
		for(var/mob/personagens/M in oview(1))
			if(M.x == usr.x+1)
				if(M.hp >= M.hpmax)
					usr << "Ele ja esta curado!"
					return
				if(M.hp == M.hpmax)
					usr << "Ele ja esta curado!"
					return
				usr.icon_state = "sparpunch"
				usr.move = 0
				M.move = 0
				usr.overlays += /obj/medicos/medic6
				sleep(40)
				usr.overlays -= /obj/medicos/medic6
				usr.move = 1
				M.move = 1
				usr.icon_state = ""
				usr.stamina -= 30
				usr.chakra -= 80
				M.hp += 300
				M.chakra += 300
				M.stamina += 300
				if(M.hp > M.hpmax)
					M.hp = M.hpmax
						return
				if(M.chakra > M.chakramax)
					M.chakra = M.chakramax
						return
				if(M.stamina > M.maxstamina)
					M.stamina = M.maxstamina
						return
	if(usr.dir == 8)
		for(var/mob/personagens/M in oview(1))
			if(M.x == usr.x-1)
				if(M.hp >= M.hpmax)
					usr << "Ele ja esta curado!"
					return
				if(M.hp == M.hpmax)
					usr << "Ele ja esta curado!"
					return
				usr.icon_state = "sparpunch"
				usr.move = 0
				M.move = 0
				usr.overlays += /obj/medicos/medic6
				sleep(40)
				usr.overlays -= /obj/medicos/medic6
				usr.move = 1
				M.move = 1
				usr.icon_state = ""
				usr.stamina -= 30
				usr.chakra -= 80
				M.hp += 300
				M.chakra += 300
				M.stamina += 300
				if(M.hp > M.hpmax)
					M.hp = M.hpmax
						return
				if(M.chakra > M.chakramax)
					M.chakra = M.chakramax
						return
				if(M.stamina > M.maxstamina)
					M.stamina = M.maxstamina
						return

mob/Medicos/verb/Shousen()
	set category = "Jutsus"
	set name="Shousen"
	if(usr.stamina <= 10)
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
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
	usr.icon_state = "selo"
	usr.overlays += /obj/selos/concentrando
	sleep(3)
	usr.overlays += /obj/fumaca/fumaca
	spawn(5)
	usr.overlays -= /obj/fumaca/fumaca
	usr.overlays -= /obj/selos/concentrando
	usr.icon_state = ""
	view(10) << "[usr.name] falou:<font color=green><b>Shousen!"
	if(((VelocidadePontos + ControlePontos + InteligenciaPontos)) < 250)
		return
	if(usr.hp >= usr.hpmax)
		usr << "Você ja esta curado!"
		return
	if(usr.hp == usr.hpmax)
		usr << "Você ja esta curado!"
		return
	usr.move = 0
	usr.icon_state = "selo"
	usr.overlays += /obj/selos/tigre
	usr.overlays += /obj/medicos/medic4
	sleep(40)
	usr.overlays -= /obj/medicos/medic4
	usr.overlays -= /obj/selos/tigre
	usr.move = 1
	usr.icon_state = ""
	usr.stamina -= 10
	usr.chakra -= 60
	spawn(30)
		usr.hp += 150
		if(usr.hp > usr.hpmax)
			usr.hp = usr.hpmax
				return
mob/Medicos/verb/Shousen2()
	set category = "Jutsus"
	set name="Shousen 2"
	if(usr.stamina <= 10)
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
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
	usr.icon_state = "selo"
	usr.overlays += /obj/selos/concentrando
	sleep(3)
	usr.overlays += /obj/fumaca/fumaca
	spawn(5)
	usr.overlays -= /obj/fumaca/fumaca
	usr.overlays -= /obj/selos/concentrando
	usr.icon_state = ""
	view(10) << "[usr.name] falou:<font color=green><b>Shousen 2!"
	if(((VelocidadePontos + ControlePontos + InteligenciaPontos)) < 250)
		return
	if(usr.hp >= usr.hpmax)
		usr << "Você ja esta curado!"
		return
	if(usr.hp == usr.hpmax)
		usr << "Você ja esta curado!"
		return
	usr.move = 0
	usr.icon_state = "selo"
	usr.overlays += /obj/selos/tigre
	usr.overlays += /obj/medicos/medic4
	sleep(40)
	usr.overlays -= /obj/medicos/medic4
	usr.overlays -= /obj/selos/tigre
	usr.move = 1
	usr.icon_state = ""
	usr.stamina -= 10
	usr.chakra -= 60
	spawn(30)
		usr.hp += 250
		usr.chakra += 100
		if(usr.hp > usr.hpmax)
			usr.hp = usr.hpmax
				return
	for(var/mob/personagens/M in oview(1))
		M.hp -= rand(1,10)
		M.chakra -= rand(1,10)
		M.stamina -= rand(1,10)

mob/Medicos/verb/ChuusuuseiBiribiri()
	set category = "Jutsus"
	set name="Chuusuusei Biribiri"
	if(usr.stamina <= 50)
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.chakra <= 75)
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
	view(10) << "[usr.name] falou:<font color=silver><b>Chuusuusei Biribiri!"
	var/list/menux = new()
	for(var/mob/personagens/T in view(5))
		menux += T
	for(var/mob/rounnin/T in view(5))
		menux += T
	menux -= usr
	menux += "Nada"
	var/mob/M = input("Chuusuusei Biribiri", "Jutsus") in menux
	if(M == "Nada")
		usr.antiflood = 0
		return
	else
		var/teste = rand(1,1)
		if(teste == 1)
			usr.x = M:x
			usr.y = M:y+1
			usr.z = M:z
			M.overlays += 'biribiri.dmi'
			M.move = 0
			sleep(11)
			M.overlays -= 'biribiri.dmi'
			sleep(70)
			M.move = 1
			usr.antiflood = 0
		if(ismob(M))
			var/dano1 = ((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos))
			var/danoso = round((dano1 - (M.VelocidadePontos + M.ForcaPontos)/0.4))
			M.hp -= danoso
			s_damage(M,danoso,"black")
			M.KO()

mob/Medicos/verb/Dekopin()
	set category = "Jutsus"
	set name="Dekopin"
	if(usr.stamina <= 50)
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.chakra <= 90)
		usr << "Você está sem chakra"
		return
	if(usr.ko == 1)
		usr << "Você está agonizado!"
		return
	view(10) << "[usr.name] falou:<font color=blue><b>Dekopin!"
	if(((VelocidadePontos + ControlePontos + InteligenciaPontos)) < 300)
		return
	if(usr.dir == 1)
		for(var/mob/personagens/M in oview(1))
			if(M.y == usr.y+1)
				usr.overlays += 'jyuuken.dmi'
				usr.icon_state = "sparfury"
				sleep(11)
				usr.overlays -= 'jyuuken.dmi'
				usr.icon_state = ""
				M.hp = M.hp/2
				spawn(20)
					M.chakra -= 20
					usr.chakra += 20
	if(usr.dir == 2)
		for(var/mob/personagens/M in oview(1))
			if(M.y == usr.y-1)
				usr.overlays += 'jyuuken.dmi'
				usr.icon_state = "sparfury"
				sleep(11)
				usr.overlays -= 'jyuuken.dmi'
				usr.icon_state = ""
				M.hp = M.hp/2
				spawn(20)
					M.chakra -= 20
					usr.chakra += 20
	if(usr.dir == 4)
		for(var/mob/personagens/M in oview(1))
			if(M.x == usr.x+1)
				usr.overlays += 'jyuuken.dmi'
				usr.icon_state = "sparfury"
				sleep(11)
				usr.overlays -= 'jyuuken.dmi'
				usr.icon_state = ""
				M.hp = M.hp/2
				spawn(20)
					M.chakra -= 20
					usr.chakra += 20
	if(usr.dir == 8)
		for(var/mob/personagens/M in oview(1))
			if(M.x == usr.x-1)
				usr.overlays += 'jyuuken.dmi'
				usr.icon_state = "sparfury"
				sleep(11)
				usr.overlays -= 'jyuuken.dmi'
				usr.icon_state = ""
				M.hp = M.hp/2
				spawn(20)
					M.chakra -= 20
					usr.chakra += 20

mob/Medicos/verb/ChakranoMesu()
	set category = "Jutsus"
	set name="Chakra no Mesu"
	if(usr.stamina <= 10)
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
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
	usr.icon_state = "selo"
	usr.overlays += /obj/selos/concentrando
	sleep(3)
	usr.overlays += /obj/fumaca/fumaca
	spawn(5)
	usr.overlays -= /obj/fumaca/fumaca
	usr.overlays -= /obj/selos/concentrando
	usr.icon_state = ""
	view(10) << "[usr.name] falou:<font color=green><b>Chakra no Mesu!"
	if(((VelocidadePontos + ControlePontos + InteligenciaPontos)) < 300)
		return
	if(usr.dir == 1)
		for(var/mob/personagens/M in oview(1))
			if(M.y == usr.y+1)
				usr.icon_state = "sparpunch"
				usr.move = 0
				usr.overlays += /obj/medicos/medic5
				sleep(3)
				usr.overlays -= /obj/medicos/medic5
				usr.move = 1
				usr.icon_state = ""
				usr.stamina -= 20
				usr.chakra -= 100
				M.move = 0
				spawn(150)
					M.chakra -= 20
					usr.chakra += 20
					M.hp -= 50
					s_damage(M,50,"black")
					usr.hp += 50
					M.move = 1
	if(usr.dir == 2)
		for(var/mob/personagens/M in oview(1))
			if(M.y == usr.y-1)
				usr.icon_state = "sparpunch"
				usr.move = 0
				usr.overlays += /obj/medicos/medic5
				sleep(3)
				usr.overlays -= /obj/medicos/medic5
				usr.move = 1
				usr.icon_state = ""
				usr.stamina -= 20
				usr.chakra -= 100
				M.move = 0
				spawn(150)
					M.chakra -= 20
					usr.chakra += 20
					M.hp -= 50
					s_damage(M,50,"black")
					usr.hp += 50
					M.move = 1
	if(usr.dir == 4)
		for(var/mob/personagens/M in oview(1))
			if(M.x == usr.x+1)
				usr.icon_state = "sparpunch"
				usr.move = 0
				usr.overlays += /obj/medicos/medic5
				sleep(3)
				usr.overlays -= /obj/medicos/medic5
				usr.move = 1
				usr.icon_state = ""
				usr.stamina -= 20
				usr.chakra -= 100
				M.move = 0
				spawn(150)
					M.chakra -= 20
					usr.chakra += 20
					M.hp -= 50
					s_damage(M,50,"black")
					usr.hp += 50
					M.move = 1
	if(usr.dir == 8)
		for(var/mob/personagens/M in oview(1))
			if(M.x == usr.x-1)
				usr.icon_state = "sparpunch"
				usr.move = 0
				usr.overlays += /obj/medicos/medic5
				sleep(3)
				usr.overlays -= /obj/medicos/medic5
				usr.move = 1
				usr.icon_state = ""
				usr.stamina -= 20
				usr.chakra -= 100
				M.move = 0
				spawn(150)
					M.chakra -= 20
					usr.chakra += 20
					M.hp -= 50
					s_damage(M,50,"black")
					usr.hp += 50
					M.move = 1
mob/Medicos/verb/ChakranoMesu2()
	set category = "Jutsus"
	set name="Chakra no Mesu 2"
	if(usr.stamina <= 20)
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.chakra <= 100)
		usr << "Você está sem chakra"
		return
	if(usr.ko == 1)
		usr << "Você está agonizado!"
		return
	usr.icon_state = "selo"
	usr.overlays += /obj/selos/concentrando
	sleep(3)
	usr.overlays += /obj/fumaca/fumaca
	spawn(5)
	usr.overlays -= /obj/fumaca/fumaca
	usr.overlays -= /obj/selos/concentrando
	usr.icon_state = ""
	view(10) << "[usr.name] falou:<font color=green><b>Chakra no Mesu 2!"
	if(((VelocidadePontos + ControlePontos + InteligenciaPontos)) < 300)
		return
	if(usr.dir == 1)
		for(var/mob/personagens/M in oview(1))
			if(M.y == usr.y+1)
				usr.icon_state = "sparpunch"
				usr.move = 0
				usr.overlays += /obj/medicos/medic5
				sleep(3)
				usr.overlays -= /obj/medicos/medic5
				usr.move = 1
				usr.icon_state = ""
				usr.stamina -= 20
				usr.chakra -= 100
				M.move = 0
				spawn(200)
					M.chakra -= 300
					usr.chakra += 250
					M.hp -= 300
					s_damage(M,300,"black")
					usr.hp += 250
					M.move = 1
	if(usr.dir == 2)
		for(var/mob/personagens/M in oview(1))
			if(M.y == usr.y-1)
				usr.icon_state = "sparpunch"
				usr.move = 0
				usr.overlays += /obj/medicos/medic5
				sleep(3)
				usr.overlays -= /obj/medicos/medic5
				usr.move = 1
				usr.icon_state = ""
				usr.stamina -= 20
				usr.chakra -= 100
				M.move = 0
				spawn(200)
					M.chakra -= 300
					usr.chakra += 250
					M.hp -= 300
					s_damage(M,300,"black")
					usr.hp += 250
					M.move = 1
	if(usr.dir == 4)
		for(var/mob/personagens/M in oview(1))
			if(M.x == usr.x+1)
				usr.icon_state = "sparpunch"
				usr.move = 0
				usr.overlays += /obj/medicos/medic5
				sleep(3)
				usr.overlays -= /obj/medicos/medic5
				usr.move = 1
				usr.icon_state = ""
				usr.stamina -= 20
				usr.chakra -= 100
				M.move = 0
				spawn(200)
					M.chakra -= 300
					usr.chakra += 250
					M.hp -= 300
					s_damage(M,300,"black")
					usr.hp += 250
					M.move = 1
	if(usr.dir == 8)
		for(var/mob/personagens/M in oview(1))
			if(M.x == usr.x-1)
				usr.icon_state = "sparpunch"
				usr.move = 0
				usr.overlays += /obj/medicos/medic5
				sleep(3)
				usr.overlays -= /obj/medicos/medic5
				usr.move = 1
				usr.icon_state = ""
				usr.stamina -= 20
				usr.chakra -= 100
				M.move = 0
				spawn(200)
					M.chakra -= 300
					usr.chakra += 250
					M.hp -= 300
					s_damage(M,300,"black")
					usr.hp += 250
					M.move = 1