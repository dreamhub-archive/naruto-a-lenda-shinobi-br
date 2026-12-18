
obj
	hp/HP
		icon = 'hp.dmi'
		icon_state = "100"
		layer = MOB_LAYER+10011
		New(client/C) screen_loc = "4,1", C.screen+=src
	chakra/Chakra
		icon = 'chakra.dmi'
		icon_state = "100"
		layer = MOB_LAYER+10011
		New(client/C) screen_loc = "4,1", C.screen+=src
	stamina/Stamina
		icon = 'stamina.dmi'
		icon_state = "100"
		layer = MOB_LAYER+10011
		New(client/C) screen_loc = "4,1", C.screen+=src
mob
	proc/Verificar()
		if(usr == null)
			return
		for(var/obj/hp/O in usr.client.screen)
			var/iconstate = round((usr.hp / usr.hpmax) * 100)
			O.icon_state = "[iconstate]"
		spawn(100)
			Verificar(usr)
	proc/Verificar1()
		if(usr == null)
			return
		for(var/obj/chakra/O in usr.client.screen)
			var/iconstate = round((usr.chakra / usr.chakramax) * 100)
			O.icon_state = "[iconstate]"
		spawn(100)
			Verificar1(usr)
	proc/Verificar2()
		if(usr == null)
			return
		for(var/obj/stamina/O in usr.client.screen)
			var/iconstate = round((usr.stamina / usr.maxstamina) * 100)
			O.icon_state = "[iconstate]"
		spawn(100)
			Verificar2(usr)
mob/var/socar_delay = 0
mob/var/concentrar = 0
obj
	x1
		icon = 'Barra.dmi'
		icon_state = "1"
		layer = MOB_LAYER+10010
		New(client/C) screen_loc = "1,1", C.screen+=src
	x2
		icon = 'Barra.dmi'
		icon_state = "2"
		layer = MOB_LAYER+10010
		New(client/C) screen_loc = "2,1", C.screen+=src
	x3
		icon = 'Barra.dmi'
		icon_state = "3"
		layer = MOB_LAYER+10010
		New(client/C) screen_loc = "3,1", C.screen+=src
	x4
		icon = 'Barra.dmi'
		icon_state = "4"
		layer = MOB_LAYER+10010
		New(client/C) screen_loc = "4,1", C.screen+=src
	x5
		icon = 'Barra.dmi'
		icon_state = "5"
		layer = MOB_LAYER+10010
		New(client/C) screen_loc = "5,1", C.screen+=src
	x6
		icon = 'Barra.dmi'
		icon_state = "6"
		layer = MOB_LAYER+10010
		New(client/C) screen_loc = "6,1", C.screen+=src
	x7
		icon = 'Barra.dmi'
		icon_state = "7"
		layer = MOB_LAYER+10010
		New(client/C) screen_loc = "7,1", C.screen+=src
	x8
		icon = 'Barra.dmi'
		icon_state = "8"
		layer = MOB_LAYER+10010
		New(client/C) screen_loc = "8,1", C.screen+=src
	x9
		icon = 'Barra.dmi'
		icon_state = "9"
		layer = MOB_LAYER+10010
		New(client/C) screen_loc = "9,1", C.screen+=src
	x10
		icon = 'Barra.dmi'
		icon_state = "10"
		layer = MOB_LAYER+10010
		New(client/C) screen_loc = "10,1", C.screen+=src
	Atacar
		icon = 'Barra.dmi'
		icon_state = "18"
		layer = MOB_LAYER+10010
		New(client/C) screen_loc = "18,1", C.screen+=src
		Click()
			if(usr.stamina <= 5)
				usr << "Você está cansado!"
				return
			if(usr.descansando == 1)
				usr << "Você está descansando!"
				return
			if(usr.ko == 1)
				usr << "Você está agonizado!"
				return

			if(usr.socar_delay == 1)
				spawn(1)usr.socar_delay = 0
				return
			else
				usr.socar_delay = 1
				usr.fazendo = 0
				usr.icon_state = ""
				spawn(2)usr.socar_delay = 0
			view(9) << sound('ff85a338.wav')
			for(var/mob/personagens/clone/M in oview(1))
				if(usr.dir == 1 && M.y == usr.y+1 && M.x == usr.x)
					M.overlays += /obj/fumaca/fumaca
					sleep(4)
					M.overlays -= /obj/fumaca/fumaca
					del M
					return
				if(usr.dir == 2 && M.y == usr.y-1 && M.x == usr.x)
					M.overlays += /obj/fumaca/fumaca
					sleep(4)
					M.overlays -= /obj/fumaca/fumaca
					del M
					return
				if(usr.dir == 4 && M.x == usr.x+1 && M.y == usr.y)
					M.overlays += /obj/fumaca/fumaca
					sleep(4)
					M.overlays -= /obj/fumaca/fumaca
					del M
					return
				if(usr.dir == 8 && M.x == usr.x-1 && M.y == usr.y)
					M.overlays += /obj/fumaca/fumaca
					sleep(4)
					M.overlays -= /obj/fumaca/fumaca
					del M
					return
			for(var/mob/personagens/clone3/M in oview(1))
				if(usr.dir == 1 && M.y == usr.y+1 && M.x == usr.x)
					M.overlays += /obj/fumaca/fumaca
					sleep(4)
					M.overlays -= /obj/fumaca/fumaca
					del M
					return
				if(usr.dir == 2 && M.y == usr.y-1 && M.x == usr.x)
					M.overlays += /obj/fumaca/fumaca
					sleep(4)
					M.overlays -= /obj/fumaca/fumaca
					del M
					return
				if(usr.dir == 4 && M.x == usr.x+1 && M.y == usr.y)
					M.overlays += /obj/fumaca/fumaca
					sleep(4)
					M.overlays -= /obj/fumaca/fumaca
					del M
					return
				if(usr.dir == 8 && M.x == usr.x-1 && M.y == usr.y)
					M.overlays += /obj/fumaca/fumaca
					sleep(4)
					M.overlays -= /obj/fumaca/fumaca
					del M
					return
			for(var/mob/akatsuki/M in oview(1))
				if(M.donoo != usr)
					return
				if(usr.dir == 1 && M.y == usr.y+1 && M.x == usr.x)
					if(M.ko == 1)
						return
					flick("sparfury",usr)
					usr.stamina -= rand(1,10)
					usr.socot += 1
					var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.FolegoPontos)/10)
					var/dano1 = ataque
					var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/15)
					var/dano2 = (defesa)
					var/dano3 = (dano1 - dano2)
					s_damage(M,dano3,"black")
				if(usr.dir == 2 && M.y == usr.y-1 && M.x == usr.x)
					if(M.ko == 1)
						return
					flick("sparfury",usr)
					usr.stamina -= rand(1,10)
					usr.socot += 1
					var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.FolegoPontos)/10)
					var/dano1 = ataque
					var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/15)
					var/dano2 = (defesa)
					var/dano3 = (dano1 - dano2)
					s_damage(M,dano3,"black")
				if(usr.dir == 4 && M.x == usr.x+1 && M.y == usr.y)
					if(M.ko == 1)
						return
					flick("sparfury",usr)
					usr.stamina -= rand(1,10)
					usr.socot += 1
					var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.FolegoPontos)/10)
					var/dano1 = ataque
					var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/15)
					var/dano2 = (defesa)
					var/dano3 = (dano1 - dano2)
					s_damage(M,dano3,"black")
				if(usr.dir == 8 && M.x == usr.x-1 && M.y == usr.y)
					if(M.ko == 1)
						return
					flick("sparfury",usr)
					usr.stamina -= rand(4,12)
					usr.socot += 1
					var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.FolegoPontos)/10)
					var/dano1 = ataque
					var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/15)
					var/dano2 = (defesa)
					var/dano3 = (dano1 - dano2)
					s_damage(M,dano3,"black")
			for(var/mob/treino/M in oview(1))
				if(usr.dir == 1 && M.y == usr.y+1 && M.x == usr.x)
					if(M.ko == 1)
						return
					flick("sparfury",usr)
					usr.stamina -= rand(4,10)
					usr.ForcaExp += usr.xp * rand(2,5)
					usr.FolegoExp += usr.xp * rand(2,4)
					usr.ChakraExp += usr.xp * rand(1,2)
					usr.LevelUp()
					var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.FolegoPontos)/10)
					var/dano1 = ataque
					var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/15)
					var/dano2 = (defesa)
					var/dano3 = (dano1 - dano2)
					s_damage(M,dano3,"black")
				if(usr.dir == 2 && M.y == usr.y-1 && M.x == usr.x)
					if(M.ko == 1)
						return
					flick("sparfury",usr)
					usr.stamina -= rand(4,10)
					usr.ForcaExp += usr.xp * rand(2,5)
					usr.FolegoExp += usr.xp * rand(2,4)
					usr.ChakraExp += usr.xp * rand(1,2)
					usr.LevelUp()
					var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.FolegoPontos)/10)
					var/dano1 = ataque
					var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/15)
					var/dano2 = (defesa)
					var/dano3 = (dano1 - dano2)
					s_damage(M,dano3,"black")
					return
				if(usr.dir == 4 && M.x == usr.x+1 && M.y == usr.y)
					if(M.ko == 1)
						return
					flick("sparfury",usr)
					usr.stamina -= rand(4,10)
					usr.ForcaExp += usr.xp * rand(2,5)
					usr.FolegoExp += usr.xp * rand(2,4)
					usr.ChakraExp += usr.xp * rand(1,2)
					usr.LevelUp()
					var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.FolegoPontos)/10)
					var/dano1 = ataque
					var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/15)
					var/dano2 = (defesa)
					var/dano3 = (dano1 - dano2)
					s_damage(M,dano3,"black")
					return
				if(usr.dir == 8 && M.x == usr.x-1 && M.y == usr.y)
					if(M.ko == 1)
						return
					flick("sparfury",usr)
					usr.stamina -= rand(4,10)
					usr.ForcaExp += usr.xp * rand(2,5)
					usr.FolegoExp += usr.xp * rand(2,4)
					usr.ChakraExp += usr.xp * rand(1,2)
					usr.LevelUp()
					var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.FolegoPontos)/10)
					var/dano1 = ataque
					var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/15)
					var/dano2 = (defesa)
					var/dano3 = (dano1 - dano2)
					s_damage(M,dano3,"black")
					return
			for(var/mob/treinamento/train/M in oview(1))
				if(usr.dir == 1 && M.y == usr.y+1 && M.x == usr.x)
					if(M.ko == 1)
						return
					flick("sparfury",usr)
					usr.stamina -= rand(4,10)
					usr.ForcaExp += usr.xp * rand(2,5)
					usr.FolegoExp += usr.xp * rand(2,4)
					usr.ChakraExp += usr.xp * rand(1,2)
					usr.LevelUp()
					var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.FolegoPontos)/10)
					var/dano1 = ataque
					var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/15)
					var/dano2 = (defesa)
					var/dano3 = (dano1 - dano2)
					s_damage(M,dano3,"black")
					if(istype(M,/mob/treinamento/train/Madeira))
						var/randomx = rand(1,20)
						if(randomx == 10)
							usr << "Você axou um musgo no chão!"
							usr.questmusgo += 1
					return
				if(usr.dir == 2 && M.y == usr.y-1 && M.x == usr.x)
					if(M.ko == 1)
						return
					flick("sparfury",usr)
					usr.stamina -= rand(4,10)
					usr.ForcaExp += usr.xp * rand(2,5)
					usr.FolegoExp += usr.xp * rand(2,4)
					usr.ChakraExp += usr.xp * rand(1,2)
					usr.LevelUp()
					var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.FolegoPontos)/10)
					var/dano1 = ataque
					var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/15)
					var/dano2 = (defesa)
					var/dano3 = (dano1 - dano2)
					s_damage(M,dano3,"black")
					if(istype(M,/mob/treinamento/train/Madeira))
						var/randomx = rand(1,20)
						if(randomx == 10)
							usr << "Você axou um musgo no chão!"
							usr.questmusgo += 1
					return

				if(usr.dir == 4 && M.x == usr.x+1 && M.y == usr.y)
					if(M.ko == 1)
						return
					flick("sparfury",usr)
					usr.stamina -= rand(4,10)
					usr.ForcaExp += usr.xp * rand(2,5)
					usr.FolegoExp += usr.xp * rand(2,4)
					usr.ChakraExp += usr.xp * rand(1,2)
					usr.LevelUp()

					var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.FolegoPontos)/10)
					var/dano1 = ataque
					var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/15)
					var/dano2 = (defesa)
					var/dano3 = (dano1 - dano2)
					s_damage(M,dano3,"black")
					if(istype(M,/mob/treinamento/train/Madeira))
						var/randomx = rand(1,20)
						if(randomx == 10)
							usr << "Você axou um musgo no chão!"
							usr.questmusgo += 1
					return

				if(usr.dir == 8 && M.x == usr.x-1 && M.y == usr.y)
					if(M.ko == 1)
						return
					flick("sparfury",usr)
					usr.stamina -= rand(4,10)
					usr.ForcaExp += usr.xp * rand(2,5)
					usr.FolegoExp += usr.xp * rand(2,4)
					usr.ChakraExp += usr.xp * rand(1,2)
					usr.LevelUp()

					var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.FolegoPontos)/10)
					var/dano1 = ataque
					var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/15)
					var/dano2 = (defesa)
					var/dano3 = (dano1 - dano2)
					s_damage(M,dano3,"black")
					if(istype(M,/mob/treinamento/train/Madeira))
						var/randomx = rand(1,20)
						if(randomx == 10)
							usr << "Você axou um musgo no chão!"
							usr.questmusgo += 1
					return

			for(var/mob/personagens/M in oview(1))
				if(usr.dir == 1 && M.y == usr.y+1 && M.x == usr.x)
					if(M.ko == 1)
						return
					usr.stamina -= rand(1,3)
					var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.FolegoPontos)/10)
					var/dano1 = ataque
					var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/10)
					var/dano2 = (defesa)
					var/dano3 = round((dano1 - dano2))
					flick("sparhit",M)
					if(usr.espada == null)
						usr.espada = 0
					if(M.escudo == 1)
						flick("sparfury",usr)
						usr.chakra -= rand(3,5)
						var/danoso = (dano3 * 0.5)
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.Jyuuken == 1)
						flick("sparfury",usr)
						var/danoso = (dano3 * 3)
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						M.chakra -= rand(1,3)
						return
					if(usr.espada == 3)
						flick("sparfury",usr)
						M.stamina -= rand(1,2)
						var/danoso = (dano3 * 1.1)
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.espada == 2)
						flick("espada",usr)
						M.stamina -= rand(2,3)
						var/danoso = (dano3 * 1.1)
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.espada == 2)
						flick("espada",usr)
						M.stamina -= rand(1,3)
						var/danoso = (dano3 * 1.1)
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(dano3 < 0)
						flick("sparfury",usr)
						var/dano4 = round((ataque * 0.1))
						M.hp -= dano4
						s_damage(M,dano4,"black")
						M.KO()
						return
					M.hp -= dano3
					s_damage(M,dano3,"black")
					M.KO()
					var/random = rand(1,3)
					if(random == 3)
						if(dano3 < 0)
							view(6) << "[M] desvia do ataque de [usr]!"
						if(dano3 < 10 && dano3 > 0)
							view(6) << "[usr] ataca [M] causando um dano fraco de [dano3]! ficando com [M.hp]"
						if(dano3 < 30 && dano3 > 10)
							view(6) << "[usr] ataca [M] causando um dano de [dano3]! ficando com [M.hp]"
						if(dano3 < 50 && dano3 > 30)
							view(6) << "[usr] ataca [M] causando um dano de [dano3]! ficando com [M.hp]"
						if(dano3 < 100 && dano3 > 50)
							view(5) << "[usr] ataca [M] causando um grande dano de [dano3] ficando com [M.hp]"
						if(dano3 > 100)
							view(6) << "[usr] ataca [M] causando um imenso dano de [dano3] ficando com [M.hp]"
					return
				if(usr.dir == 2 && M.y == usr.y-1 && M.x == usr.x)
					if(M.ko == 1)
						return
					usr.stamina -= rand(1,3)
					var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.FolegoPontos)/10)
					var/dano1 = ataque
					var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/10)
					var/dano2 = (defesa)
					var/dano3 = round((dano1 - dano2))
					flick("sparhit",M)
					if(usr.espada == null)
						usr.espada = 0
					if(dano3 < 0)
						flick("sparfury",usr)

						var/dano4 = round((ataque * 0.1))
						M.hp -= dano4
						s_damage(M,dano4,"black")
						M.KO()
						return
					if(M.escudo == 1)
						flick("sparfury",usr)
						usr.chakra -= rand(3,5)
						var/danoso = (dano3 * 0.5)
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.Jyuuken == 1)
						flick("sparfury",usr)
						var/danoso = (dano3 * 3)
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						M.chakra -= rand(1,3)
						return
					if(usr.espada == 3)
						flick("sparfury",usr)
						M.stamina -= rand(1,2)
						var/danoso = (dano3 * 1.1)
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.espada == 2)
						flick("espada",usr)
						M.stamina -= rand(2,3)
						var/danoso = (dano3 + (dano3 * 1.1))
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.espada == 2)
						flick("espada",usr)
						M.stamina -= rand(1,3)
						var/danoso = (dano3 + (dano3 * 1.1))
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					M.hp -= dano3
					s_damage(M,dano3,"black")
					M.KO()
					var/random = rand(1,3)
					if(random == 3)
						if(dano3 < 0)
							view(6) << "[M] desvia do ataque de [usr]!"
						if(dano3 < 10 && dano3 > 0)
							view(6) << "[usr] ataca [M] causando um dano fraco de [dano3]! ficando com [M.hp]"
						if(dano3 < 30 && dano3 > 10)
							view(6) << "[usr] ataca [M] causando um dano de [dano3]! ficando com [M.hp]"
						if(dano3 < 50 && dano3 > 30)
							view(6) << "[usr] ataca [M] causando um dano de [dano3]! ficando com [M.hp]"
						if(dano3 < 100 && dano3 > 50)
							view(5) << "[usr] ataca [M] causando um grande dano de [dano3] ficando com [M.hp]"
						if(dano3 > 100)
							view(6) << "[usr] ataca [M] causando um imenso dano de [dano3] ficando com [M.hp]"
					return
				if(usr.dir == 4 && M.x == usr.x+1 && M.y == usr.y)
					if(M.ko == 1)
						return
					usr.stamina -= rand(1,3)
					var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.FolegoPontos)/10)
					var/dano1 = ataque
					var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/10)
					var/dano2 = (defesa)
					var/dano3 = round((dano1 - dano2))
					flick("sparhit",M)
					if(usr.espada == null)
						usr.espada = 0
					if(dano3 < 0)
						flick("sparfury",usr)

						var/dano4 = round((ataque * 0.1))
						M.hp -= dano4
						s_damage(M,dano4,"black")
						M.KO()
						return
					if(M.escudo == 1)
						flick("sparfury",usr)
						usr.chakra -= rand(3,5)
						var/danoso = (dano3 * 0.5)
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.Jyuuken == 1)
						flick("sparfury",usr)
						var/danoso = (dano3 * 3)
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						M.chakra -= rand(1,3)
						return
					if(usr.espada == 3)
						flick("sparfury",usr)
						M.stamina -= rand(1,2)
						var/danoso = (dano3 + (dano3 * 1.1))
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.espada == 2)
						flick("espada",usr)
						M.stamina -= rand(2,3)
						var/danoso = (dano3 + (dano3 * 1.1))
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.espada == 2)
						flick("espada",usr)
						M.stamina -= rand(1,3)
						var/danoso = (dano3 + (dano3 * 1.1))
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					M.hp -= dano3
					s_damage(M,dano3,"black")
					M.KO()
					var/random = rand(1,3)
					if(random == 3)
						if(dano3 < 0)
							view(6) << "[M] desvia do ataque de [usr]!"
						if(dano3 < 10 && dano3 > 0)
							view(6) << "[usr] ataca [M] causando um dano fraco de [dano3]! ficando com [M.hp]"
						if(dano3 < 30 && dano3 > 10)
							view(6) << "[usr] ataca [M] causando um dano de [dano3]! ficando com [M.hp]"
						if(dano3 < 50 && dano3 > 30)
							view(6) << "[usr] ataca [M] causando um dano de [dano3]! ficando com [M.hp]"
						if(dano3 < 100 && dano3 > 50)
							view(5) << "[usr] ataca [M] causando um grande dano de [dano3] ficando com [M.hp]"
						if(dano3 > 100)
							view(6) << "[usr] ataca [M] causando um imenso dano de [dano3] ficando com [M.hp]"
					return
				if(usr.dir == 8 && M.x == usr.x-1 && M.y == usr.y)
					if(M.ko == 1)
						return
					usr.stamina -= rand(1,3)
					var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.FolegoPontos)/10)
					var/dano1 = ataque
					var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/10)
					var/dano2 = (defesa)
					var/dano3 = round((dano1 - dano2))
					flick("sparhit",M)
					if(usr.espada == null)
						usr.espada = 0
					if(dano3 < 0)
						flick("sparfury",usr)

						var/dano4 = round((ataque * 0.1))
						M.hp -= dano4
						s_damage(M,dano4,"black")
						M.KO()
						return
					if(M.escudo == 1)
						flick("sparfury",usr)
						usr.chakra -= rand(3,5)
						var/danoso = (dano3 * 0.5)
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.Jyuuken == 1)
						flick("sparfury",usr)
						var/danoso = (dano3 * 3)
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						M.chakra -= rand(1,3)
						return
					if(usr.espada == 3)
						flick("sparfury",usr)
						M.stamina -= rand(1,2)
						var/danoso = (dano3 + (dano3 * 1.1))
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.espada == 2)
						flick("espada",usr)
						M.stamina -= rand(2,3)
						var/danoso = (dano3 + (dano3 * 1.1))
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.espada == 2)
						flick("espada",usr)
						M.stamina -= rand(1,3)
						var/danoso = (dano3 + (dano3 * 1.1))
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					M.hp -= dano3
					s_damage(M,dano3,"black")
					M.KO()
					var/random = rand(1,3)
					if(random == 3)
						if(dano3 < 0)
							view(6) << "[M] desvia do ataque de [usr]!"
						if(dano3 < 10 && dano3 > 0)
							view(6) << "[usr] ataca [M] causando um dano fraco de [dano3]! ficando com [M.hp]"
						if(dano3 < 30 && dano3 > 10)
							view(6) << "[usr] ataca [M] causando um dano de [dano3]! ficando com [M.hp]"
						if(dano3 < 50 && dano3 > 30)
							view(6) << "[usr] ataca [M] causando um dano de [dano3]! ficando com [M.hp]"
						if(dano3 < 100 && dano3 > 50)
							view(5) << "[usr] ataca [M] causando um grande dano de [dano3] ficando com [M.hp]"
						if(dano3 > 100)
							view(6) << "[usr] ataca [M] causando um imenso dano de [dano3] ficando com [M.hp]"
					return
			for(var/mob/rounnin/M in oview(1))
				if(usr.dir == 1 && M.y == usr.y+1 && M.x == usr.x)
					if(M.ko == 1)
						return
					usr.stamina -= rand(1,3)
					var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.FolegoPontos)/10)
					var/dano1 = ataque
					var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/5)
					var/dano2 = (defesa)
					var/dano3 = round((dano1 - dano2))
					flick("sparhit",M)
					if(usr.espada == null)
						usr.espada = 0
					if(dano3 < 0)
						flick("sparfury",usr)

						var/dano4 = round((ataque * 0.1))
						M.hp -= dano4
						s_damage(M,dano4,"black")
						M.KO()
						return
					if(M.escudo == 1)
						flick("sparfury",usr)
						usr.chakra -= rand(3,5)
						var/danoso = (dano3 * 0.5)
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.Jyuuken == 1)
						flick("sparfury",usr)
						var/danoso = (dano3 * 3)
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						M.chakra -= rand(1,3)
						return
					if(usr.espada == 3)
						flick("sparfury",usr)
						M.stamina -= rand(1,2)
						var/danoso = (dano3 + (dano3 * 1.1))
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.espada == 2)
						flick("espada",usr)
						M.stamina -= rand(2,3)
						var/danoso = (dano3 + (dano3 * 1.1))
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.espada == 2)
						flick("espada",usr)
						M.stamina -= rand(1,3)
						var/danoso = (dano3 + (dano3 * 1.1))
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					s_damage(M,dano3,"black")
					M.KO()
					var/random = rand(1,3)
					if(random == 3)
						if(dano3 < 0)
							view(6) << "[M] desvia do ataque de [usr]!"
						if(dano3 < 10 && dano3 > 0)
							view(6) << "[usr] ataca [M] causando um dano fraco de [dano3]! ficando com [M.hp]"
						if(dano3 < 30 && dano3 > 10)
							view(6) << "[usr] ataca [M] causando um dano de [dano3]! ficando com [M.hp]"
						if(dano3 < 50 && dano3 > 30)
							view(6) << "[usr] ataca [M] causando um dano de [dano3]! ficando com [M.hp]"
						if(dano3 < 100 && dano3 > 50)
							view(5) << "[usr] ataca [M] causando um grande dano de [dano3] ficando com [M.hp]"
						if(dano3 > 100)
							view(6) << "[usr] ataca [M] causando um imenso dano de [dano3] ficando com [M.hp]"
					return
				if(usr.dir == 2 && M.y == usr.y-1 && M.x == usr.x)
					if(M.ko == 1)
						return
					usr.stamina -= rand(1,3)
					var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.FolegoPontos)/10)
					var/dano1 = ataque
					var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/10)
					var/dano2 = (defesa)
					var/dano3 = round((dano1 - dano2))
					flick("sparhit",M)
					if(usr.espada == null)
						usr.espada = 0
					if(dano3 < 0)
						flick("sparfury",usr)

						var/dano4 = round((ataque * 0.1))
						M.hp -= dano4
						s_damage(M,dano4,"black")
						M.KO()
						return
					if(M.escudo == 1)
						flick("sparfury",usr)
						usr.chakra -= rand(3,5)
						var/danoso = (dano3 * 0.5)
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.Jyuuken == 1)
						flick("sparfury",usr)
						var/danoso = (dano3 * 3)
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						M.chakra -= rand(1,3)
						return
					if(usr.espada == 3)
						flick("sparfury",usr)
						M.stamina -= rand(1,2)
						var/danoso = (dano3 + (dano3 * 1.1))
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.espada == 2)
						flick("espada",usr)
						M.stamina -= rand(2,3)
						var/danoso = (dano3 + (dano3 * 1.1))
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.espada == 2)
						flick("espada",usr)
						M.stamina -= rand(1,3)
						var/danoso = (dano3 + (dano3 * 1.1))
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					M.hp -= dano3
					s_damage(M,dano3,"black")
					M.KO()
					var/random = rand(1,3)
					if(random == 3)
						if(dano3 < 0)
							view(6) << "[M] desvia do ataque de [usr]!"
						if(dano3 < 10 && dano3 > 0)
							view(6) << "[usr] ataca [M] causando um dano fraco de [dano3]! ficando com [M.hp]"
						if(dano3 < 30 && dano3 > 10)
							view(6) << "[usr] ataca [M] causando um dano de [dano3]! ficando com [M.hp]"
						if(dano3 < 50 && dano3 > 30)
							view(6) << "[usr] ataca [M] causando um dano de [dano3]! ficando com [M.hp]"
						if(dano3 < 100 && dano3 > 50)
							view(5) << "[usr] ataca [M] causando um grande dano de [dano3] ficando com [M.hp]"
						if(dano3 > 100)
							view(6) << "[usr] ataca [M] causando um imenso dano de [dano3] ficando com [M.hp]"
					return
				if(usr.dir == 4 && M.x == usr.x+1 && M.y == usr.y)
					if(M.ko == 1)
						return
					usr.stamina -= rand(1,3)
					var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.FolegoPontos)/10)
					var/dano1 = ataque
					var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/5)
					var/dano2 = (defesa)
					var/dano3 = round((dano1 - dano2))
					flick("sparhit",M)
					if(usr.espada == null)
						usr.espada = 0
					if(dano3 < 0)
						flick("sparfury",usr)

						var/dano4 = round((ataque * 0.1))
						M.hp -= dano4
						s_damage(M,dano4,"black")
						M.KO()
						return
					if(M.escudo == 1)
						flick("sparfury",usr)
						usr.chakra -= rand(3,5)
						var/danoso = (dano3 * 0.5)
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.Jyuuken == 1)
						flick("sparfury",usr)
						var/danoso = (dano3 * 3)
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						M.chakra -= rand(1,3)
						return
					if(usr.espada == 3)
						flick("sparfury",usr)
						M.stamina -= rand(1,2)
						var/danoso = (dano3 + (dano3 * 1.1))
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.espada == 2)
						flick("espada",usr)
						M.stamina -= rand(2,3)
						var/danoso = (dano3 + (dano3 * 1.1))
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.espada == 2)
						flick("espada",usr)
						M.stamina -= rand(1,3)
						var/danoso = (dano3 + (dano3 * 1.1))
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					M.hp -= dano3
					s_damage(M,dano3,"black")
					M.KO()
					var/random = rand(1,3)
					if(random == 3)
						if(dano3 < 0)
							view(6) << "[M] desvia do ataque de [usr]!"
						if(dano3 < 10 && dano3 > 0)
							view(6) << "[usr] ataca [M] causando um dano fraco de [dano3]! ficando com [M.hp]"
						if(dano3 < 30 && dano3 > 10)
							view(6) << "[usr] ataca [M] causando um dano de [dano3]! ficando com [M.hp]"
						if(dano3 < 50 && dano3 > 30)
							view(6) << "[usr] ataca [M] causando um dano de [dano3]! ficando com [M.hp]"
						if(dano3 < 100 && dano3 > 50)
							view(5) << "[usr] ataca [M] causando um grande dano de [dano3] ficando com [M.hp]"
						if(dano3 > 100)
							view(6) << "[usr] ataca [M] causando um imenso dano de [dano3] ficando com [M.hp]"
					return
				if(usr.dir == 8 && M.x == usr.x-1 && M.y == usr.y)
					if(M.ko == 1)
						return
					usr.stamina -= rand(1,3)
					var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.FolegoPontos)/10)
					var/dano1 = ataque
					var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/10)
					var/dano2 = (defesa)
					var/dano3 = round((dano1 - dano2))
					flick("sparhit",M)
					if(usr.espada == null)
						usr.espada = 0
					if(dano3 < 0)
						flick("sparfury",usr)

						var/dano4 = round((ataque * 0.1))
						M.hp -= dano4
						s_damage(M,dano4,"black")
						M.KO()
						return
					if(M.escudo == 1)
						flick("sparfury",usr)
						usr.chakra -= rand(3,5)
						var/danoso = (dano3 * 0.5)
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.Jyuuken == 1)
						flick("sparfury",usr)
						var/danoso = (dano3 * 3)
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						M.chakra -= rand(1,3)
						return
					if(usr.espada == 3)
						flick("sparfury",usr)
						M.stamina -= rand(1,2)
						var/danoso = (dano3 + (dano3 * 1.1))
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.espada == 2)
						flick("espada",usr)
						M.stamina -= rand(2,3)
						var/danoso = (dano3 + (dano3 * 1.1))
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.espada == 2)
						flick("espada",usr)
						M.stamina -= rand(1,3)
						var/danoso = (dano3 + (dano3 * 1.1))
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					M.hp -= dano3
					s_damage(M,dano3,"black")
					M.KO()
					var/random = rand(1,3)
					if(random == 3)
						if(dano3 < 0)
							view(6) << "[M] desvia do ataque de [usr]!"
						if(dano3 < 10 && dano3 > 0)
							view(6) << "[usr] ataca [M] causando um dano fraco de [dano3]! ficando com [M.hp]"
						if(dano3 < 30 && dano3 > 10)
							view(6) << "[usr] ataca [M] causando um dano de [dano3]! ficando com [M.hp]"
						if(dano3 < 50 && dano3 > 30)
							view(6) << "[usr] ataca [M] causando um dano de [dano3]! ficando com [M.hp]"
						if(dano3 < 100 && dano3 > 50)
							view(5) << "[usr] ataca [M] causando um grande dano de [dano3] ficando com [M.hp]"
						if(dano3 > 100)
							view(6) << "[usr] ataca [M] causando um imenso dano de [dano3] ficando com [M.hp]"
					return

	Atacar2
		icon = 'Barra.dmi'
		icon_state = "19"
		layer = MOB_LAYER+10010
		New(client/C) screen_loc = "19,1", C.screen+=src
		Click()
			if(usr.stamina <= 5)
				usr << "Você está cansado!"
				return
			if(usr.descansando == 1)
				usr << "Você está descansando!"
				return
			if(usr.ko == 1)
				usr << "Você está agonizado!"
				return

			if(usr.socar_delay == 1)
				spawn(1)usr.socar_delay = 0
				return
			else
				usr.socar_delay = 1
				usr.fazendo = 0
				usr.icon_state = ""
				spawn(2)usr.socar_delay = 0
			view(9) << sound('ff85a338.wav')
			for(var/mob/personagens/clone/M in oview(1))
				if(usr.dir == 1 && M.y == usr.y+1 && M.x == usr.x)
					M.overlays += /obj/fumaca/fumaca
					sleep(4)
					M.overlays -= /obj/fumaca/fumaca
					del M
					return
				if(usr.dir == 2 && M.y == usr.y-1 && M.x == usr.x)
					M.overlays += /obj/fumaca/fumaca
					sleep(4)
					M.overlays -= /obj/fumaca/fumaca
					del M
					return
				if(usr.dir == 4 && M.x == usr.x+1 && M.y == usr.y)
					M.overlays += /obj/fumaca/fumaca
					sleep(4)
					M.overlays -= /obj/fumaca/fumaca
					del M
					return
				if(usr.dir == 8 && M.x == usr.x-1 && M.y == usr.y)
					M.overlays += /obj/fumaca/fumaca
					sleep(4)
					M.overlays -= /obj/fumaca/fumaca
					del M
					return
			for(var/mob/personagens/clone3/M in oview(1))
				if(usr.dir == 1 && M.y == usr.y+1 && M.x == usr.x)
					M.overlays += /obj/fumaca/fumaca
					sleep(4)
					M.overlays -= /obj/fumaca/fumaca
					del M
					return
				if(usr.dir == 2 && M.y == usr.y-1 && M.x == usr.x)
					M.overlays += /obj/fumaca/fumaca
					sleep(4)
					M.overlays -= /obj/fumaca/fumaca
					del M
					return
				if(usr.dir == 4 && M.x == usr.x+1 && M.y == usr.y)
					M.overlays += /obj/fumaca/fumaca
					sleep(4)
					M.overlays -= /obj/fumaca/fumaca
					del M
					return
				if(usr.dir == 8 && M.x == usr.x-1 && M.y == usr.y)
					M.overlays += /obj/fumaca/fumaca
					sleep(4)
					M.overlays -= /obj/fumaca/fumaca
					del M
					return
			for(var/mob/akatsuki/M in oview(1))
				if(M.donoo != usr)
					return
				if(usr.dir == 1 && M.y == usr.y+1 && M.x == usr.x)
					if(M.ko == 1)
						return
					flick("sparfury",usr)
					usr.stamina -= rand(1,10)
					usr.socot += 1
					var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.FolegoPontos)/10)
					var/dano1 = ataque
					var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/15)
					var/dano2 = (defesa)
					var/dano3 = (dano1 - dano2)
					s_damage(M,dano3,"black")
				if(usr.dir == 2 && M.y == usr.y-1 && M.x == usr.x)
					if(M.ko == 1)
						return
					flick("sparfury",usr)
					usr.stamina -= rand(1,10)
					usr.socot += 1
					var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.FolegoPontos)/10)
					var/dano1 = ataque
					var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/15)
					var/dano2 = (defesa)
					var/dano3 = (dano1 - dano2)
					s_damage(M,dano3,"black")
				if(usr.dir == 4 && M.x == usr.x+1 && M.y == usr.y)
					if(M.ko == 1)
						return
					flick("sparfury",usr)
					usr.stamina -= rand(1,10)
					usr.socot += 1
					var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.FolegoPontos)/10)
					var/dano1 = ataque
					var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/15)
					var/dano2 = (defesa)
					var/dano3 = (dano1 - dano2)
					s_damage(M,dano3,"black")
				if(usr.dir == 8 && M.x == usr.x-1 && M.y == usr.y)
					if(M.ko == 1)
						return
					flick("sparfury",usr)
					usr.stamina -= rand(4,12)
					usr.socot += 1
					var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.FolegoPontos)/10)
					var/dano1 = ataque
					var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/15)
					var/dano2 = (defesa)
					var/dano3 = (dano1 - dano2)
					s_damage(M,dano3,"black")
			for(var/mob/treino/M in oview(1))
				if(usr.dir == 1 && M.y == usr.y+1 && M.x == usr.x)
					if(M.ko == 1)
						return
					flick("sparfury",usr)
					usr.stamina -= rand(4,10)
					usr.ForcaExp += usr.xp * rand(2,5)
					usr.FolegoExp += usr.xp * rand(2,4)
					usr.ChakraExp += usr.xp * rand(1,2)
					usr.LevelUp()
					var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.FolegoPontos)/10)
					var/dano1 = ataque
					var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/15)
					var/dano2 = (defesa)
					var/dano3 = (dano1 - dano2)
					s_damage(M,dano3,"black")
				if(usr.dir == 2 && M.y == usr.y-1 && M.x == usr.x)
					if(M.ko == 1)
						return
					flick("sparfury",usr)
					usr.stamina -= rand(4,10)
					usr.ForcaExp += usr.xp * rand(2,5)
					usr.FolegoExp += usr.xp * rand(2,4)
					usr.ChakraExp += usr.xp * rand(1,2)
					usr.LevelUp()
					var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.FolegoPontos)/10)
					var/dano1 = ataque
					var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/15)
					var/dano2 = (defesa)
					var/dano3 = (dano1 - dano2)
					s_damage(M,dano3,"black")
					return
				if(usr.dir == 4 && M.x == usr.x+1 && M.y == usr.y)
					if(M.ko == 1)
						return
					flick("sparfury",usr)
					usr.stamina -= rand(4,10)
					usr.ForcaExp += usr.xp * rand(2,5)
					usr.FolegoExp += usr.xp * rand(2,4)
					usr.ChakraExp += usr.xp * rand(1,2)
					usr.LevelUp()
					var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.FolegoPontos)/10)
					var/dano1 = ataque
					var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/15)
					var/dano2 = (defesa)
					var/dano3 = (dano1 - dano2)
					s_damage(M,dano3,"black")
					return
				if(usr.dir == 8 && M.x == usr.x-1 && M.y == usr.y)
					if(M.ko == 1)
						return
					flick("sparfury",usr)
					usr.stamina -= rand(4,10)
					usr.ForcaExp += usr.xp * rand(2,5)
					usr.FolegoExp += usr.xp * rand(2,4)
					usr.ChakraExp += usr.xp * rand(1,2)
					usr.LevelUp()
					var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.FolegoPontos)/10)
					var/dano1 = ataque
					var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/15)
					var/dano2 = (defesa)
					var/dano3 = (dano1 - dano2)
					s_damage(M,dano3,"black")
					return
			for(var/mob/treinamento/train/M in oview(1))
				if(usr.dir == 1 && M.y == usr.y+1 && M.x == usr.x)
					if(M.ko == 1)
						return
					flick("sparfury",usr)
					usr.stamina -= rand(4,10)
					usr.ForcaExp += usr.xp * rand(2,5)
					usr.FolegoExp += usr.xp * rand(2,4)
					usr.ChakraExp += usr.xp * rand(1,2)
					usr.LevelUp()
					var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.FolegoPontos)/10)
					var/dano1 = ataque
					var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/15)
					var/dano2 = (defesa)
					var/dano3 = (dano1 - dano2)
					s_damage(M,dano3,"black")
					if(istype(M,/mob/treinamento/train/Madeira))
						var/randomx = rand(1,20)
						if(randomx == 10)
							usr << "Você axou um musgo no chão!"
							usr.questmusgo += 1
					return
				if(usr.dir == 2 && M.y == usr.y-1 && M.x == usr.x)
					if(M.ko == 1)
						return
					flick("sparfury",usr)
					usr.stamina -= rand(4,10)
					usr.ForcaExp += usr.xp * rand(2,5)
					usr.FolegoExp += usr.xp * rand(2,4)
					usr.ChakraExp += usr.xp * rand(1,2)
					usr.LevelUp()
					var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.FolegoPontos)/10)
					var/dano1 = ataque
					var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/15)
					var/dano2 = (defesa)
					var/dano3 = (dano1 - dano2)
					s_damage(M,dano3,"black")
					if(istype(M,/mob/treinamento/train/Madeira))
						var/randomx = rand(1,20)
						if(randomx == 10)
							usr << "Você axou um musgo no chão!"
							usr.questmusgo += 1
					return

				if(usr.dir == 4 && M.x == usr.x+1 && M.y == usr.y)
					if(M.ko == 1)
						return
					flick("sparfury",usr)
					usr.stamina -= rand(4,10)
					usr.ForcaExp += usr.xp * rand(2,5)
					usr.FolegoExp += usr.xp * rand(2,4)
					usr.ChakraExp += usr.xp * rand(1,2)
					usr.LevelUp()

					var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.FolegoPontos)/10)
					var/dano1 = ataque
					var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/15)
					var/dano2 = (defesa)
					var/dano3 = (dano1 - dano2)
					s_damage(M,dano3,"black")
					if(istype(M,/mob/treinamento/train/Madeira))
						var/randomx = rand(1,20)
						if(randomx == 10)
							usr << "Você axou um musgo no chão!"
							usr.questmusgo += 1
					return

				if(usr.dir == 8 && M.x == usr.x-1 && M.y == usr.y)
					if(M.ko == 1)
						return
					flick("sparfury",usr)
					usr.stamina -= rand(4,10)
					usr.ForcaExp += usr.xp * rand(2,5)
					usr.FolegoExp += usr.xp * rand(2,4)
					usr.ChakraExp += usr.xp * rand(1,2)
					usr.LevelUp()

					var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.FolegoPontos)/10)
					var/dano1 = ataque
					var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/15)
					var/dano2 = (defesa)
					var/dano3 = (dano1 - dano2)
					s_damage(M,dano3,"black")
					if(istype(M,/mob/treinamento/train/Madeira))
						var/randomx = rand(1,20)
						if(randomx == 10)
							usr << "Você axou um musgo no chão!"
							usr.questmusgo += 1
					return

			for(var/mob/personagens/M in oview(1))
				if(usr.dir == 1 && M.y == usr.y+1 && M.x == usr.x)
					if(M.ko == 1)
						return
					usr.stamina -= rand(1,3)
					var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.FolegoPontos)/10)
					var/dano1 = ataque
					var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/10)
					var/dano2 = (defesa)
					var/dano3 = round((dano1 - dano2))
					flick("sparhit",M)
					if(usr.espada == null)
						usr.espada = 0
					if(M.escudo == 1)
						flick("sparfury",usr)
						usr.chakra -= rand(3,5)
						var/danoso = (dano3 * 0.5)
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.Jyuuken == 1)
						flick("sparfury",usr)
						var/danoso = (dano3 * 3)
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						M.chakra -= rand(1,3)
						return
					if(usr.espada == 3)
						flick("sparfury",usr)
						M.stamina -= rand(1,2)
						var/danoso = (dano3 * 1.1)
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.espada == 2)
						flick("espada",usr)
						M.stamina -= rand(2,3)
						var/danoso = (dano3 * 1.1)
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.espada == 2)
						flick("espada",usr)
						M.stamina -= rand(1,3)
						var/danoso = (dano3 * 1.1)
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(dano3 < 0)
						flick("sparfury",usr)
						var/dano4 = round((ataque * 0.1))
						M.hp -= dano4
						s_damage(M,dano4,"black")
						M.KO()
						return
					M.hp -= dano3
					s_damage(M,dano3,"black")
					M.KO()
					var/random = rand(1,3)
					if(random == 3)
						if(dano3 < 0)
							view(6) << "[M] desvia do ataque de [usr]!"
						if(dano3 < 10 && dano3 > 0)
							view(6) << "[usr] ataca [M] causando um dano fraco de [dano3]! ficando com [M.hp]"
						if(dano3 < 30 && dano3 > 10)
							view(6) << "[usr] ataca [M] causando um dano de [dano3]! ficando com [M.hp]"
						if(dano3 < 50 && dano3 > 30)
							view(6) << "[usr] ataca [M] causando um dano de [dano3]! ficando com [M.hp]"
						if(dano3 < 100 && dano3 > 50)
							view(5) << "[usr] ataca [M] causando um grande dano de [dano3] ficando com [M.hp]"
						if(dano3 > 100)
							view(6) << "[usr] ataca [M] causando um imenso dano de [dano3] ficando com [M.hp]"
					return
				if(usr.dir == 2 && M.y == usr.y-1 && M.x == usr.x)
					if(M.ko == 1)
						return
					usr.stamina -= rand(1,3)
					var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.FolegoPontos)/10)
					var/dano1 = ataque
					var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/10)
					var/dano2 = (defesa)
					var/dano3 = round((dano1 - dano2))
					flick("sparhit",M)
					if(usr.espada == null)
						usr.espada = 0
					if(dano3 < 0)
						flick("sparfury",usr)

						var/dano4 = round((ataque * 0.1))
						M.hp -= dano4
						s_damage(M,dano4,"black")
						M.KO()
						return
					if(M.escudo == 1)
						flick("sparfury",usr)
						usr.chakra -= rand(3,5)
						var/danoso = (dano3 * 0.5)
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.Jyuuken == 1)
						flick("sparfury",usr)
						var/danoso = (dano3 * 3)
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						M.chakra -= rand(1,3)
						return
					if(usr.espada == 3)
						flick("sparfury",usr)
						M.stamina -= rand(1,2)
						var/danoso = (dano3 * 1.1)
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.espada == 2)
						flick("espada",usr)
						M.stamina -= rand(2,3)
						var/danoso = (dano3 + (dano3 * 1.1))
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.espada == 2)
						flick("espada",usr)
						M.stamina -= rand(1,3)
						var/danoso = (dano3 + (dano3 * 1.1))
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					M.hp -= dano3
					s_damage(M,dano3,"black")
					M.KO()
					var/random = rand(1,3)
					if(random == 3)
						if(dano3 < 0)
							view(6) << "[M] desvia do ataque de [usr]!"
						if(dano3 < 10 && dano3 > 0)
							view(6) << "[usr] ataca [M] causando um dano fraco de [dano3]! ficando com [M.hp]"
						if(dano3 < 30 && dano3 > 10)
							view(6) << "[usr] ataca [M] causando um dano de [dano3]! ficando com [M.hp]"
						if(dano3 < 50 && dano3 > 30)
							view(6) << "[usr] ataca [M] causando um dano de [dano3]! ficando com [M.hp]"
						if(dano3 < 100 && dano3 > 50)
							view(5) << "[usr] ataca [M] causando um grande dano de [dano3] ficando com [M.hp]"
						if(dano3 > 100)
							view(6) << "[usr] ataca [M] causando um imenso dano de [dano3] ficando com [M.hp]"
					return
				if(usr.dir == 4 && M.x == usr.x+1 && M.y == usr.y)
					if(M.ko == 1)
						return
					usr.stamina -= rand(1,3)
					var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.FolegoPontos)/10)
					var/dano1 = ataque
					var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/10)
					var/dano2 = (defesa)
					var/dano3 = round((dano1 - dano2))
					flick("sparhit",M)
					if(usr.espada == null)
						usr.espada = 0
					if(dano3 < 0)
						flick("sparfury",usr)

						var/dano4 = round((ataque * 0.1))
						M.hp -= dano4
						s_damage(M,dano4,"black")
						M.KO()
						return
					if(M.escudo == 1)
						flick("sparfury",usr)
						usr.chakra -= rand(3,5)
						var/danoso = (dano3 * 0.5)
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.Jyuuken == 1)
						flick("sparfury",usr)
						var/danoso = (dano3 * 3)
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						M.chakra -= rand(1,3)
						return
					if(usr.espada == 3)
						flick("sparfury",usr)
						M.stamina -= rand(1,2)
						var/danoso = (dano3 + (dano3 * 1.1))
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.espada == 2)
						flick("espada",usr)
						M.stamina -= rand(2,3)
						var/danoso = (dano3 + (dano3 * 1.1))
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.espada == 2)
						flick("espada",usr)
						M.stamina -= rand(1,3)
						var/danoso = (dano3 + (dano3 * 1.1))
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					M.hp -= dano3
					s_damage(M,dano3,"black")
					M.KO()
					var/random = rand(1,3)
					if(random == 3)
						if(dano3 < 0)
							view(6) << "[M] desvia do ataque de [usr]!"
						if(dano3 < 10 && dano3 > 0)
							view(6) << "[usr] ataca [M] causando um dano fraco de [dano3]! ficando com [M.hp]"
						if(dano3 < 30 && dano3 > 10)
							view(6) << "[usr] ataca [M] causando um dano de [dano3]! ficando com [M.hp]"
						if(dano3 < 50 && dano3 > 30)
							view(6) << "[usr] ataca [M] causando um dano de [dano3]! ficando com [M.hp]"
						if(dano3 < 100 && dano3 > 50)
							view(5) << "[usr] ataca [M] causando um grande dano de [dano3] ficando com [M.hp]"
						if(dano3 > 100)
							view(6) << "[usr] ataca [M] causando um imenso dano de [dano3] ficando com [M.hp]"
					return
				if(usr.dir == 8 && M.x == usr.x-1 && M.y == usr.y)
					if(M.ko == 1)
						return
					usr.stamina -= rand(1,3)
					var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.FolegoPontos)/10)
					var/dano1 = ataque
					var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/10)
					var/dano2 = (defesa)
					var/dano3 = round((dano1 - dano2))
					flick("sparhit",M)
					if(usr.espada == null)
						usr.espada = 0
					if(dano3 < 0)
						flick("sparfury",usr)

						var/dano4 = round((ataque * 0.1))
						M.hp -= dano4
						s_damage(M,dano4,"black")
						M.KO()
						return
					if(M.escudo == 1)
						flick("sparfury",usr)
						usr.chakra -= rand(3,5)
						var/danoso = (dano3 * 0.5)
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.Jyuuken == 1)
						flick("sparfury",usr)
						var/danoso = (dano3 * 3)
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						M.chakra -= rand(1,3)
						return
					if(usr.espada == 3)
						flick("sparfury",usr)
						M.stamina -= rand(1,2)
						var/danoso = (dano3 + (dano3 * 1.1))
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.espada == 2)
						flick("espada",usr)
						M.stamina -= rand(2,3)
						var/danoso = (dano3 + (dano3 * 1.1))
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.espada == 2)
						flick("espada",usr)
						M.stamina -= rand(1,3)
						var/danoso = (dano3 + (dano3 * 1.1))
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					M.hp -= dano3
					s_damage(M,dano3,"black")
					M.KO()
					var/random = rand(1,3)
					if(random == 3)
						if(dano3 < 0)
							view(6) << "[M] desvia do ataque de [usr]!"
						if(dano3 < 10 && dano3 > 0)
							view(6) << "[usr] ataca [M] causando um dano fraco de [dano3]! ficando com [M.hp]"
						if(dano3 < 30 && dano3 > 10)
							view(6) << "[usr] ataca [M] causando um dano de [dano3]! ficando com [M.hp]"
						if(dano3 < 50 && dano3 > 30)
							view(6) << "[usr] ataca [M] causando um dano de [dano3]! ficando com [M.hp]"
						if(dano3 < 100 && dano3 > 50)
							view(5) << "[usr] ataca [M] causando um grande dano de [dano3] ficando com [M.hp]"
						if(dano3 > 100)
							view(6) << "[usr] ataca [M] causando um imenso dano de [dano3] ficando com [M.hp]"
					return
			for(var/mob/rounnin/M in oview(1))
				if(usr.dir == 1 && M.y == usr.y+1 && M.x == usr.x)
					if(M.ko == 1)
						return
					usr.stamina -= rand(1,3)
					var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.FolegoPontos)/10)
					var/dano1 = ataque
					var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/5)
					var/dano2 = (defesa)
					var/dano3 = round((dano1 - dano2))
					flick("sparhit",M)
					if(usr.espada == null)
						usr.espada = 0
					if(dano3 < 0)
						flick("sparfury",usr)

						var/dano4 = round((ataque * 0.1))
						M.hp -= dano4
						s_damage(M,dano4,"black")
						M.KO()
						return
					if(M.escudo == 1)
						flick("sparfury",usr)
						usr.chakra -= rand(3,5)
						var/danoso = (dano3 * 0.5)
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.Jyuuken == 1)
						flick("sparfury",usr)
						var/danoso = (dano3 * 3)
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						M.chakra -= rand(1,3)
						return
					if(usr.espada == 3)
						flick("sparfury",usr)
						M.stamina -= rand(1,2)
						var/danoso = (dano3 + (dano3 * 1.1))
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.espada == 2)
						flick("espada",usr)
						M.stamina -= rand(2,3)
						var/danoso = (dano3 + (dano3 * 1.1))
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.espada == 2)
						flick("espada",usr)
						M.stamina -= rand(1,3)
						var/danoso = (dano3 + (dano3 * 1.1))
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					s_damage(M,dano3,"black")
					M.KO()
					var/random = rand(1,3)
					if(random == 3)
						if(dano3 < 0)
							view(6) << "[M] desvia do ataque de [usr]!"
						if(dano3 < 10 && dano3 > 0)
							view(6) << "[usr] ataca [M] causando um dano fraco de [dano3]! ficando com [M.hp]"
						if(dano3 < 30 && dano3 > 10)
							view(6) << "[usr] ataca [M] causando um dano de [dano3]! ficando com [M.hp]"
						if(dano3 < 50 && dano3 > 30)
							view(6) << "[usr] ataca [M] causando um dano de [dano3]! ficando com [M.hp]"
						if(dano3 < 100 && dano3 > 50)
							view(5) << "[usr] ataca [M] causando um grande dano de [dano3] ficando com [M.hp]"
						if(dano3 > 100)
							view(6) << "[usr] ataca [M] causando um imenso dano de [dano3] ficando com [M.hp]"
					return
				if(usr.dir == 2 && M.y == usr.y-1 && M.x == usr.x)
					if(M.ko == 1)
						return
					usr.stamina -= rand(1,3)
					var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.FolegoPontos)/10)
					var/dano1 = ataque
					var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/10)
					var/dano2 = (defesa)
					var/dano3 = round((dano1 - dano2))
					flick("sparhit",M)
					if(usr.espada == null)
						usr.espada = 0
					if(dano3 < 0)
						flick("sparfury",usr)

						var/dano4 = round((ataque * 0.1))
						M.hp -= dano4
						s_damage(M,dano4,"black")
						M.KO()
						return
					if(M.escudo == 1)
						flick("sparfury",usr)
						usr.chakra -= rand(3,5)
						var/danoso = (dano3 * 0.5)
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.Jyuuken == 1)
						flick("sparfury",usr)
						var/danoso = (dano3 * 3)
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						M.chakra -= rand(1,3)
						return
					if(usr.espada == 3)
						flick("sparfury",usr)
						M.stamina -= rand(1,2)
						var/danoso = (dano3 + (dano3 * 1.1))
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.espada == 2)
						flick("espada",usr)
						M.stamina -= rand(2,3)
						var/danoso = (dano3 + (dano3 * 1.1))
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.espada == 2)
						flick("espada",usr)
						M.stamina -= rand(1,3)
						var/danoso = (dano3 + (dano3 * 1.1))
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					M.hp -= dano3
					s_damage(M,dano3,"black")
					M.KO()
					var/random = rand(1,3)
					if(random == 3)
						if(dano3 < 0)
							view(6) << "[M] desvia do ataque de [usr]!"
						if(dano3 < 10 && dano3 > 0)
							view(6) << "[usr] ataca [M] causando um dano fraco de [dano3]! ficando com [M.hp]"
						if(dano3 < 30 && dano3 > 10)
							view(6) << "[usr] ataca [M] causando um dano de [dano3]! ficando com [M.hp]"
						if(dano3 < 50 && dano3 > 30)
							view(6) << "[usr] ataca [M] causando um dano de [dano3]! ficando com [M.hp]"
						if(dano3 < 100 && dano3 > 50)
							view(5) << "[usr] ataca [M] causando um grande dano de [dano3] ficando com [M.hp]"
						if(dano3 > 100)
							view(6) << "[usr] ataca [M] causando um imenso dano de [dano3] ficando com [M.hp]"
					return
				if(usr.dir == 4 && M.x == usr.x+1 && M.y == usr.y)
					if(M.ko == 1)
						return
					usr.stamina -= rand(1,3)
					var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.FolegoPontos)/10)
					var/dano1 = ataque
					var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/5)
					var/dano2 = (defesa)
					var/dano3 = round((dano1 - dano2))
					flick("sparhit",M)
					if(usr.espada == null)
						usr.espada = 0
					if(dano3 < 0)
						flick("sparfury",usr)

						var/dano4 = round((ataque * 0.1))
						M.hp -= dano4
						s_damage(M,dano4,"black")
						M.KO()
						return
					if(M.escudo == 1)
						flick("sparfury",usr)
						usr.chakra -= rand(3,5)
						var/danoso = (dano3 * 0.5)
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.Jyuuken == 1)
						flick("sparfury",usr)
						var/danoso = (dano3 * 3)
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						M.chakra -= rand(1,3)
						return
					if(usr.espada == 3)
						flick("sparfury",usr)
						M.stamina -= rand(1,2)
						var/danoso = (dano3 + (dano3 * 1.1))
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.espada == 2)
						flick("espada",usr)
						M.stamina -= rand(2,3)
						var/danoso = (dano3 + (dano3 * 1.1))
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.espada == 2)
						flick("espada",usr)
						M.stamina -= rand(1,3)
						var/danoso = (dano3 + (dano3 * 1.1))
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					M.hp -= dano3
					s_damage(M,dano3,"black")
					M.KO()
					var/random = rand(1,3)
					if(random == 3)
						if(dano3 < 0)
							view(6) << "[M] desvia do ataque de [usr]!"
						if(dano3 < 10 && dano3 > 0)
							view(6) << "[usr] ataca [M] causando um dano fraco de [dano3]! ficando com [M.hp]"
						if(dano3 < 30 && dano3 > 10)
							view(6) << "[usr] ataca [M] causando um dano de [dano3]! ficando com [M.hp]"
						if(dano3 < 50 && dano3 > 30)
							view(6) << "[usr] ataca [M] causando um dano de [dano3]! ficando com [M.hp]"
						if(dano3 < 100 && dano3 > 50)
							view(5) << "[usr] ataca [M] causando um grande dano de [dano3] ficando com [M.hp]"
						if(dano3 > 100)
							view(6) << "[usr] ataca [M] causando um imenso dano de [dano3] ficando com [M.hp]"
					return
				if(usr.dir == 8 && M.x == usr.x-1 && M.y == usr.y)
					if(M.ko == 1)
						return
					usr.stamina -= rand(1,3)
					var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.FolegoPontos)/10)
					var/dano1 = ataque
					var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/10)
					var/dano2 = (defesa)
					var/dano3 = round((dano1 - dano2))
					flick("sparhit",M)
					if(usr.espada == null)
						usr.espada = 0
					if(dano3 < 0)
						flick("sparfury",usr)

						var/dano4 = round((ataque * 0.1))
						M.hp -= dano4
						s_damage(M,dano4,"black")
						M.KO()
						return
					if(M.escudo == 1)
						flick("sparfury",usr)
						usr.chakra -= rand(3,5)
						var/danoso = (dano3 * 0.5)
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.Jyuuken == 1)
						flick("sparfury",usr)
						var/danoso = (dano3 * 3)
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						M.chakra -= rand(1,3)
						return
					if(usr.espada == 3)
						flick("sparfury",usr)
						M.stamina -= rand(1,2)
						var/danoso = (dano3 + (dano3 * 1.1))
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.espada == 2)
						flick("espada",usr)
						M.stamina -= rand(2,3)
						var/danoso = (dano3 + (dano3 * 1.1))
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					if(usr.espada == 2)
						flick("espada",usr)
						M.stamina -= rand(1,3)
						var/danoso = (dano3 + (dano3 * 1.1))
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						return
					M.hp -= dano3
					s_damage(M,dano3,"black")
					M.KO()
					var/random = rand(1,3)
					if(random == 3)
						if(dano3 < 0)
							view(6) << "[M] desvia do ataque de [usr]!"
						if(dano3 < 10 && dano3 > 0)
							view(6) << "[usr] ataca [M] causando um dano fraco de [dano3]! ficando com [M.hp]"
						if(dano3 < 30 && dano3 > 10)
							view(6) << "[usr] ataca [M] causando um dano de [dano3]! ficando com [M.hp]"
						if(dano3 < 50 && dano3 > 30)
							view(6) << "[usr] ataca [M] causando um dano de [dano3]! ficando com [M.hp]"
						if(dano3 < 100 && dano3 > 50)
							view(5) << "[usr] ataca [M] causando um grande dano de [dano3] ficando com [M.hp]"
						if(dano3 > 100)
							view(6) << "[usr] ataca [M] causando um imenso dano de [dano3] ficando com [M.hp]"
					return
	Finalizar
		icon = 'Barra.dmi'
		icon_state = "11"
		layer = MOB_LAYER+10010
		New(client/C) screen_loc = "11,1", C.screen+=src
		Click()
			if(usr.descansando == 1)
				usr << "Você está descansando!"
				return
			for(var/mob/M in oview(1))
				if(usr.dir == 1 && M.y == usr.y+1 && M.x == usr.x)
					if(M.ko == 1)
						world << "<b>[M] foi morto por [usr]</b>"
						if(istype(M,/mob/rounnin))
							del(M)
							var/XP = rand(1,300)
							usr.ForcaExp += XP
							usr.ControleExp += XP
							usr.InteligenciaExp += XP
							usr.FolegoExp += XP
							usr.LevelUp()
							usr.dinheiro += 4
							usr.rounninq += 1
						for(var/obj/chunnin/O in usr.contents)
							O.loc = locate(usr.x,usr.y+1,usr.z)

						if(M.ninja == "Akatsuki")
							M.loc = locate(23,535,2)
							M.client.eye = M.loc
							return
						if(M.vila == "Suna")
							M.loc = locate(112,189,1)
							M.client.eye = M.loc
							return
						if(M.vila == "Nevoa")
							M.loc = locate(868,83,1)
							M.client.eye = M.loc
							return
						if(M.sclan == 1)
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.sclan == 0)
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Akimichi")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Nara")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Hyuuga")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Uchiha")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Aburame")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Inuzuka")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return

				if(usr.dir == 2 && M.y == usr.y-1 && M.x == usr.x)
					if(M.ko == 1)
						world << "<b>[M] foi morto por [usr]</b>"
						if(istype(M,/mob/rounnin))
							del(M)
							var/XP = rand(1,300)
							usr.ForcaExp += XP
							usr.ControleExp += XP
							usr.InteligenciaExp += XP
							usr.FolegoExp += XP
							usr.LevelUp()
							usr.dinheiro += 4
							usr.rounninq += 1
						for(var/obj/chunnin/O in usr.contents)
							O.loc = locate(usr.x,usr.y+1,usr.z)

						if(M.ninja == "Akatsuki")
							M.loc = locate(23,535,2)
							M.client.eye = M.loc
							return
						if(M.vila == "Suna")
							M.loc = locate(112,189,1)
							M.client.eye = M.loc
							return
						if(M.vila == "Nevoa")
							M.loc = locate(868,83,1)
							M.client.eye = M.loc
							return
						if(M.sclan == 1)
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.sclan == 0)
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Akimichi")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Nara")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Hyuuga")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Uchiha")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Aburame")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Inuzuka")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return

				if(usr.dir == 4 && M.x == usr.x+1 && M.y == usr.y)
					if(M.ko == 1)
						world << "<b>[M] foi morto por [usr]</b>"
						if(istype(M,/mob/rounnin))
							del(M)
							var/XP = rand(1,300)
							usr.ForcaExp += XP
							usr.ControleExp += XP
							usr.InteligenciaExp += XP
							usr.FolegoExp += XP
							usr.LevelUp()
							usr.dinheiro += 4
							usr.rounninq += 1
						for(var/obj/chunnin/O in usr.contents)
							O.loc = locate(usr.x,usr.y+1,usr.z)

						if(M.ninja == "Akatsuki")
							M.loc = locate(23,535,2)
							M.client.eye = M.loc
							return
						if(M.vila == "Suna")
							M.loc = locate(112,189,1)
							M.client.eye = M.loc
							return
						if(M.vila == "Nevoa")
							M.loc = locate(868,83,1)
							M.client.eye = M.loc
							return
						if(M.sclan == 1)
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.sclan == 0)
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Akimichi")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Nara")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Hyuuga")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Uchiha")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Aburame")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Inuzuka")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return

				if(usr.dir == 8 && M.x == usr.x-1 && M.y == usr.y)
					if(M.ko == 1)
						world << "<b>[M] foi morto por [usr]</b>"
						if(istype(M,/mob/rounnin))
							del(M)
							var/XP = rand(1,300)
							usr.ForcaExp += XP
							usr.ControleExp += XP
							usr.InteligenciaExp += XP
							usr.FolegoExp += XP
							usr.LevelUp()
							usr.dinheiro += 4
							usr.rounninq += 1
						for(var/obj/chunnin/O in usr.contents)
							O.loc = locate(usr.x,usr.y+1,usr.z)

						if(M.ninja == "Akatsuki")
							M.loc = locate(23,535,2)
							M.client.eye = M.loc
							return
						if(M.vila == "Suna")
							M.loc = locate(112,189,1)
							M.client.eye = M.loc
							return
						if(M.vila == "Nevoa")
							M.loc = locate(868,83,1)
							M.client.eye = M.loc
							return
						if(M.sclan == 1)
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.sclan == 0)
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Akimichi")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Nara")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Hyuuga")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Uchiha")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Aburame")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Inuzuka")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return

	Finalizar2
		icon = 'Barra.dmi'
		icon_state = "12"
		layer = MOB_LAYER+10001
		New(client/C) screen_loc = "12,1", C.screen+=src
		Click()
			if(usr.descansando == 1)
				usr << "Você está descansando!"
				return
			for(var/mob/M in oview(1))
				if(usr.dir == 1 && M.y == usr.y+1 && M.x == usr.x)
					if(M.ko == 1)
						world << "<b>[M] foi morto por [usr]</b>"
						if(istype(M,/mob/rounnin))
							del(M)
							var/XP = rand(1,300)
							usr.ForcaExp += XP
							usr.ControleExp += XP
							usr.InteligenciaExp += XP
							usr.FolegoExp += XP
							usr.LevelUp()
							usr.dinheiro += 4
							usr.rounninq += 1
						for(var/obj/chunnin/O in usr.contents)
							O.loc = locate(usr.x,usr.y+1,usr.z)

						if(M.ninja == "Akatsuki")
							M.loc = locate(23,535,2)
							M.client.eye = M.loc
							return
						if(M.vila == "Suna")
							M.loc = locate(112,189,1)
							M.client.eye = M.loc
							return
						if(M.vila == "Nevoa")
							M.loc = locate(868,83,1)
							M.client.eye = M.loc
							return
						if(M.sclan == 1)
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.sclan == 0)
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Akimichi")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Nara")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Hyuuga")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Uchiha")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Aburame")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Inuzuka")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return

				if(usr.dir == 2 && M.y == usr.y-1 && M.x == usr.x)
					if(M.ko == 1)
						world << "<b>[M] foi morto por [usr]</b>"
						if(istype(M,/mob/rounnin))
							del(M)
							var/XP = rand(1,300)
							usr.ForcaExp += XP
							usr.ControleExp += XP
							usr.InteligenciaExp += XP
							usr.FolegoExp += XP
							usr.LevelUp()
							usr.dinheiro += 4
							usr.rounninq += 1
						for(var/obj/chunnin/O in usr.contents)
							O.loc = locate(usr.x,usr.y+1,usr.z)

						if(M.ninja == "Akatsuki")
							M.loc = locate(23,535,2)
							M.client.eye = M.loc
							return
						if(M.vila == "Suna")
							M.loc = locate(112,189,1)
							M.client.eye = M.loc
							return
						if(M.vila == "Nevoa")
							M.loc = locate(868,83,1)
							M.client.eye = M.loc
							return
						if(M.sclan == 1)
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.sclan == 0)
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Akimichi")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Nara")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Hyuuga")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Uchiha")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Aburame")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Inuzuka")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return

				if(usr.dir == 4 && M.x == usr.x+1 && M.y == usr.y)
					if(M.ko == 1)
						world << "<b>[M] foi morto por [usr]</b>"
						if(istype(M,/mob/rounnin))
							del(M)
							var/XP = rand(1,300)
							usr.ForcaExp += XP
							usr.ControleExp += XP
							usr.InteligenciaExp += XP
							usr.FolegoExp += XP
							usr.LevelUp()
							usr.dinheiro += 4
							usr.rounninq += 1
						for(var/obj/chunnin/O in usr.contents)
							O.loc = locate(usr.x,usr.y+1,usr.z)

						if(M.ninja == "Akatsuki")
							M.loc = locate(23,535,2)
							M.client.eye = M.loc
							return
						if(M.vila == "Suna")
							M.loc = locate(112,189,1)
							M.client.eye = M.loc
							return
						if(M.vila == "Nevoa")
							M.loc = locate(868,83,1)
							M.client.eye = M.loc
							return
						if(M.sclan == 1)
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.sclan == 0)
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Akimichi")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Nara")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Hyuuga")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Uchiha")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Aburame")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Inuzuka")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return

				if(usr.dir == 8 && M.x == usr.x-1 && M.y == usr.y)
					if(M.ko == 1)
						world << "<b>[M] foi morto por [usr]</b>"
						if(istype(M,/mob/rounnin))
							del(M)
							var/XP = rand(1,300)
							usr.ForcaExp += XP
							usr.ControleExp += XP
							usr.InteligenciaExp += XP
							usr.FolegoExp += XP
							usr.LevelUp()
							usr.dinheiro += 4
							usr.rounninq += 1
						for(var/obj/chunnin/O in usr.contents)
							O.loc = locate(usr.x,usr.y+1,usr.z)

						if(M.ninja == "Akatsuki")
							M.loc = locate(23,535,2)
							M.client.eye = M.loc
							return
						if(M.vila == "Suna")
							M.loc = locate(112,189,1)
							M.client.eye = M.loc
							return
						if(M.vila == "Nevoa")
							M.loc = locate(868,83,1)
							M.client.eye = M.loc
							return
						if(M.sclan == 1)
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.sclan == 0)
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Akimichi")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Nara")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Hyuuga")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Uchiha")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Aburame")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
						if(M.clan == "Inuzuka")
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return

	Descansar
		icon = 'Barra.dmi'
		icon_state = "16"
		layer = MOB_LAYER+10010
		New(client/C) screen_loc = "16,1", C.screen+=src
		Click()
			if(usr.aguardescanso==1)
				usr << "Você não pode parar de descansar até sair do agonizado!"
				return
			if(usr.descansando2==1)
				usr << "Aguarde um pouco para que você possa voltar a descansar!"
				return
			if(usr.descansando == 1)
				usr.icon_state = ""
				usr << "Você parou de descansar!"
				usr.descansando = 0
				usr.descansando2 = 1
				sleep(30)
				usr.descansando2 = 0
				return
			if(usr.stamina>=usr.maxstamina&&usr.chakra>=usr.chakramax&&usr.hp>=usr.hpmax)
				usr.icon_state = ""
				usr << "Você já está Descansado!"
				usr.descansando = 0
				return
			if(usr.stamina<0)
				usr.stamina = 0
			if(usr.chakra<0)
				usr.chakra = 0
			if(usr.hp<0)
				usr.hp = 0
			if(usr.ko == 1)
				usr << "Você está agonizado e portanto deve aguardar até que comece a descansar!"
				usr.aguardescanso=1
				sleep(50)
				if(usr.aguardescanso==0)
					return
				usr.move=1
				usr.ko = 0
				usr.aguardescanso=0
				if(usr.hp <= 0)
					usr.hp = 1
			usr << "Você está descansando!"
			usr.icon_state = "sparstand"
			usr.descansando = 1
			descanso
				if(usr.stamina>usr.maxstamina)
					usr.stamina = usr.maxstamina
				if(usr.chakra>usr.chakramax)
					usr.chakra = usr.chakramax
				if(usr.hp>usr.hpmax)
					usr.hp = usr.hpmax
				if(usr.stamina>=usr.maxstamina&&usr.chakra>=usr.chakramax&&usr.hp>=usr.hpmax)
					usr.icon_state = ""
					usr << "Você terminou de descansar!"
					usr.descansando = 0
					usr.descansando2 = 0
					return
				if(usr.descansando==1)
					sleep(15)
					if(usr.descansando2==1)
						return
					if(usr.stamina<usr.maxstamina)
						usr.stamina += usr.maxstamina/10
					if(usr.chakra<usr.chakramax)
						usr.chakra += usr.chakramax/10
					if(usr.hp<usr.hpmax)
						usr.hp += usr.hpmax/10
					if(usr.stamina>usr.maxstamina)
						usr.stamina = usr.maxstamina
					if(usr.chakra>usr.chakramax)
						usr.chakra = usr.chakramax
					if(usr.hp>usr.hpmax)
						usr.hp = usr.hpmax
					goto descanso
				else
					return
	Descansar2
		icon = 'Barra.dmi'
		icon_state = "17"
		layer = MOB_LAYER+10010
		New(client/C) screen_loc = "17,1", C.screen+=src
		Click()
			if(usr.aguardescanso==1)
				usr << "Você não pode parar de descansar até sair do agonizado!"
				return
			if(usr.descansando2==1)
				usr << "Aguarde um pouco para que você possa voltar a descansar!"
				return
			if(usr.descansando == 1)
				usr.icon_state = ""
				usr << "Você parou de descansar!"
				usr.descansando = 0
				usr.descansando2 = 1
				sleep(30)
				usr.descansando2 = 0
				return
			if(usr.stamina>=usr.maxstamina&&usr.chakra>=usr.chakramax&&usr.hp>=usr.hpmax)
				usr.icon_state = ""
				usr << "Você já está Descansado!"
				usr.descansando = 0
				return
			if(usr.stamina<0)
				usr.stamina = 0
			if(usr.chakra<0)
				usr.chakra = 0
			if(usr.hp<0)
				usr.hp = 0
			if(usr.ko == 1)
				usr << "Você está agonizado e portanto deve aguardar até que comece a descansar!"
				usr.aguardescanso=1
				sleep(50)
				if(usr.aguardescanso==0)
					return
				usr.move=1
				usr.ko = 0
				usr.aguardescanso=0
				if(usr.hp <= 0)
					usr.hp = 1
			usr << "Você está descansando!"
			usr.icon_state = "sparstand"
			usr.descansando = 1
			descanso
				if(usr.stamina>usr.maxstamina)
					usr.stamina = usr.maxstamina
				if(usr.chakra>usr.chakramax)
					usr.chakra = usr.chakramax
				if(usr.hp>usr.hpmax)
					usr.hp = usr.hpmax
				if(usr.stamina>=usr.maxstamina&&usr.chakra>=usr.chakramax&&usr.hp>=usr.hpmax)
					usr.icon_state = ""
					usr << "Você terminou de descansar!"
					usr.descansando = 0
					usr.descansando2 = 0
					return
				if(usr.descansando==1)
					sleep(15)
					if(usr.descansando2==1)
						return
					if(usr.stamina<usr.maxstamina)
						usr.stamina += usr.maxstamina/10
					if(usr.chakra<usr.chakramax)
						usr.chakra += usr.chakramax/10
					if(usr.hp<usr.hpmax)
						usr.hp += usr.hpmax/10
					if(usr.stamina>usr.maxstamina)
						usr.stamina = usr.maxstamina
					if(usr.chakra>usr.chakramax)
						usr.chakra = usr.chakramax
					if(usr.hp>usr.hpmax)
						usr.hp = usr.hpmax
					goto descanso
				else
					return
	Concentrar
		icon = 'Barra.dmi'
		icon_state = "13"
		layer = MOB_LAYER+10010
		New(client/C) screen_loc = "13,1", C.screen+=src
		Click()
			if(usr.descansando == 1)
				usr << "Você está descansando!"
				return
			if(usr.stamina <= 60)
				usr << "Você não tem stamina suficiente!"
				return
			if(usr.concentrar == 1)
				usr << "Espere mais tempo!"
				spawn(1800)usr.concentrar = 0
				return
			else
				usr.concentrar = 1
				usr.icon_state = ""
				spawn(1500)usr.concentrar = 0
			usr.icon_state = "sparstand"
			spawn(30)
				usr.stamina -= 60
				usr.chakra += 40
				usr.hp += 10
				usr.icon_state = ""
				usr << "Você terminou de concentrar!"
				usr << "Você terminou de concentrar!"
	Concentrar2
		icon = 'Barra.dmi'
		icon_state = "14"
		layer = MOB_LAYER+100010
		New(client/C) screen_loc = "14,1", C.screen+=src
		Click()
			if(usr.descansando == 1)
				usr << "Você está descansando!"
				return
			if(usr.stamina < 60)
				usr << "Você não tem stamina suficiente!"
				return

			if(usr.concentrar == 1)
				usr << "Espere mais tempo!"
				spawn(1800)usr.concentrar = 0
				return
			else
				usr.concentrar = 1
				usr.icon_state = ""
				spawn(1500)usr.concentrar = 0

			usr.icon_state = "sparstand"
			spawn(30)
				usr.stamina -= 60
				usr.chakra += 40
				usr.hp += 10

				usr.icon_state = ""
				usr << "Você terminou de concentrar!"

	Concentrar3
		icon = 'Barra.dmi'
		icon_state = "15"
		layer = MOB_LAYER+10010
		New(client/C) screen_loc = "15,1", C.screen+=src
		Click()
			if(usr.descansando == 1)
				usr << "Você está descansando!"
				return
			if(usr.stamina < 30)
				usr << "Você não tem stamina suficiente!"
				return
			if(usr.concentrar == 1)
				usr << "Espere mais tempo!"
				spawn(1800)usr.concentrar = 0
				return
			else
				usr.concentrar = 1
				usr.icon_state = ""
				spawn(1800)usr.concentrar = 0
			usr.icon_state = "sparstand"
			spawn(30)
				usr.stamina -= 60
				usr.chakra += 40
				usr.hp += 10
				usr.icon_state = ""
				usr << "Você terminou de concentrar!"

mob/var
	aguardescanso
	descansando2