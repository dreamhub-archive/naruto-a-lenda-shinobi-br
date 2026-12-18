mob/var
	aprendeutsuuga
	aprendeugatsuuga
	aprendeugarouga

	aprendeujujinbunshin
mob/NPCClan
	Mizuno
		name = "Mizuno"
		icon = 'Mestres.dmi'
		icon_state = "Inuzuka"
		DblClick()
			set src in oview(2)
			if(usr.sclan == 0 && usr.sclan == 1)
				return
			if(usr.clan != "Inuzuka")
				return
			var/Ninjustu = ((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos))
			if(usr.aprendeutsuuga == 0)
				if(Ninjustu < 250)
					usr << "Você é fraco!"
					return
				usr.aprendeutsuuga= 1
				usr.verbs += /mob/inuzuka/verb/Tsuuga
				usr << "Você aprendeu Tsuuga no Jutsu!"
				return
			if(usr.aprendeugatsuuga == 0)
				if(Ninjustu < 400)
					usr << "Você é fraco!"
					return
				usr.aprendeugatsuuga = 1
				usr.verbs += /mob/inuzuka/verb/Gatsuuga
				usr << "Você aprendeu Gatsuuga no Jutsu!"
				return
			if(usr.aprendeujujinbunshin== 0)
				if(Ninjustu < 600)
					usr << "Você é fraco!"
					return
				usr.aprendeujujinbunshin= 1
				usr.verbs += /mob/inuzuka/verb/jujinbunshin
				usr << "Você aprendeu Jujin bunshin!"
				return
			if(usr.aprendeugarouga == 0)
				if(Ninjustu < 850)
					usr << "Você é fraco!"
					return
				usr.aprendeugarouga= 1
				usr.verbs += /mob/inuzuka/verb/Garouga
				usr << "Você aprendeu Garouga!"
				return
mob
	var
		lifecycle_delay = 10
		movement_probability = 50
		mob/dono
		mob/donoo
		stats

mob/inuzuka/verb/Pegar()
	set category = "Inuzuka"
	set name="Pegar"
	for(var/mob/inuzuka/M in world)
		if(M.dono == usr.name)
			M.stats = "cabeca"
			del(M)
			usr.overlays += 'cachorro_cabeca.dmi'
mob/inuzuka
	verb/Atacar(var/mob/personagens/M in oview(9))
		set category = "Inuzuka"
		set name="Atacar"
		usr.Atacark(M)
mob/inuzuka/verb/Caminhar()
	set category = "Inuzuka"
	set name="Caminhar"
	for(var/mob/inuzuka/M in world)
		if(M.dono == usr.name)
			if(M.stats == "caminhando")
				return
			if(M.stats == "seguindo")
				var/mob/c = new/mob/inuzuka/cachorro(locate(M.x,M.y,M.z))
				c.dono = usr.name
				c.name = usr.nomec
				c.stats = "caminhando"
				usr.overlays -= 'cachorro_cabeca.dmi'
				c.LifeCycle()
				del(M)
				return
	var/mob/t = new/mob/inuzuka/cachorro(locate(usr.x-1,usr.y-1,usr.z))
	t.dono = usr.name
	t.name = usr.nomec
	t.stats = "caminhando"
	usr.overlays -= 'cachorro_cabeca.dmi'
	usr.overlays -= 'cachorro_cabeca.dmi'
	t.LifeCycle()
mob/inuzuka/verb/Seguir()
	set category = "Inuzuka"
	set name="Seguir"
	for(var/mob/inuzuka/M in world)
		if(M.stats == "caminhando")
			if(M.dono == usr.name)
				usr.overlays -= 'cachorro_cabeca.dmi'
				walk_to(M,usr,1,2)
mob/var
	mijado
mob/inuzuka/verb/Farejar()
	set category = "Inuzuka"
	set name="Farejar"
	usr << "Sua localização: [usr.x],[usr.y]"
	for(var/mob/personagens/humano/M in oview(30))
		usr << "Localizacao de [M.name]: [M.x],[M.y]"
mob/inuzuka/verb/Mijar()
	set category = "Inuzuka"
	set name="Mijar"
	if(usr.move==2)
		usr << "Você está travado por um GM!"
		return
	usr << "Sua localização: [usr.x],[usr.y]"
	for(var/mob/personagens/humano/M in oview(1))
		M.mijado = 1
		M.move = 0
		M.client.eye = locate(500,500,2)
		spawn(100)
			M.move = 1
			M.client.eye = locate(usr.x,usr.y,usr.z)

mob/inuzuka
	cachorro
		icon = 'cachorro.dmi'
		icon_state = "cachorro"
		hp = 100
		density = 1
		stats = "seguindo"
		golpeado = 1
		move = 1
mob/inuzuka
	New()
		..()
		spawn(20)
			LifeCycle()
		return
/*mob
	LifeCycle()
		if (client)
			return

		var/action_taken


		if(usr.stats == "caminhando")
			action_taken = 1

		if (action_taken)
			spawn((5))
				LifeCycle()
			return
		..()*/
mob
	proc
		LifeCycle()
			if (client)
				return 1

			if(usr.stats == "caminhando")
				step_rand(src)
				spawn(10)
					LifeCycle()
			if(usr.stats == "seguindo")
				for (var/mob/personagens/M in oview(50))
					if(usr.dono == M.name)
						walk_to(usr,locate(M.x-1,M.y,M.z),32,3)
						return

				spawn(15)
					LifeCycle()

//### Jutsus ###

mob/gatsuuga
	base1
		icon = 'gatsuuga.dmi'
		icon_state = "base"
		density = 1
		dir = 1
		Bump(atom/movable/O)
			var/dano1 = ((dono.VelocidadePontos + dono.ControlePontos + dono.InteligenciaPontos)/100)
			var/danoso = (dano1 * 10)
			O.hp -= danoso


			s_damage(O,danoso,"black")
			KO(O)
			for(var/mob/gatsuuga/M in world)
				if(M.dono == usr.dono)
					del(M)
			del(usr)
	base2
		icon = 'gatsuuga.dmi'
		icon_state = "base"
		density = 1
		dir = 21
		Bump(atom/movable/O)
			var/dano1 = ((dono.VelocidadePontos + dono.ControlePontos + dono.InteligenciaPontos)/100)
			var/danoso = (dano1 * 10)
			O.hp -= danoso


			s_damage(O,danoso,"black")
			KO(O)
			for(var/mob/gatsuuga/M in world)
				if(M.dono == usr.dono)
					del(M)
			del(usr)
	base3
		icon = 'gatsuuga.dmi'
		icon_state = "base"
		density = 1
		dir = 41
		Bump(atom/movable/O)
			var/dano1 = ((dono.VelocidadePontos + dono.ControlePontos + dono.InteligenciaPontos)/100)
			var/danoso = (dano1 * 10)
			O.hp -= danoso


			s_damage(O,danoso,"black")
			KO(O)
			for(var/mob/gatsuuga/M in world)
				if(M.dono == usr.dono)
					del(M)
			del(usr)
	base4
		icon = 'gatsuuga.dmi'
		icon_state = "base"
		density = 1
		dir = 81
		Bump(atom/movable/O)
			var/dano1 = ((dono.VelocidadePontos + dono.ControlePontos + dono.InteligenciaPontos)/100)
			var/danoso = (dano1 * 10)
			O.hp -= danoso


			s_damage(O,danoso,"black")
			KO(O)
			for(var/mob/gatsuuga/M in world)
				if(M.dono == usr.dono)
					del(M)
			del(usr)
	cima1
		icon = 'gatsuuga.dmi'
		icon_state = "baixo"
		density = 1
		dir = 11
		Bump(atom/movable/O)
			var/dano1 = ((dono.VelocidadePontos + dono.ControlePontos + dono.InteligenciaPontos)/100)
			var/danoso = (dano1 * 10)
			O.hp -= danoso


			s_damage(O,danoso,"black")
			KO(O)
			for(var/mob/gatsuuga/M in world)
				if(M.dono == usr.dono)
					del(M)
			del(usr)
	cima2
		icon = 'gatsuuga.dmi'
		icon_state = "cima"
		density = 1
		dir = 21
		Bump(atom/movable/O)
			var/dano1 = ((dono.VelocidadePontos + dono.ControlePontos + dono.InteligenciaPontos)/100)
			var/danoso = (dano1 * 10)
			O.hp -= danoso


			s_damage(O,danoso,"black")
			KO(O)
			for(var/mob/gatsuuga/M in world)
				if(M.dono == usr.dono)
					del(M)
			del(usr)
	baixo1
		icon = 'gatsuuga.dmi'
		icon_state = "baixo"
		density = 1
		dir = 11
		Bump(atom/movable/O)
			var/dano1 = ((dono.VelocidadePontos + dono.ControlePontos + dono.InteligenciaPontos)/100)
			var/danoso = (dano1 * 10)
			O.hp -= danoso


			s_damage(O,danoso,"black")
			KO(O)
			for(var/mob/gatsuuga/M in world)
				if(M.dono == usr.dono)
					del(M)
			del(usr)
	baixo2
		icon = 'gatsuuga.dmi'
		icon_state = "baixo"
		density = 1
		dir = 21
		Bump(atom/movable/O)
			var/dano1 = ((dono.VelocidadePontos + dono.ControlePontos + dono.InteligenciaPontos)/100)
			var/danoso = (dano1 * 10)
			O.hp -= danoso


			s_damage(O,danoso,"black")
			KO(O)
			for(var/mob/gatsuuga/M in world)
				if(M.dono == usr.dono)
					del(M)
			del(usr)
	esquerda
		icon = 'gatsuuga.dmi'
		icon_state = "esquerda"
		density = 1
		dir = 41
		Bump(atom/movable/O)
			var/dano1 = ((dono.VelocidadePontos + dono.ControlePontos + dono.InteligenciaPontos)/100)
			var/danoso = (dano1 * 10)
			O.hp -= danoso


			s_damage(O,danoso,"black")
			KO(O)
			for(var/mob/gatsuuga/M in world)
				if(M.dono == usr.dono)
					del(M)
			del(usr)
	direita
		icon = 'gatsuuga.dmi'
		icon_state = "direita"
		density = 1
		dir = 81
		Bump(atom/movable/O)
			var/dano1 = ((dono.VelocidadePontos + dono.ControlePontos + dono.InteligenciaPontos)/100)
			var/danoso = (dano1 * 10)
			O.hp -= danoso


			s_damage(O,danoso,"black")
			KO(O)
			for(var/mob/gatsuuga/M in world)
				if(M.dono == usr.dono)
					del(M)
			del(usr)
mob/inuzuka/verb/Tsuuga()
	set category = "Jutsus"
	set name="Tsuuga"
	if(usr.move==2)
		usr << "Você está travado por um GM!"
		return
	if(usr.stamina <= 5)
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.chakra <= 25)
		usr << "Você está sem chakra"
		return
	if(usr.ko == 1)
		usr << "Você está agonizado!"
		return
	usr.move=0
	usr.chakra -= 25

	usr.icon_state = "selo"
	usr.overlays += /obj/selos/concentrando
	sleep(3)
	usr.overlays -= /obj/selos/concentrando
	usr.icon_state = ""
	if(((VelocidadePontos + ControlePontos + InteligenciaPontos)) < 150)
		return
	if(usr.dir == 1)
		var/mob/baixo = new/mob/gatsuuga/baixo1(locate(usr.x,usr.y+1,usr.z))
		var/mob/base1 = new/mob/gatsuuga/base1(locate(usr.x,usr.y+2,usr.z))
		sleep(5)
		base1.dono = usr
		baixo.dono = usr
		walk(base1,NORTH)
		walk(baixo,NORTH)
		usr.invisibility = 1
		sleep(25)
		usr.loc = base1.loc
		usr.client.eye = usr.loc
		del(base1)
		del(baixo)
		usr.invisibility = 0
		usr.move = 1
		var/mob/baixox = new/mob/gatsuuga/baixo1(locate(0,0,0))
		var/mob/base1x = new/mob/gatsuuga/base1(locate(0,0,0))
		walk(base1x,NORTH)
		walk(baixox,NORTH)
		for(var/mob/personagens/M in oview(2))
			if(M.y < usr.y)
				var/dano1 = ((VelocidadePontos + ControlePontos + InteligenciaPontos)/100)
				var/dano2 = (dano1 * 15)
				if(dano2 > 350)
					M.hp -= 350

					s_damage(M,350,"black")
					M.KO()
					return
				s_damage(M,dano2,"black")
				M.KO()
	if(usr.dir == 2)
		var/mob/baixo = new/mob/gatsuuga/baixo2(locate(usr.x,usr.y-1,usr.z))
		var/mob/base2 = new/mob/gatsuuga/base1(locate(usr.x,usr.y-2,usr.z))
		sleep(5)
		base2.dono = usr
		baixo.dono = usr
		walk(base2,NORTH)
		walk(baixo,NORTH)
		usr.invisibility = 1
		sleep(25)
		usr.loc = base2.loc
		usr.client.eye = usr.loc
		del(base2)
		del(baixo)
		usr.invisibility = 0
		usr.move = 1
		var/mob/baixox = new/mob/gatsuuga/baixo1(locate(0,0,0))
		var/mob/base2x = new/mob/gatsuuga/base2(locate(0,0,0))
		walk(base2x,NORTH)
		walk(baixox,NORTH)
		for(var/mob/personagens/M in oview(2))
			if(M.y > usr.y)
				var/dano1 = ((VelocidadePontos + ControlePontos + InteligenciaPontos)/100)
				var/dano2 = (dano1 * 15)
				if(dano2 > 350)
					M.hp -= 350

					s_damage(M,350,"black")
					M.KO()
					return
				M.hp -= round(dano2)

				s_damage(M,dano2,"black")
				M.KO()
	if(usr.dir == 4)
		var/mob/baixo = new/mob/gatsuuga/esquerda(locate(usr.x+1,usr.y,usr.z))
		var/mob/base2 = new/mob/gatsuuga/base3(locate(usr.x+2,usr.y,usr.z))
		sleep(5)
		base2.dono = usr
		baixo.dono = usr
		walk(base2,EAST)
		walk(baixo,EAST)
		usr.invisibility = 1
		sleep(25)
		usr.loc = base2.loc
		usr.client.eye = usr.loc
		del(base2)
		del(baixo)
		usr.invisibility = 0
		usr.move = 1
		var/mob/baixox = new/mob/gatsuuga/baixo1(locate(0,0,0))
		var/mob/base2x = new/mob/gatsuuga/base3(locate(0,0,0))
		walk(base2x,EAST)
		walk(baixox,EAST)
		for(var/mob/personagens/M in oview(2))
			if(M.x > usr.x)
				var/dano1 = ((VelocidadePontos + ControlePontos + InteligenciaPontos)/100)
				var/dano2 = (dano1 * 15)
				if(dano2 > 350)
					M.hp -= 350

					s_damage(M,350,"black")
					M.KO()
					return
				M.hp -= round(dano2)

				s_damage(M,dano2,"black")
				M.KO()
	if(usr.dir == 8)
		var/mob/baixo = new/mob/gatsuuga/direita(locate(usr.x-1,usr.y,usr.z))
		var/mob/base2 = new/mob/gatsuuga/base4(locate(usr.x-2,usr.y,usr.z))
		sleep(5)
		base2.dono = usr
		baixo.dono = usr
		walk(base2,WEST)
		walk(baixo,WEST)
		usr.invisibility = 1
		sleep(25)
		usr.loc = base2.loc
		usr.client.eye = usr.loc
		del(base2)
		del(baixo)
		usr.invisibility = 0
		usr.move = 1
		var/mob/baixox = new/mob/gatsuuga/baixo1(locate(0,0,0))
		var/mob/base2x = new/mob/gatsuuga/base4(locate(0,0,0))
		walk(base2x,WEST)
		walk(baixox,WEST)
		for(var/mob/personagens/M in oview(2))
			if(M.x < usr.x)
				var/dano1 = ((VelocidadePontos + ControlePontos + InteligenciaPontos)/100)
				var/dano2 = (dano1 * 15)
				if(dano2 > 350)
					M.hp -= 350

					s_damage(M,350,"black")
					M.KO()
					return
				M.hp -= round(dano2)

				s_damage(M,dano2,"black")
				M.KO()
mob/garouga
	garouga1
		icon = 'garouga.dmi'
		icon_state = "1"
		density = 1
	garouga2
		icon = 'garouga.dmi'
		icon_state = "1"
		density = 1
	garouga3
		icon = 'garouga.dmi'
		icon_state = "1"
		density = 1
	garouga4
		icon = 'garouga.dmi'
		icon_state = "1"
		density = 1
	garouga5
		icon = 'garouga.dmi'
		icon_state = "1"
		density = 1
	garouga6
		icon = 'garouga.dmi'
		icon_state = "1"
		density = 1
	garouga7
		icon = 'garouga.dmi'
		icon_state = "1"
		density = 1
	garouga8
		icon = 'garouga.dmi'
		icon_state = "1"
		density = 1
	garouga9
		icon = 'garouga.dmi'
		icon_state = "1"
		density = 1
mob/inuzuka/verb/Garouga()
	set category = "Jutsus"
	set name="Garouga"
	if(usr.stamina <= 10)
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
	usr.chakra -= 50

	usr.icon_state = "selo"
	usr.overlays += /obj/selos/concentrando
	sleep(3)
	usr.overlays -= /obj/selos/concentrando
	usr.overlays += /obj/fumaca/fumaca
	spawn(5)
	usr.overlays -= /obj/fumaca/fumaca
	usr.icon_state = ""
	if(((VelocidadePontos + ControlePontos + InteligenciaPontos)) < 150)
		return
	/*var/list/menu = new()
	var/list/niguem = "Niguem"
	for(var/mob/personagens/T in oview(3))
		menu += T
	menu += niguem
	var/A = input("Quem você deseja atacar?", "Garouga") in menu
	var/mob/M = A
	if(A == niguem)
		..()
	else
		if(M.mijado != 1)
			return*/
	usr.garouga = 1
	usr.garouga(list(usr.icon,'Garouga.dmi'))
	var/icon/C = usr.icon
	usr.icon = 'xmale.dmi'
	usr.icon_state = ""
	spawn(100)
		usr.icon = C
		usr.overlays -= usr.overlays
		for(var/obj/itens/T in usr.contents)
			if(T.vestida == 1)
				usr.overlays += T.icon
		usr.garouga = 0
mob/var
	jujinbunshin
	garouga
	gatsuuga
mob/inuzuka/verb/jujinbunshin()
	set category = "Inuzuka"
	set name="Jujin Bunshin"
	if(usr.jujinbunshin == 1)
		usr << "Você já está usando Jujin Bunshin!"
	for(var/mob/inuzuka/M in world)
		if(M.dono == usr.name)
			var/icon/iconc = M.icon
			M.icon = usr.icon
			usr.jujinbunshin = 1
			spawn(100)
				M.icon = iconc
				usr.jujinbunshin = 0
mob/inuzuka/verb/Gatsuuga()
	set category = "Jutsus"
	set name="Gatsuuga"
	if(usr.stamina <= 10)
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
	usr.chakra -= 50

	usr.icon_state = "selo"
	usr.overlays += /obj/selos/concentrando
	sleep(3)
	usr.overlays -= /obj/selos/concentrando
	usr.overlays += /obj/fumaca/fumaca
	spawn(5)
	usr.overlays -= /obj/fumaca/fumaca
	usr.icon_state = ""
	if(((VelocidadePontos + ControlePontos + InteligenciaPontos)) < 150)
		return
	/*var/list/menu = new()
	var/list/niguem = "Niguem"
	for(var/mob/personagens/T in oview(3))
		menu += T
	menu += niguem
	var/A = input("Quem você deseja atacar?", "Garouga") in menu
	var/mob/M = A
	if(A == niguem)
		..()
	else
		if(M.mijado != 1)
			return*/
	usr.gatsuuga = 1
	usr.garouga(list(usr.icon,'Garouga.dmi'))
	var/icon/C = usr.icon
	usr.icon = 'xmale.dmi'
	usr.icon_state = ""
	spawn(100)
		usr.gatsuuga = 0
		usr.icon = C
		usr.overlays -= usr.overlays
		for(var/obj/itens/T in usr.contents)
			if(T.vestida == 1)
				usr.overlays += T.icon
	for(var/mob/inuzuka/M in world)
		if(M.dono == usr.name)
			usr.garouga(list(M.icon,'Garouga.dmi'))
			var/icon/G = M.icon
			M.icon = 'xmale.dmi'
			M.icon_state = ""
			spawn(100)
				M.icon = G
				M.overlays -= M.overlays
				for(var/obj/itens/T in M.contents)
					if(T.vestida == 1)
						M.overlays += T.icon
