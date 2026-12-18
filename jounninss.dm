obj/rounnin
	Katon
		icon = 'katon.dmi'
		icon_state = ""
		density = 1
		Bump()
			del(src)
mob/rounnin
	JounninSuna
		icon = 'Jounninss.dmi'
		icon_state = ""
		density = 1
		VelocidadePontos = 100
		ForcaPontos = 100
		InteligenciaPontos = 100
		ControlePontos = 100
		FolegoPontos = 100
		ChakraPontos = 100
		hp = 2000
		New()
			CicloAtk3()
	proc
		CicloAtk3()
			for(var/mob/personagens/M in oview(1,usr))
				if(M.vila == "Suna")
					return
				if(M.ko == 1)
					world << "[M] foi morto por [src]"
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
					return
				if(M.vila == "Suna")
					return
				flick("sparfury",src)
				var/ataque = ((src.VelocidadePontos + src.ForcaPontos + src.InteligenciaPontos))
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
					src.KO(M)
					M.chakra -= rand(1,3)

				else
					M.hp -= round(dano3)

					s_damage(M,dano3,"black")
					M.KO()
					src.KO(M)
				src.CicloAtk3()
				return
			for(var/mob/personagens/M in view(7))
				if(M.vila == "Suna")
					return
				var/randx = rand(1,2)
				if(randx == 2)
					view(9) << "[src] falou:<font color=red>Katon Housenka No Jutsu"
					M.hp -= 200

					s_damage(M,200,"black")
					M.KO()
					src.KO(M)
					s_missile(/obj/rounnin/Katon,src.loc,M,3)
					spawn(5) src.CicloAtk3()
				else
					walk_to(src,M,1)
					M.hp -= 200

					s_damage(M,200,"black")
					M.KO()
					src.KO(M)
					spawn(5) src.CicloAtk3()
				return
			var/moverand = rand(1,50)
			if(moverand == 1)
				src.Move(locate(src.x+1,src.y,src.z))
			if(moverand == 2)
				src.Move(locate(src.x-1,src.y,src.z))
			if(moverand == 3)
				src.Move(locate(src.x,src.y+1,src.z))
			if(moverand == 4)
				src.Move(locate(src.x,src.y-1,src.z))
			spawn(5) src.CicloAtk3()
	JounninSuna2
		icon = 'Jounninss.dmi'
		icon_state = ""
		density = 1
		VelocidadePontos = 200
		ForcaPontos = 200
		InteligenciaPontos = 200
		ControlePontos = 200
		FolegoPontos = 200
		ChakraPontos = 200
		hp = 3000
		New()
			CicloAtk2()
	proc
		CicloAtk2()
			for(var/mob/personagens/M in oview(1,usr))
				if(M.vila == "Suna")
					return
				if(M.ko == 1)
					world << "[M] foi morto por [src]"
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
					return
				if(M.vila == "Suna")
					return
				flick("sparfury",src)
				var/ataque = ((src.VelocidadePontos + src.ForcaPontos + src.InteligenciaPontos))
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
					src.KO(M)
					M.chakra -= rand(1,3)

				else
					M.hp -= round(dano3)

					s_damage(M,dano3,"black")
					M.KO()
					src.KO(M)
				src.CicloAtk2()
				return
			for(var/mob/personagens/M in view(7))
				if(M.vila == "Suna")
					return
				var/randx = rand(2,2)
				if(randx == 2)
					view(9) << "[src] falou:<font color=red>Katon Housenka No Jutsu"
					M.hp -= 200

					s_damage(M,200,"black")
					M.KO()
					src.KO(M)
					s_missile(/obj/rounnin/Katon,src.loc,M,3)
					spawn(5) src.CicloAtk2()
				else
					walk_to(src,M,1)
					spawn(5) src.CicloAtk2()
				return
				if(M.vila == "Suna")
					return
			var/moverand = rand(1,4)
			if(moverand == 5)
				src.Move(locate(src.x+1,src.y,src.z))
			if(moverand == 6)
				src.Move(locate(src.x-1,src.y,src.z))
			if(moverand == 7)
				src.Move(locate(src.x,src.y+1,src.z))
			if(moverand == 8)
				src.Move(locate(src.x,src.y-1,src.z))
			spawn(5) src.CicloAtk2()
mob/var/say_delay = 0