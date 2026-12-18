mob/som
	verb
		Hibiki_no_chitai()
			set category = "Jutsus"
			if(usr.stamina <= 50)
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
			if(usr.antiflood == 1)
				spawn(20)
					usr.antiflood = 0
				return
			usr.antiflood = 1
			usr.stamina -= 50

			usr.chakra -= 200

			oview(9) << "[usr.name] falou: Hibiki no chitai"
			sleep(10)
			for(var/mob/M as mob in oview(2))
				var/D =   round((((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)/2) / get_dist(usr,M)) * rand(2,2) - round((M.VelocidadePontos + M.ForcaPontos + M.InteligenciaPontos)))
				if(D < 2)
					D = 1
				M.hp -= D
				s_damage(M,D,"black")

				usr.antiflood = 0
				M.KO()
		Hibiki_no_yami(var/mob/M as mob in oview(1))
			set category = "Jutsus"
			if(usr.stamina <=15)
				usr << "Você está sem energia!"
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
			if(usr.antiflood == 1)
				spawn(20)
					usr.antiflood = 0
				return
			sleep(20)
			if(M in oview(2))
				usr.antiflood = 1
				usr.stamina -= 15

				usr.chakra -= 30

				var/G = new /mob/genjutsu(locate(543,9,2))
				G:name = M.name
				G:icon = M.icon
				G:overlays = M.overlays
				M.client.perspective = MOB_PERSPECTIVE
				M.client.eye = G
				M.move = 0
				if(((VelocidadePontos + ForcaPontos + FolegoPontos)) > ((M.VelocidadePontos + M.ForcaPontos + M.InteligenciaPontos)))
					var/time = round((((VelocidadePontos + ForcaPontos + FolegoPontos)) - ((M.VelocidadePontos + M.ForcaPontos + M.InteligenciaPontos))) * 20)
					usr<<"[time]"
					spawn(time)
						del(G)
						M.client.perspective = EYE_PERSPECTIVE
						M.client.eye = M
						M.move = 1
						usr.antiflood = 0
				else
					var/time = round((((M.VelocidadePontos + M.ForcaPontos + M.InteligenciaPontos)) - ((VelocidadePontos + ForcaPontos + FolegoPontos)) + 2) * 10)
					spawn(time)
						usr<<"[time]"
						del(G)
						M.client.perspective = EYE_PERSPECTIVE
						M.client.eye = M
						M.move = 1
						M<<"Você quebrou o genjutsu!"
						usr.antiflood = 0