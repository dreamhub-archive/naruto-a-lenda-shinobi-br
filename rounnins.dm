obj/rounnin
	Katon
		icon = 'katon.dmi'
		icon_state = ""
		density = 1
		Bump()
			del(src)
mob/rounnin
	Rounnin
		icon = 'rounnin.dmi'
		icon_state = ""
		density = 1
		VelocidadePontos = 300
		ForcaPontos = 390
		InteligenciaPontos = 200
		ControlePontos = 200
		FolegoPontos = 230
		ChakraPontos = 200
		hp = 2000
		New()
			CicloAtk()
	Rounnin2
		icon = 'rounnin2.dmi'
		icon_state = ""
		density = 1
		VelocidadePontos = 370
		ForcaPontos = 480
		InteligenciaPontos = 270
		ControlePontos = 290
		FolegoPontos = 300
		ChakraPontos = 221
		hp = 2500
		New()
			CicloAtk()
	Rounnin3
		icon = 'rounnin3.dmi'
		icon_state = ""
		density = 1
		VelocidadePontos = 450
		ForcaPontos = 492
		InteligenciaPontos = 260
		ControlePontos = 360
		FolegoPontos = 350
		ChakraPontos = 250
		hp = 3000
		New()
			CicloAtk()
	Rounnin4
		icon = 'rounnin4.dmi'
		icon_state = ""
		density = 1
		VelocidadePontos = 530
		ForcaPontos = 600
		InteligenciaPontos = 250
		ControlePontos = 400
		FolegoPontos = 450
		ChakraPontos = 300
		hp = 4000
		New()
			CicloAtk()
	proc
		CicloAtk()
			bater
			for(var/mob/personagens/M in view(10))
				if(M in oview(1,src))
					if(M.hp <= 0)
						world << "[M] foi morto por [src]"
						for(var/obj/chunnin/O in M.contents)
							O.loc = locate(M.x,M.y+1,M.z)
						if(M.ninja == "Akatsuki")
							M.loc = locate(23,535,2)
							M.client.eye = M.loc
						if(M.vila == "Suna")
							M.loc = locate(112,189,1)
							M.client.eye = M.loc
						if(M.vila == "Nevoa")
							M.loc = locate(868,83,1)
							M.client.eye = M.loc
						else
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
						sleep(25)
						goto bater
						return
					else
						flick("sparfury",src)
						var/ataque = ((src.VelocidadePontos + src.ForcaPontos + src.InteligenciaPontos)/10)
						var/dano1 = (ataque * 2)
						var/defesa = ((M.VelocidadePontos + M.ForcaPontos/2))
						var/dano2 = (defesa)
						var/dano3 = (dano1 - dano2)
						flick("sparhit",M)
						if(dano3 < 0)
							M.hp -= 1

							s_damage(M,1,"black")
							M.KO()
							sleep(25)
							goto bater
							return
						if(src.Jyuuken == 1)
							var/danoso = (dano3 * 5)
							M.hp -= danoso

							s_damage(M,danoso,"black")
							M.KO()
							M.chakra -= rand(1,3)

							sleep(25)
							goto bater
							return
						else
							var/danoso = (dano3)
							M.hp -= danoso

							s_damage(M,danoso,"black")
							M.KO()
							sleep(25)
							goto bater
							return
				if(M in oview(6,src))
					var/randx = rand(1,2)
					if(randx == 2)
						view(9) << "[src] falou:<font color=red>Katon Housenka No Jutsu"
						M.hp -= 50

						s_damage(M,50,"black")
						M.KO()
						s_missile(/obj/rounnin/Katon,src.loc,M,3)
						if(M.hp <= 0)
							world << "[M] foi morto por [src]"
							for(var/obj/chunnin/O in M.contents)
								O.loc = locate(M.x,M.y+1,M.z)
							if(M.ninja == "Akatsuki")
								M.loc = locate(23,535,2)
								M.client.eye = M.loc
								sleep(25)
								goto bater
								return
							if(M.vila == "Suna")
								M.loc = locate(112,189,1)
								M.client.eye = M.loc
								sleep(25)
								goto bater
								return
							if(M.vila == "Nevoa")
								M.loc = locate(868,83,1)
								M.client.eye = M.loc
								sleep(25)
								goto bater
								return
							else
								M.loc = locate(455,661,1)
								M.client.eye = M.loc
								sleep(25)
								goto bater
								return
						sleep(25)
						goto bater
						return
					else
						walk_to(src,M,1,5)
						sleep(25)
						goto bater
						return
				else
					walk_to(src,0)
					var/moverand = rand(1,4)
					if(moverand == 1)
						src.Move(locate(src.x+1,src.y,src.z))
					if(moverand == 2)
						src.Move(locate(src.x-1,src.y,src.z))
					if(moverand == 3)
						src.Move(locate(src.x,src.y+1,src.z))
					if(moverand == 4)
						src.Move(locate(src.x,src.y-1,src.z))
					sleep(25)
					goto bater
					return
			var/moverand = rand(1,4)
			if(moverand == 1)
				src.Move(locate(src.x+1,src.y,src.z))
			if(moverand == 2)
				src.Move(locate(src.x-1,src.y,src.z))
			if(moverand == 3)
				src.Move(locate(src.x,src.y+1,src.z))
			if(moverand == 4)
				src.Move(locate(src.x,src.y-1,src.z))
			sleep(25)
			goto bater
			return
			/*for(var/mob/personagens/M as mob in get_step(src,dir))
				if(M.hp <= 0)
					world << "[M] foi morto por [src]"
					for(var/obj/chunnin/O in M.contents)
						O.loc = locate(M.x,M.y+1,M.z)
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
					else
						M.loc = locate(455,661,1)
						M.client.eye = M.loc
						return
				else
					flick("sparfury",src)
					var/ataque = ((src.VelocidadePontos + src.ForcaPontos + src.InteligenciaPontos)/10)
					var/dano1 = (ataque * 2)
					var/defesa = ((M.VelocidadePontos + M.ForcaPontos))
					var/dano2 = (defesa)
					var/dano3 = (dano1 - dano2)
					if(dano3 < 0)
						return
					if(src.Jyuuken == 1)
						var/danoso = (dano3 * 5)
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						M.chakra -= rand(1,3)
						spawn(25) src.CicloAtk()
						return
					else
						var/danoso = (dano3)
						M.hp -= danoso
						s_damage(M,danoso,"black")
						M.KO()
						spawn(25) src.CicloAtk()
						return
			for(var/mob/personagens/M as mob in oview(5))
				var/randx = rand(1,2)
				if(randx == 2)
					view(9) << "[src] falou:<font color=red>Katon Housenka No Jutsu"
					M.hp -= 50
					s_damage(M,50,"black")
					M.KO()
					s_missile(/obj/rounnin/Katon,src.loc,M,3)
					if(M.hp <= 0)
						world << "[M] foi morto por [src]"
						for(var/obj/chunnin/O in M.contents)
							O.loc = locate(M.x,M.y+1,M.z)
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
						else
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
							return
					spawn(25) src.CicloAtk()
					return
				else
					walk_to(src,M,1,5)
					spawn(25) src.CicloAtk()
					return
			var/moverand = rand(1,4)
			if(moverand == 1)
				src.Move(locate(src.x+1,src.y,src.z))
			if(moverand == 2)
				src.Move(locate(src.x-1,src.y,src.z))
			if(moverand == 3)
				src.Move(locate(src.x,src.y+1,src.z))
			if(moverand == 4)
				src.Move(locate(src.x,src.y-1,src.z))
			spawn(25) src.CicloAtk()
			return*/
	Tigre
		icon = 'tigre.dmi'
		icon_state = ""
		VelocidadePontos = 100
		ForcaPontos = 180
		InteligenciaPontos = 80
		ControlePontos = 80
		FolegoPontos = 80
		hp = 700
		New()
			//usr.tigre(list(usr.icon,'tigre.dmi'))
			tigre('tigre.dmi',"")
			CicloAtk6()
	proc
		CicloAtk6()
			bater
			for(var/mob/personagens/M in view(10))
				if(M in oview(1,src))
					if(M.hp <= 0)
						world << "[M] foi morto por [src]"
						for(var/obj/chunnin/O in M.contents)
							O.loc = locate(M.x,M.y+1,M.z)
						if(M.ninja == "Akatsuki")
							M.loc = locate(23,535,2)
							M.client.eye = M.loc
						if(M.vila == "Suna")
							M.loc = locate(112,189,1)
							M.client.eye = M.loc
						if(M.vila == "Nevoa")
							M.loc = locate(868,83,1)
							M.client.eye = M.loc
						else
							M.loc = locate(455,661,1)
							M.client.eye = M.loc
						sleep(25)
						goto bater
						return
					else
						var/ataque = ((src.VelocidadePontos + src.ForcaPontos + src.InteligenciaPontos)/10)
						var/dano1 = (ataque * 2)
						var/defesa = ((M.VelocidadePontos + M.ForcaPontos/2))
						var/dano2 = (defesa)
						var/dano3 = (dano1 - dano2)
						flick("sparhit",M)
						if(dano3 < 0)
							M.hp -= 1

							s_damage(M,1,"black")
							M.KO()
							sleep(25)
							goto bater
							return
						if(src.Jyuuken == 1)
							var/danoso = (dano3 * 5)
							M.hp -= danoso

							s_damage(M,danoso,"black")
							M.KO()
							M.chakra -= rand(1,3)

							sleep(25)
							goto bater
							return
						else
							var/danoso = (dano3)
							M.hp -= danoso

							s_damage(M,danoso,"black")
							M.KO()
							sleep(25)
							goto bater
							return
				if(M in oview(6,src))
					walk_to(src,M,1,5)
					sleep(25)
					goto bater
					return
				else
					walk_to(src,0)
					var/moverand = rand(1,4)
					if(moverand == 1)
						src.Move(locate(src.x+1,src.y,src.z))
					if(moverand == 2)
						src.Move(locate(src.x-1,src.y,src.z))
					if(moverand == 3)
						src.Move(locate(src.x,src.y+1,src.z))
					if(moverand == 4)
						src.Move(locate(src.x,src.y-1,src.z))
					sleep(25)
					goto bater
					return
			var/moverand = rand(1,4)
			if(moverand == 1)
				src.Move(locate(src.x+1,src.y,src.z))
			if(moverand == 2)
				src.Move(locate(src.x-1,src.y,src.z))
			if(moverand == 3)
				src.Move(locate(src.x,src.y+1,src.z))
			if(moverand == 4)
				src.Move(locate(src.x,src.y-1,src.z))
			sleep(25)
			goto bater
			return
	Rounnin5
		name = "Rounnin do Som"
		icon = 'RounninS.dmi'
		icon_state = ""
		density = 1
		VelocidadePontos = 500
		ForcaPontos = 850
		InteligenciaPontos = 400
		ControlePontos = 800
		FolegoPontos = 600
		ChakraPontos = 400
		hp = 5500
		New()
			CicloAtk()
	Rounnin6
		name = "Orochimaru"
		icon = 'orochimaru.dmi'
		icon_state = ""
		density = 1
		VelocidadePontos = 5000
		ForcaPontos = 3050
		InteligenciaPontos = 3400
		ControlePontos = 2800
		FolegoPontos = 5600
		ChakraPontos = 6400
		velocidade = 1
		hp = 20500
		New()
			CicloAtk()
mob/rounnin
	proc
		Reviver()
			z = 0
			var/loc_inicial = initial(loc)
			if(loc_inicial)
				spawn(3000)
					loc = loc_inicial
					VelocidadePontos = initial(VelocidadePontos)
					ForcaPontos = initial(ForcaPontos)
					InteligenciaPontos = initial(InteligenciaPontos)
					ControlePontos = initial(ControlePontos)
					FolegoPontos = initial(FolegoPontos)
					ChakraPontos = initial(ChakraPontos)
					hp = initial(hp)
					if(!z) del src
					return
