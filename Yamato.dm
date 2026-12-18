mob/var
	aprendeuMokutonNoJutsu
	aprendeuMokutonNoJutsu2
	aprendeuMokutonBunshin
	aprendeuMokutonJubakyEison
	aprendeuMokutonShichuurou
mob/NPCClan
	Yamato
		name = "Yamato"
		icon = 'Mestres.dmi'
		icon_state = "konoha1"
		DblClick()
			set src in oview(2)
			if(usr.sclan == 0 && usr.sclan == 1)
				return
			if(usr.clan != "Senju")
				return
			var/Ninjustu = ((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos))
			if(usr.aprendeuMokutonNoJutsu == 0)
				if(Ninjustu < 350)
					usr << "Você é fraco!"
					return
				usr.aprendeuMokutonNoJutsu = 1
				usr.verbs += /mob/Yamato/verb/MokutonNoJutsu
				usr << "Você aprendeu Mokuton No Jutsu!"
				return
			if(usr.aprendeuMokutonBunshin == 0)
				if(Ninjustu < 600)
					usr << "Você é fraco!"
					return
				usr.aprendeuMokutonBunshin = 1
				usr.verbs += /mob/MokutonBunshin/verb/MokutonBunshinnoJutsu
				usr << "Você aprendeu Mokuton Bunshin!"
				return
			if(usr.aprendeuMokutonNoJutsu2 == 0)
				if(Ninjustu < 850)
					usr << "Você é fraco!"
					return
				usr.aprendeuMokutonNoJutsu2 = 1
				usr.verbs += /mob/Yamato/verb/MokutonNoJutsu2
				usr << "Você aprendeu Mokuton No Jutsu 2!"
				return
			if(usr.aprendeuMokutonJubakyEison == 0)
				if(Ninjustu < 1250)
					usr << "Você é fraco!"
					return
				usr.aprendeuMokutonJubakyEison = 1
				usr.verbs += /mob/Yamato/verb/MokutonJubakyEison
				usr << "Você aprendeu Mokuton Jubaky Eison!"
				return
			if(usr.aprendeuMokutonShichuurou == 0)
				if(Ninjustu < 2000)
					usr << "Você é fraco!"
					return
				usr.aprendeuMokutonShichuurou = 1
				usr.verbs += /mob/Yamato/verb/MokutonShichuurou
				usr << "Você aprendeu Mokuton Shichuurou No Jutsu!"
				return

mob/var
	mokutando = 0
mob/Yamato/verb/MokutonShichuurou()
	set category = "Jutsus"
	set name="Mokuton Shichuurou"
	if(usr.antiflood == 1)
		return
	if(usr.stamina <= 30)
		usr << "Você está sem energia!"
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
	if(usr.mokutando == 1)
		usr << "Você desativou o Mokuton Shichuurou No Jutsu!"
		usr.mokutando = 0
		for(var/obj/mokuton/R in world)
			if(R.dono == usr)
				del(R)
				continue
	else
		var/list/menux = new()
		for(var/mob/personagens/T in view(9))
			menux += T
		for(var/mob/rounnin/T in view(9))
			menux += T
		menux -= usr
		menux += "Nada"
		var/mob/M = input("Mokuton", "Jutsus") in menux
		if(M == "Nada")
			usr.antiflood = 0
			return
		else
			usr.antiflood = 1
			M.move = 0
			usr.move = 0
			usr.mokutando = 1
			usr.icon_state = "sparpunch"
			usr.stamina -= 30

			usr.chakra -= 50

			view(10) << "[usr.name] falou:<font color=red><b>Mokuton Shichuurou No Jutsu!"
			var/obj/Mokuton1 = new/obj/mokuton/Shichuurou(locate(M.x-2,M.y,M.z))
			var/obj/Mokuton2 = new/obj/mokuton/Shichuurou(locate(M.x+2,M.y,M.z))
			var/obj/Mokuton3 = new/obj/mokuton/Shichuurou(locate(M.x,M.y-2,M.z))
			var/obj/Mokuton4 = new/obj/mokuton/Shichuurou(locate(M.x,M.y+2,M.z))
			var/obj/Mokuton5 = new/obj/mokuton/Shichuurou(locate(M.x-1,M.y-1,M.z))
			var/obj/Mokuton6 = new/obj/mokuton/Shichuurou(locate(M.x-1,M.y+1,M.z))
			var/obj/Mokuton7 = new/obj/mokuton/Shichuurou(locate(M.x+1,M.y-1,M.z))
			var/obj/Mokuton8 = new/obj/mokuton/Shichuurou(locate(M.x+1,M.y+1,M.z))
			Mokuton1.dono = usr
			Mokuton2.dono = usr
			Mokuton3.dono = usr
			Mokuton4.dono = usr
			Mokuton5.dono = usr
			Mokuton6.dono = usr
			Mokuton7.dono = usr
			Mokuton8.dono = usr
			sleep(15)
			Mokuton1.icon_state = "parado"
			Mokuton2.icon_state = "parado"
			Mokuton3.icon_state = "parado"
			Mokuton4.icon_state = "parado"
			Mokuton5.icon_state = "parado"
			Mokuton6.icon_state = "parado"
			Mokuton7.icon_state = "parado"
			Mokuton8.icon_state = "parado"
			usr.icon_state = ""
			usr.antiflood = 0
			usr.move = 1
			M.move = 1
			tirarchakra
				if(usr.mokutando == 0)
					return
				if(usr.chakra < 20)
					usr << "Você não tem chakra para manter o Mokuton Shichuurou No Jutsu!"
					del(Mokuton1)
					del(Mokuton2)
					del(Mokuton3)
					del(Mokuton4)
					del(Mokuton5)
					del(Mokuton6)
					del(Mokuton7)
					del(Mokuton8)
					usr.mokutando = 0
					return
				else
					usr.chakra -= 20

					sleep(30)
					goto tirarchakra
			return
obj/mokuton
	Shichuurou
		icon = 'MokutonShichuurouNoJutsu.dmi'
		density = 1
		layer = MOB_LAYER + 2000


mob/Yamato/verb/MokutonNoJutsu()
	set category = "Jutsus"
	set name="Mokuton No Jutsu"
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

	view(10) << "[usr.name] falou:<font color=silver><b>Mokuton No Jutsu !"
	var/list/menux = new()
	for(var/mob/personagens/T in view(5))
		menux += T
	for(var/mob/rounnin/T in view(5))
		menux += T
	menux -= usr
	menux += "Nada"
	var/mob/M = input("Mokuton No Jutsu", "Jutsus") in menux
	if(M == "Nada")
		usr.antiflood = 0
		return
	else
		var/teste = rand(1,1)
		if(teste == 1)
			M.overlays += 'mokutonnojutsu.dmi'
			sleep(20)
			M.overlays -= 'mokutonnojutsu.dmi'
			usr.antiflood = 0
		if(ismob(M))
			var/dano1 = ((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos))
			var/danoso = round((dano1 - (M.VelocidadePontos + M.ForcaPontos)/2.7))
			M.hp -= danoso

			s_damage(M,danoso,"black")
			M.KO()

mob/Yamato/verb/MokutonNoJutsu2()
	set category = "Jutsus"
	set name="Mokuton No Jutsu 2"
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

	view(10) << "[usr.name] falou:<font color=red><b>Mokuton No Jutsu 2!"
	var/list/menux = new()
	for(var/mob/personagens/T in view(5))
		menux += T
	for(var/mob/rounnin/T in view(5))
		menux += T
	menux -= usr
	menux += "Nada"
	var/mob/M = input("Mokuton No Jutsu 2", "Jutsus") in menux
	if(M == "Nada")
		usr.antiflood = 0
		return
	else
		var/obj/Mokutonnojutsu2 = new/obj/mokutonnojutsu/Mokutonnojutsu2(locate(M.x,M.y,M.z))
		M.move = 0
		sleep(8)
		Mokutonnojutsu2.icon_state = "parado"
		sleep(150)
		del(Mokutonnojutsu2)
		M.move = 1
		usr.antiflood = 0
		if(ismob(M))
			var/dano1 = ((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos))
			var/danoso = round((dano1 - (M.VelocidadePontos + M.ForcaPontos)/0.1))
			M.hp -= danoso

			s_damage(M,danoso,"black")
			M.KO()
obj/mokutonnojutsu
	Mokutonnojutsu2
		icon = 'mokutonnojutsu2.dmi'
		layer = MOB_LAYER + 1000
obj/mokutonjubaky
	MokutonJubakyEison
		icon = 'mokutonjubakyeison.dmi'
		layer = MOB_LAYER + 1000
mob/Yamato/verb/MokutonJubakyEison()
	set category = "Jutsus"
	set name="Mokuton Jubaky Eison"
	if(usr.stamina <= 80)
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.chakra <= 95)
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

	view(10) << "[usr.name] falou:<font color=red><b>Mokuton Jubaky Eison!"
	var/list/menux = new()
	for(var/mob/personagens/T in view(5))
		menux += T
	for(var/mob/rounnin/T in view(5))
		menux += T
	menux -= usr
	menux += "Nada"
	var/mob/M = input("Mokuton Jubaky Eison", "Jutsus") in menux
	if(M == "Nada")
		usr.antiflood = 0
		return
	else
		var/obj/MokutonJubakyEison = new/obj/mokutonjubaky/MokutonJubakyEison(locate(M.x,M.y,M.z))
		M.move = 0
		sleep(10)
		MokutonJubakyEison.icon_state = "parado"
		sleep(140)
		del(MokutonJubakyEison)
		M.move = 1
		usr.antiflood = 0
		if(ismob(M))
			var/dano1 = ((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos))
			var/danoso = round((dano1 - (M.VelocidadePontos + M.ForcaPontos)/4))
			M.hp -= danoso

			s_damage(M,danoso,"black")
			M.KO()


mob/var
	MokutonBunshin
obj/MokutonBunshin
	MokutonBunshin
		icon = 'MokutonBushin.dmi'
		icon_state = ""
		density = 1
mob/MokutonBunshin/verb/MokutonBunshinnoJutsu()
	set category = "Jutsus"
	set name="Mokuton Bunshin no Jutsu"
	if(usr.stamina <= 10)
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
	if(usr.MokutonBunshin == 1)
		usr << "Você já está usando essa tecnica!"
		return
	usr.stamina -= 10

	usr.chakra -= 20

	usr.icon_state = "selo"
	usr.overlays += /obj/selos/concentrando
	sleep(3)
	usr.overlays -= /obj/selos/concentrando
	usr.overlays += /obj/fumaca/fumaca
	spawn(5) // A LINHA DO ERERO PORRA KDE ?
	usr.overlays -= /obj/fumaca/fumaca
	usr.icon_state = ""
	usr.chakra -= 30

	view(10) << "[usr.name] falou:<font color=red><b>Mokuton Bunshin no Jutsu!"
	/*for(var/mob/personagens/S in oview(9))
		if(S.usandoSharingan3 == 1)
			S.verbs += /mob/SunaBunshin/verb/SunaBunshinnoJutsu*/
	if(((VelocidadePontos + ControlePontos + InteligenciaPontos)) < 200)
		return
	var/mob/t = new/mob/personagens/clone2(locate(usr.x-1,usr.y,usr.z))
	t.overlays += /obj/MokutonBunshin/MokutonBunshin
	usr.MokutonBunshin = 1
	sleep(20)
	t.icon = usr.icon
	t.overlays = usr.overlays
	t.name = usr.name
	t.MokutonBunshin = 1 // ONDE EO
	t.dono = usr
	usr.verbs += /mob/MokutonBunshin/verb/Norte
	usr.verbs += /mob/MokutonBunshin/verb/Sul
	usr.verbs += /mob/MokutonBunshin/verb/Leste
	usr.verbs += /mob/MokutonBunshin/verb/Oeste
	usr.verbs += /mob/MokutonBunshin/verb/Desfazer
	usr.verbs += /mob/MokutonBunshin/verb/Atacar

mob/MokutonBunshin
	verb/Atacar()
		set category = "Mokutonbunshin"
		set name="Atacar"
		for(var/mob/personagens/clone2/T in world)
			if(T.dono == usr)
				for(var/mob/personagens/M in oview(1,T))
					if(T.dir == 1 && M.y == T.y+1 && M.x == T.x)
						if(M.ko == 1)
							return
						flick("sparfury",T)
						var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)/10)
						var/dano1 = (ataque * 3)
						var/defesa = ((M.VelocidadePontos + M.ForcaPontos))
						var/dano2 = (defesa)
						var/dano3 = (dano1 - dano2)
						if(dano3 < 0)
							return
						if(usr.Jyuuken == 1)
							var/danoso = (dano3 * 5)
							M.hp -= danoso

							s_damage(M,danoso,"black")
							M.KO()
							M.chakra -= rand(1,3)

						else
							var/danoso = (dano3)
							M.hp -= danoso

							s_damage(M,danoso,"black")
							M.KO()
					if(T.dir == 2 && M.y == T.y-1 && M.x == T.x)
						if(M.ko == 1)
							return
						flick("sparfury",T)
						var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)/10)
						var/dano1 = (ataque * 3)
						var/defesa = ((M.VelocidadePontos + M.ForcaPontos))
						var/dano2 = (defesa)
						var/dano3 = (dano1 - dano2)
						if(dano3 < 0)
							return
						if(usr.Jyuuken == 1)
							var/danoso = (dano3 * 5)
							M.hp -= danoso

							s_damage(M,danoso,"black")
							M.KO()
							M.chakra -= rand(1,3)

						else
							var/danoso = (dano3)
							M.hp -= danoso

							s_damage(M,danoso,"black")
							M.KO()
					if(T.dir == 4 && M.x == T.x+1 && M.y == T.y)
						if(M.ko == 1)
							return
						flick("sparfury",T)
						var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)/10)
						var/dano1 = (ataque * 3)
						var/defesa = ((M.VelocidadePontos + M.ForcaPontos))
						var/dano2 = (defesa)
						var/dano3 = (dano1 - dano2)
						if(dano3 < 0)
							return
						if(usr.Jyuuken == 1)
							var/danoso = (dano3 * 5)
							M.hp -= danoso

							s_damage(M,danoso,"black")
							M.KO()
							M.chakra -= rand(1,3)

						else
							var/danoso = (dano3)
							M.hp -= danoso

							s_damage(M,danoso,"black")
							M.KO()
					if(T.dir == 8 && M.x == T.x-1 && M.y == T.y)
						if(M.ko == 1)
							return
						flick("sparfury",T)
						var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)/10)
						var/dano1 = (ataque * 3)
						var/defesa = ((M.VelocidadePontos + M.ForcaPontos))
						var/dano2 = (defesa)
						var/dano3 = (dano1 - dano2)
						if(dano3 < 0)
							return
						if(usr.Jyuuken == 1)
							var/danoso = (dano3 * 5)
							M.hp -= danoso

							s_damage(M,danoso,"black")
							M.KO()
							M.chakra -= rand(1,3)

						else
							var/danoso = (dano3)
							M.hp -= danoso

							s_damage(M,danoso,"black")
							M.KO()
mob/MokutonBunshin/verb/Norte()
	set category = "Mokutonbunshin"
	set name="Norte"
	for(var/mob/personagens/clone2/M in world)
		if(M.MokutonBunshin == 1)
			if(M.dono == usr)
				M.Move(locate(M.x,M.y+1,M.z))
mob/MokutonBunshin/verb/Sul()
	set category = "Mokutonbunshin"
	set name="Sul"
	for(var/mob/personagens/clone2/M in world)
		if(M.MokutonBunshin == 1)
			if(M.dono == usr)
				M.Move(locate(M.x,M.y-1,M.z))
mob/MokutonBunshin/verb/Leste()
	set category = "Mokutonbunshin"
	set name="Leste"
	for(var/mob/personagens/clone2/M in world)
		if(M.MokutonBunshin == 1)
			if(M.dono == usr)
				M.Move(locate(M.x+1,M.y,M.z))
mob/MokutonBunshin/verb/Oeste()
	set category = "Mokutonbunshin"
	set name="Oeste"
	for(var/mob/personagens/clone2/M in world)
		if(M.MokutonBunshin == 1)
			if(M.dono == usr)
				M.Move(locate(M.x-1,M.y,M.z))
mob/MokutonBunshin/verb/Desfazer()
	set category = "Mokutonbunshin"
	set name="Desfazer"
	if(usr.MokutonBunshin == 1)
		usr.verbs -= /mob/MokutonBunshin/verb/Norte
		usr.verbs -= /mob/MokutonBunshin/verb/Sul
		usr.verbs -= /mob/MokutonBunshin/verb/Leste
		usr.verbs -= /mob/MokutonBunshin/verb/Oeste
		usr.verbs -= /mob/MokutonBunshin/verb/Desfazer
		usr.verbs -= /mob/MokutonBunshin/verb/Atacar
		usr.MokutonBunshin = 0
	for(var/mob/personagens/clone2/M in world)
		if(M.MokutonBunshin == 1)
			if(M.dono == usr)
				del(M)
				usr.MokutonBunshin = 0
				usr.verbs -= /mob/MokutonBunshin/verb/Norte
				usr.verbs -= /mob/MokutonBunshin/verb/Sul
				usr.verbs -= /mob/MokutonBunshin/verb/Leste
				usr.verbs -= /mob/MokutonBunshin/verb/Oeste
				usr.verbs -= /mob/MokutonBunshin/verb/Desfazer
				usr.verbs -= /mob/MokutonBunshin/verb/Atacar
