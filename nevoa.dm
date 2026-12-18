mob/rounnin
	JounninNevoa
		icon = 'Jounninsn.dmi'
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
			CicloAtk10()
	proc
		CicloAtk10()
			for(var/mob/personagens/M in oview(1,usr))
				if(M.vila == "Nevoa")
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
						M.loc = locate(201,125,2)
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
				if(M.vila == "Nevoa")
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
					M.chakra -= rand(1,3)

				else
					var/danoso = (dano3)
					M.hp -= danoso

					s_damage(M,danoso,"black")
					M.KO()
				src.CicloAtk10()
				return
			for(var/mob/personagens/M in view(7))
				if(M.vila == "Nevoa")
					return
				var/randx = rand(1,2)
				if(randx == 2)
					view(9) << "[src] falou:<font color=red>Katon Housenka No Jutsu"
					M.hp -= 200

					s_damage(M,200,"black")
					M.KO()
					s_missile(/obj/rounnin/Katon,src.loc,M,3)
					spawn(5) src.CicloAtk10()
				else
					walk_to(src,M,1)
					M.hp -= 200

					s_damage(M,200,"black")
					M.KO()
					spawn(5) src.CicloAtk10()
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
			spawn(5) src.CicloAtk10()
	JounninNevoa2
		icon = 'Jounninsn.dmi'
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
			CicloAtk11()
	proc
		CicloAtk11()
			for(var/mob/personagens/M in oview(1,usr))
				if(M.vila == "Nevoa")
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
						usr.loc = locate(201,125,2)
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
				if(M.vila == "Nevoa")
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
					M.chakra -= rand(1,3)

				else
					var/danoso = (dano3)
					M.hp -= danoso

					s_damage(M,danoso,"black")
					M.KO()
				src.CicloAtk11()
				return
			for(var/mob/personagens/M in view(7))
				if(M.vila == "Nevoa")
					return
				var/randx = rand(2,2)
				if(randx == 2)
					view(9) << "[src] falou:<font color=red>Katon Housenka No Jutsu"
					M.hp -= 200

					s_damage(M,200,"black")
					M.KO()
					s_missile(/obj/rounnin/Katon,src.loc,M,3)
					spawn(5) src.CicloAtk11()
				else
					walk_to(src,M,1)
					spawn(5) src.CicloAtk11()
				return
				if(M.vila == "Nevoa")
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
			spawn(5) src.CicloAtk11()

mob/pergaminhos
	chokih
		name = "chokih"
		icon = 'Mestres.dmi'
		icon_state = "nevoa1"
		DblClick()
			set src in oview(2)
			var/a = new/obj/itens/Pergaminho
			var/b = new/obj/itens/Pergaminho2
			var/c = new/obj/itens/Pergaminho3
			var/d = new/obj/itens/Pergaminho6
			if(a in usr.contents)
				return
			usr.contents += a
			usr.contents += b
			usr.contents += c
			usr.contents += d
			usr << "Você recebeu os Pergaminhos Iniciais"
mob/NPCS
	Jounnin8
		icon = 'Mestres.dmi'
		icon_state = "nevoa1"
	Jounnin9
		icon = 'Mestres.dmi'
		icon_state = "nevoa2"
	Jounnin10
		icon = 'Mestres.dmi'
		icon_state = "nevoa3"
	New()
		spawn(60) src.Clicloandar()




mob
	LOJAS
		Jack
			icon = 'Mestres.dmi'
			icon_state = "nevoa6"
			npc = 1
			DblClick()
				set src in oview(3)
				switch(input("Olá! O que você deseja comprar?", "Vendedor",text) in list ("Pergaminho do Katon Housenka No Jutsu","Pergaminho do Doton Doryu Dango No Jutsu","Pergaminho do Suimen Hokou no gyou","Pergaminho do Kinibori","Pergaminho do Konoha Shuriken No Jutsu","Pergaminho do Suiton Suihui no Jutsu","Pergaminho do Kawara Shuriken no Jutsu","Nada"))
					if("Pergaminho do Katon Housenka No Jutsu")
						if(usr.dinheiro < 100)
							usr << "<b>Você precisa 100 de yens!"
						if(usr.dinheiro > 99)
							usr.dinheiro -= 100
							var/c = new/obj/itens/Pergaminho4
							usr.contents += c
							usr << "<b>Você comprou uma Pergaminho do Katon Housenka No Jutsu!"
					if("Pergaminho do Doton Doryu Dango No Jutsu")
						if(usr.dinheiro < 100)
							usr << "<b>Você precisa 100 de yens!"
						if(usr.dinheiro > 99)
							usr.dinheiro -=100
							var/c = new/obj/itens/Pergaminho5
							usr.contents += c
							usr << "<b>Você comprou uma Pergaminho do Doton Doryu Dango No Jutsu!"
					if("Pergaminho do Suimen Hokou no gyou")
						if(usr.dinheiro < 100)
							usr << "<b>Você precisa 100 de yens!"
						if(usr.dinheiro > 99)
							usr.dinheiro -= 100
							var/c = new/obj/itens/Pergaminho6
							usr.contents += c
							usr << "<b>Você comprou uma Pergaminho do Suimen No Jutsu!"
					if("Pergaminho do Suiton Suihui no Jutsu")
						if(usr.dinheiro < 100)
							usr << "<b>Você precisa 100 de yens!"
						if(usr.dinheiro > 99)
							usr.dinheiro -= 100
							var/c = new/obj/itens/PergaminhoSuitonSuihui
							usr.contents += c
							usr << "<b>Você comprou uma Pergaminho do Suiton Suihui No Jutsu!"
					if("Pergaminho do Kawara Shuriken no Jutsu")
						if(usr.dinheiro < 150)
							usr << "<b>Você precisa 100 de yens!"
						if(usr.dinheiro > 149)
							usr.dinheiro -= 150
							var/c = new/obj/itens/PergaminhoKawaraShuriken
							usr.contents += c
							usr << "<b>Você comprou uma Pergaminho do Kawara Shuriken No Jutsu!"
					if("Kinibori")
						if(usr.dinheiro < 100)
							usr << "<b>Você precisa 100 de yens!"
						if(usr.dinheiro > 99)
							usr.dinheiro -= 100
							var/c = new/obj/itens/Pergaminho7
							usr.contents += c
							usr << "<b>Você comprou uma Pergaminho do Kinibori!"
					if("Pergaminho do Konoha Shuriken No Jutsu")
						if(usr.dinheiro < 100)
							usr << "<b>Você precisa 100 de yens!"
						if(usr.dinheiro > 99)
							usr.dinheiro -= 100
							var/c = new/obj/itens/Pergaminho9
							usr.contents += c
							usr << "<b>Você comprou uma Pergaminho do Konoha Shuriken No Jutsu!"
					if("Pergaminho do Fire Dragon No Jutsu")
						if(usr.dinheiro < 100)
							usr << "<b>Você precisa 100 de yens!"
						if(usr.dinheiro > 99)
							usr.dinheiro -= 100
							var/c = new/obj/itens/PergaminhoFireDragon
							usr.contents += c
							usr << "<b>Você comprou um Pergaminho do Fire Dragon No Jutsu!"
					if("Pergaminho do Kori Shinchuu no Jutsu")
						if(usr.dinheiro < 300)
							usr << "<b>Você precisa 300 de yens!"
						if(usr.dinheiro > 299)
							usr.dinheiro -= 300
							var/c = new/obj/itens/PergaminhoGen1
							usr.contents += c
							usr << "<b>Você comprou um Pergaminho do Kori Shinchuu no Jutsu!"
					if("Pergaminho do Nehan Shouja no Jutsu")
						if(usr.dinheiro < 400)
							usr << "<b>Você precisa 400 de yens!"
						if(usr.dinheiro > 399)
							usr.dinheiro -= 400
							var/c = new/obj/itens/PergaminhoGen2
							usr.contents += c
							usr << "<b>Você comprou um Pergaminho do Nehan Shouja no Jutsu!"
					if("Pergaminho do Kasumi Juuha no Jutsu")
						if(usr.dinheiro < 500)
							usr << "<b>Você precisa 500 de yens!"
						if(usr.dinheiro > 499)
							usr.dinheiro -= 500
							var/c = new/obj/itens/PergaminhoGen3
							usr.contents += c
							usr << "<b>Você comprou um Pergaminho do Kasumi Juuha no Jutsu!"

mob/GenninNPC
	Jounnin
		name = "Jounnin"
		icon = 'Mestres.dmi'
		icon_state = "nevoa1"
		DblClick()
			set src in oview(2)
			if(usr.ninja == "Gennin")
				usr << "Você ja é gennin!"
				return
			usr.Nota = 0
			var/clones = input(usr, "Quantos clones você quer fazer?", "Exame Gennin", "") as num
			if(clones > 3)
				usr.fazendogennin = 0
				return
			if(((clones / 2)) < ((ControlePontos + InteligenciaPontos + FolegoPontos) / 100))
				usr.Nota = 0
				usr.Nota += clones
				var/list/menux = new()
				for(var/mob/T in view(10))
					menux += T
				menux -= usr
				menux += "Nada"
				var/mob/M = input("Henge No Jutsu", "Exame Gennin") in menux
				if(M == "Nada")
					return
				view(10) << "[usr.name] falou:<font color=red><b>Henge No Jutsu!"
				if(((usr.ControlePontos + usr.InteligenciaPontos + usr.FolegoPontos)) < 100)
					usr.Nota -= 1
					usr.ControleExp += usr.xp * 10
					usr.ChakraExp += usr.xp * 5
					usr.InteligenciaExp += usr.xp * 10
					usr.LevelUp()
					usr.iconx = usr.icon
					usr.icon_state = "selo"
					usr.overlays += /obj/selos/concentrando
					sleep(3)
					usr.overlays -= /obj/selos/concentrando
					usr.overlays += /obj/fumaca/fumaca
					spawn(5)
					usr.overlays -= /obj/fumaca/fumaca
					usr.icon_state = ""
					sleep(10)
					usr.icon = icon
					usr.overlays = overlays
					sleep(30)
					usr.overlays = ""
					usr.over()
					for(var/obj/itens/T in usr.contents)
						if(T.vestida == 1)
							usr.overlays += T.icon
					usr.icon = usr.iconx
		/*var/savefile/xrandom = rand(1,2)
		if(xrandom == 1)
			return
		if(xrandom == 2)
			usr.oversold = ""
			usr.oversold += M.overlays
			usr.overlays = ""
			usr.overlays = M.overlays
			usr.henge = 1
			usr.icon = M.icon
			usr.fazendo2 = 0
			spawn(200)
				usr.overlays = usr.oversold
				usr.icon = usr.iconx
				usr.henge = 0
				usr.fazendo2 = 0*/
				else
					usr.Nota += 2
					usr.iconx = usr.icon
					usr.overlays += /obj/fumaca/fumaca
					sleep(5)
					usr.overlays -= /obj/fumaca/fumaca
					usr.oversold = usr.overlays
					usr.overlays = M.overlays
					usr.iconx = usr.icon
					usr.henge = 1
					usr.icon = M.icon
					usr.fazendo2 = 0
					sleep(50)
					usr.overlays = ""
					usr.over()
					for(var/obj/itens/T in usr.contents)
						if(T.vestida == 1)
							usr.overlays += T.icon
					usr.icon = usr.iconx
				sleep(30)
				if(((usr.ControlePontos + usr.InteligenciaPontos + usr.FolegoPontos)) < 150)
					usr.overlays += /obj/fumaca/fumaca
					sleep(5)
					usr.overlays -= /obj/fumaca/fumaca
					view(10) << "[usr.name] falou:<font color=red><b>Kawamiri No Jutsu!"
					usr.Nota -= 1
				else
					usr.Nota += 3
					usr.ControleExp += usr.xp * 20
					usr.ChakraExp += usr.xp * 10
					usr.InteligenciaExp += usr.xp * 5
					usr.LevelUp()
					view(10) << "[usr.name] falou:<font color=red><b>Kawamiri No Jutsu!"
					var/mob/t = new/mob/kawamiri/madeira(locate(usr.x,usr.y,usr.z))
					t.dono = usr.name
					t.name = usr.name
					t.icon = usr.icon
					t.overlays = usr.overlays
					var/ticon = usr.icon
					usr.overlays -= usr.overlays
					usr.icon = 'xmale.dmi'
					usr.icon_state = ""
					usr.invisibility = 1
					usr.Move(locate(usr.x+1,usr.y,usr.z))
					spawn(50)
						usr.invisibility = 0
						t.icon = 'kawarimi.dmi'
						t.overlays = ""
						sleep(5)
						t.overlays += /obj/fumaca/fumaca
						sleep(5)
						t.overlays -= /obj/fumaca/fumaca
						usr.kawamiri = 0
						del(t)
						usr.fazendo3 = 0
						usr.icon_state = ""
						usr.icon = ticon
						for(var/obj/itens/T in usr.contents)
							if(T.vestida == 1)
								usr.overlays += T.icon
				if(usr.Nota > 6.9)
					var/h = new/obj/itens/Bandana
					usr.contents += h
					world << "[usr.name] passou no exame gennin com nota [usr.Nota]!"
					usr.ninja = "Gennin"
					usr.fazendogennin = 0
			else
				usr.ControleExp += usr.xp * 20
				usr.ChakraExp += usr.xp * 5
				usr.InteligenciaExp += usr.xp * 10
				usr.LevelUp()
				view(10) << "[usr.name] falou:<font color=red><b>Bushin No Jutsu!"
				usr.icon_state = "selo"
				usr.overlays += /obj/selos/concentrando
				sleep(3)
				usr.overlays -= /obj/selos/concentrando
				usr.overlays += /obj/selos/rato
				sleep(3)
				usr.overlays -= /obj/selos/rato
				usr.overlays += /obj/selos/tigre
				sleep(3)
				usr.overlays -= /obj/selos/tigre
				usr.overlays += /obj/selos/cachorro
				sleep(3)
				usr.overlays -= /obj/selos/cachorro
				usr.overlays += /obj/selos/boi
				sleep(3)
				usr.overlays -= /obj/selos/boi
				usr.overlays += /obj/selos/tigre
				sleep(3)
				usr.overlays -= /obj/selos/tigre
				var/b = 0
				loop
				if(b == clones)
					goto loop2
				var/mob/c = new/mob/personagens/clone(locate(usr.x,usr.y,usr.z))
				c.icon = usr.icon
				c.overlays = usr.overlays
				c.name = usr.name
				b += 1
				goto loop
				loop2
				usr.Nota += clones
				var/list/menux = new()
				for(var/mob/T in view(10))
					menux += T
				menux -= usr
				menux += "Nada"
				var/mob/M = input("Henge No Jutsu", "Exame Gennin") in menux
				if(M == "Nada")
					return
				view(10) << "[usr.name] falou:<font color=red><b>Henge No Jutsu!"
				if(((usr.ControlePontos + usr.InteligenciaPontos + usr.FolegoPontos)) < 100)
					usr.Nota -= 1
					usr.ControleExp += usr.xp * 10
					usr.ChakraExp += usr.xp * 5
					usr.InteligenciaExp += usr.xp * 10
					usr.LevelUp()
					usr.iconx = usr.icon
					usr.icon_state = "selo"
					usr.overlays += /obj/selos/concentrando
					sleep(3)
					usr.overlays -= /obj/selos/concentrando
					usr.overlays += /obj/fumaca/fumaca
					spawn(5)
					usr.overlays -= /obj/fumaca/fumaca
					usr.icon_state = ""
					sleep(10)
					usr.icon = icon
					usr.overlays = overlays
					sleep(30)
					usr.overlays = ""
					usr.over()
					for(var/obj/itens/T in usr.contents)
						if(T.vestida == 1)
							usr.overlays += T.icon
					usr.icon = usr.iconx
		/*var/savefile/xrandom = rand(1,2)
		if(xrandom == 1)
			return
		if(xrandom == 2)
			usr.oversold = ""
			usr.oversold += M.overlays
			usr.overlays = ""
			usr.overlays = M.overlays
			usr.henge = 1
			usr.icon = M.icon
			usr.fazendo2 = 0
			spawn(200)
				usr.overlays = usr.oversold
				usr.icon = usr.iconx
				usr.henge = 0
				usr.fazendo2 = 0*/
				else
					usr.Nota += 2
					usr.iconx = usr.icon
					usr.overlays += /obj/fumaca/fumaca
					sleep(5)
					usr.overlays -= /obj/fumaca/fumaca
					usr.oversold = usr.overlays
					usr.overlays = M.overlays
					usr.iconx = usr.icon
					usr.henge = 1
					usr.icon = M.icon
					usr.fazendo2 = 0
					sleep(50)
					usr.overlays = ""
					usr.over()
					for(var/obj/itens/T in usr.contents)
						if(T.vestida == 1)
							usr.overlays += T.icon
					usr.icon = usr.iconx
				sleep(30)
				if(((usr.ControlePontos + usr.InteligenciaPontos + usr.FolegoPontos)) < 150)
					usr.overlays += /obj/fumaca/fumaca
					sleep(5)
					usr.overlays -= /obj/fumaca/fumaca
					view(10) << "[usr.name] falou:<font color=red><b>Kawamiri No Jutsu!"
					usr.Nota -= 1
				else
					usr.Nota += 3
					usr.ControleExp += usr.xp * 20
					usr.ChakraExp += usr.xp * 10
					usr.InteligenciaExp += usr.xp * 5
					usr.LevelUp()
					view(10) << "[usr.name] falou:<font color=red><b>Kawamiri No Jutsu!"
					var/mob/t = new/mob/kawamiri/madeira(locate(usr.x,usr.y,usr.z))
					t.dono = usr.name
					t.name = usr.name
					t.icon = usr.icon
					t.overlays = usr.overlays
					var/ticon = usr.icon
					usr.overlays -= usr.overlays
					usr.icon = 'xmale.dmi'
					usr.icon_state = ""
					usr.invisibility = 1
					usr.Move(locate(usr.x+1,usr.y,usr.z))
					spawn(50)
						usr.invisibility = 0
						t.icon = 'kawarimi.dmi'
						t.overlays = ""
						sleep(5)
						t.overlays += /obj/fumaca/fumaca
						sleep(5)
						t.overlays -= /obj/fumaca/fumaca
						usr.kawamiri = 0
						del(t)
						usr.fazendo3 = 0
						usr.icon_state = ""
						usr.icon = ticon
						for(var/obj/itens/T in usr.contents)
							if(T.vestida == 1)
								usr.overlays += T.icon
				if(usr.Nota < 6.9)
					world << "[usr.name] não passou no exame gennin. Sua nota foi: [usr.Nota]!"
					usr.fazendogennin = 0
				if(usr.Nota > 6.9)
					var/h = new/obj/itens/Bandana
					usr.contents += h
					world << "[usr.name] passou no exame gennin com nota [usr.Nota]!"
					usr.fazendogennin = 0
					usr.ninja = "Gennin"
				usr.icon_state = ""
				usr.overlays = ""
				usr.over()
				for(var/obj/itens/T in usr.contents)
					if(T.vestida == 1)
						usr.overlays += T.icon
				usr.icon = usr.iconx




turf/nevoa
	cachoeira
		icon = 'arvorenevoa.dmi'
		icon_state = "34"
		density = 0
		layer = MOB_LAYER + 1000

obj/dragaoagua2
	c1
		icon = 'dragao.dmi'
		icon_state = "c1"
		density = 1
		dir = 4
		layer = MOB_LAYER + 100
	c2
		icon = 'dragao.dmi'
		icon_state = "c2"
		density = 1
		dir = 4
		layer = MOB_LAYER + 100
	c3
		icon = 'dragao.dmi'
		icon_state = "c3"
		density = 1
		dir = 4
		layer = MOB_LAYER + 100
	c4
		icon = 'dragao.dmi'
		icon_state = "c4"
		density = 1
		dir = 4
		layer = MOB_LAYER + 100
	b1
		icon = 'dragao.dmi'
		icon_state = "b1"
		density = 1
		dir = 4
		layer = MOB_LAYER + 100
	b2
		icon = 'dragao.dmi'
		icon_state = "b2"
		density = 1
		dir = 4
		layer = MOB_LAYER + 100
	b3
		icon = 'dragao.dmi'
		icon_state = "b3"
		density = 1
		dir = 4
		layer = MOB_LAYER + 100
	b4
		icon = 'dragao.dmi'
		icon_state = "b4"
		density = 1
		dir = 4
		layer = MOB_LAYER + 100
	a1
		icon = 'dragao.dmi'
		icon_state = "a1"
		density = 1
		dir = 4
		layer = MOB_LAYER + 100
	a2
		icon = 'dragao.dmi'
		icon_state = "a2"
		density = 1
		dir = 4
		layer = MOB_LAYER + 100
	a3
		icon = 'dragao.dmi'
		icon_state = "a3"
		density = 1
		dir = 4
		layer = MOB_LAYER + 100
	a4
		icon = 'dragao.dmi'
		icon_state = "a4"
		density = 1
		dir = 4
		layer = MOB_LAYER + 100
	c1x
		icon = 'dragao.dmi'
		icon_state = "c1"
		density = 1
		dir = 8
		layer = MOB_LAYER + 100
	c2x
		icon = 'dragao.dmi'
		icon_state = "c2"
		density = 1
		dir = 8
		layer = MOB_LAYER + 100
	c3x
		icon = 'dragao.dmi'
		icon_state = "c3"
		density = 1
		dir = 8
		layer = MOB_LAYER + 100
	c4x
		icon = 'dragao.dmi'
		icon_state = "c4"
		density = 1
		dir = 8
		layer = MOB_LAYER + 100
	b1x
		icon = 'dragao.dmi'
		icon_state = "b1"
		density = 1
		dir = 8
		layer = MOB_LAYER + 100
	b2x
		icon = 'dragao.dmi'
		icon_state = "b2"
		density = 1
		dir = 8
		layer = MOB_LAYER + 100
	b3x
		icon = 'dragao.dmi'
		icon_state = "b3"
		density = 1
		dir = 8
		layer = MOB_LAYER + 100
	b4x
		icon = 'dragao.dmi'
		icon_state = "b4"
		density = 1
		dir = 8
		layer = MOB_LAYER + 100
	a1x
		icon = 'dragao.dmi'
		icon_state = "a1"
		density = 1
		dir = 8
		layer = MOB_LAYER + 100
	a2x
		icon = 'dragao.dmi'
		icon_state = "a2"
		density = 1
		dir = 8
		layer = MOB_LAYER + 100
	a3x
		icon = 'dragao.dmi'
		icon_state = "a3"
		density = 1
		dir = 8
		layer = MOB_LAYER + 100
	a4x
		icon = 'dragao.dmi'
		icon_state = "a4"
		density = 1
		dir = 8
		layer = MOB_LAYER + 100
mob/nevoa/verb/SuitonSuiryuudanNoJutsu()
	set category = "Jutsus"
	set name="Suiton Suiryuudan No Jutsu"
	if(usr.stamina <= 30)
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
	usr.icon_state = "selo"
	usr.overlays += /obj/selos/concentrando
	sleep(10)
	usr.overlays -= /obj/selos/concentrando
	usr.overlays += /obj/selos/rato
	sleep(2)
	usr.overlays -= /obj/selos/rato
	usr.overlays += /obj/selos/bode
	sleep(2)
	usr.overlays -= /obj/selos/bode
	usr.overlays += /obj/selos/cachorro
	sleep(2)
	usr.overlays -= /obj/selos/cachorro
	usr.overlays += /obj/selos/tigre
	sleep(2)
	usr.overlays -= /obj/selos/tigre
	usr.icon_state = ""
	if(usr.dir == 4)
		usr.antiflood = 1
		usr.stamina -= 30

		usr.chakra -= 100

		view(10) << "[usr.name] falou:<font color=blue><b>Suiton Suiryuudan No Jutsu!"
		for(var/mob/personagens/S in oview(9))
			if(S.usandoSharingan3 == 1)
				S.verbs += /mob/nevoa/verb/SuitonSuiryuudanNoJutsu
		var/a1 = new/obj/dragaoagua2/a1(locate(usr.x+1,usr.y-1,usr.z))
		var/a2 = new/obj/dragaoagua2/a2(locate(usr.x+2,usr.y-1,usr.z))
		var/a3 = new/obj/dragaoagua2/a3(locate(usr.x+3,usr.y-1,usr.z))
		var/a4 = new/obj/dragaoagua2/a4(locate(usr.x+4,usr.y-1,usr.z))
		var/b1 = new/obj/dragaoagua2/b1(locate(usr.x+1,usr.y,usr.z))
		var/b2 = new/obj/dragaoagua2/b2(locate(usr.x+2,usr.y,usr.z))
		var/b3 = new/obj/dragaoagua2/b3(locate(usr.x+3,usr.y,usr.z))
		var/b4 = new/obj/dragaoagua2/b4(locate(usr.x+4,usr.y,usr.z))
		var/c1 = new/obj/dragaoagua2/c1(locate(usr.x+1,usr.y+1,usr.z))
		var/c2 = new/obj/dragaoagua2/c2(locate(usr.x+2,usr.y+1,usr.z))
		var/c3 = new/obj/dragaoagua2/c3(locate(usr.x+3,usr.y+1,usr.z))
		var/c4 = new/obj/dragaoagua2/c4(locate(usr.x+4,usr.y+1,usr.z))
		sleep(26)
		del(a1)
		del(a2)
		del(a3)
		del(a4)
		del(c1)
		del(c2)
		del(c3)
		del(c4)
		del(b1)
		del(b2)
		del(b3)
		del(b4)
		usr.antiflood = 0
		for(var/mob/personagens/M in oview(5))
			if(M.x > usr.x)
				var/ataquex = round((usr.VelocidadePontos + usr.ForcaPontos + usr.FolegoPontos)/10)
				var/dano1 = (ataquex * 2)
				var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/10)
				var/dano2 = (defesa)
				var/dano3 = (dano1 - dano2)
				if(dano3 > 1500)
					M.hp -= 1500

					s_damage(M,1500,"black")
					M.KO()
					return
				var/danoso = (dano1 * 1)
				M.hp -= danoso

				s_damage(M,danoso,"black")
				M.KO()
	if(usr.dir == 8)
		usr.antiflood = 1
		usr.stamina -= 30

		usr.chakra -= 100

		view(10) << "[usr.name] falou:<font color=blue><b>Suiton Suiryuudan No Jutsu!"
		for(var/mob/personagens/S in oview(9))
			if(S.usandoSharingan3 == 1)
				S.verbs += /mob/nevoa/verb/SuitonSuiryuudanNoJutsu
		var/a1 = new/obj/dragaoagua2/a1x(locate(usr.x-1,usr.y-1,usr.z))
		var/a2 = new/obj/dragaoagua2/a2x(locate(usr.x-2,usr.y-1,usr.z))
		var/a3 = new/obj/dragaoagua2/a3x(locate(usr.x-3,usr.y-1,usr.z))
		var/a4 = new/obj/dragaoagua2/a4x(locate(usr.x-4,usr.y-1,usr.z))
		var/b1 = new/obj/dragaoagua2/b1x(locate(usr.x-1,usr.y,usr.z))
		var/b2 = new/obj/dragaoagua2/b2x(locate(usr.x-2,usr.y,usr.z))
		var/b3 = new/obj/dragaoagua2/b3x(locate(usr.x-3,usr.y,usr.z))
		var/b4 = new/obj/dragaoagua2/b4x(locate(usr.x-4,usr.y,usr.z))
		var/c1 = new/obj/dragaoagua2/c1x(locate(usr.x-1,usr.y+1,usr.z))
		var/c2 = new/obj/dragaoagua2/c2x(locate(usr.x-2,usr.y+1,usr.z))
		var/c3 = new/obj/dragaoagua2/c3x(locate(usr.x-3,usr.y+1,usr.z))
		var/c4 = new/obj/dragaoagua2/c4x(locate(usr.x-4,usr.y+1,usr.z))
		sleep(26)
		del(a1)
		del(a2)
		del(a3)
		del(a4)
		del(c1)
		del(c2)
		del(c3)
		del(c4)
		del(b1)
		del(b2)
		del(b3)
		del(b4)
		usr.antiflood = 0
		for(var/mob/personagens/M in oview(5))
			if(M.x < usr.x)
				var/ataquex = round((usr.VelocidadePontos + usr.ForcaPontos + usr.FolegoPontos)/10)
				var/dano1 = (ataquex * 2)
				var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/10)
				var/dano2 = (defesa)
				var/dano3 = (dano1 - dano2)
				if(dano3 > 1500)
					M.hp -= 1500

					s_damage(M,1500,"black")
					M.KO()
					return
				var/danoso = (dano1 * 1)
				M.hp -= danoso

				s_damage(M,danoso,"black")
				M.KO()

obj/vilas
	nevoa
		icon = 'Vilas.dmi'
		icon_state = "nevoa"
		density = 1
		Click()
			if(usr.vila != null)
				return
			usr.vila = "Nevoa"
			usr.icon = 'malenevoa.dmi'
			switch(input("Qual Clan Voce Deseja?", "Criação de Personagem", text) in list ("Koori", "Momochi"))
				if("Koori")
					usr.loc = locate(50,10,2)
					usr.Move(locate(usr.x,usr.y,usr.z))
					usr.client.eye = locate(usr.x,usr.y,usr.z)
					usr.clan = "Koori"
					world << "<font color=blue>Saudações para <font color=red>[usr.client]<font color=blue> que criou o char <font color=red>[usr.name]<font color=blue> e escolheu o clan <font color=red> [usr.clan]!!</font>"
					var/mob/itenr = new/obj/itens/nevoa(locate(0,0,0))
					itenr.Move(usr)
					usr.ControlePontos = rand(30,50)
					usr.ForcaPontos = rand(30,40)
					usr.VelocidadePontos = rand(15,20)
					usr.InteligenciaPontos = rand(30,40)
					usr.ChakraPontos = rand(20,50)
					usr.FolegoPontos = rand(20,50)
					usr.move = 1
					usr.invisibility = 0
					usr.sclan = 2
				if("Momochi")
					usr.loc = locate(50,10,2)
					usr.Move(locate(usr.x,usr.y,usr.z))
					usr.client.eye = locate(usr.x,usr.y,usr.z)
					usr.clan = "Momochi"
					world << "<font color=blue>Saudações para <font color=red>[usr.client]<font color=blue> que criou o char <font color=red>[usr.name]<font color=blue> e escolheu o clan <font color=red> [usr.clan]!!</font>"
					var/mob/itenr = new/obj/itens/nevoa(locate(0,0,0))
					itenr.Move(usr)
					usr.ControlePontos = rand(20,40)
					usr.ForcaPontos = rand(20,40)
					usr.VelocidadePontos = rand(10,25)
					usr.InteligenciaPontos = rand(20,40)
					usr.ChakraPontos = rand(20,60)
					usr.FolegoPontos = rand(30,60)
					usr.move = 1
					usr.invisibility = 0
					usr.sclan = 2
					return

obj/itens
	nevoa
		name = "Casaco Nevoa"
		icon = 'casaconevoa.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()
				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= icon
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += icon
					usr << "Você vestiu o [src.name]."
		Click()
			set src in oview(1)
			Move(usr)
mob/nevoa/verb/Suirou()
	set category = "Jutsus"
	set name="Suiton Suirou no Jutsu"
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
	if(usr.antiflood == 1)
		spawn(20)
			usr.antiflood = 0
		return
	usr.icon_state = "selo"
	usr.overlays += /obj/selos/concentrando
	sleep(3)
	usr.overlays -= /obj/selos/concentrando
	usr.overlays += /obj/fumaca/fumaca
	spawn(5)
	usr.overlays -= /obj/fumaca/fumaca
	usr.icon_state = ""
	view(10) << "[usr.name] falou:<font color=blue><b>Suiton Suirou no Justu!"
	for(var/mob/personagens/S in oview(9))
		if(S.usandoSharingan3 == 1)
			S.verbs += /mob/nevoa/verb/Suirou
	if(((VelocidadePontos + ControlePontos + InteligenciaPontos)) < 100)
		return
	if(usr.dir == 1)
		for(var/mob/personagens/M in oview(1))
			if(M.y == usr.y+1)
				if(M.x != usr.x)
					return
				usr.antiflood = 1
				M.antiflood = 1
				usr.socar_delay = 1
				M.socar_delay = 1
				usr.move = 0
				M.move = 0
				usr.icon_state = "sparpunch"
				M.overlays += /obj/nevoa/suirou
				spawn(100)
					M.overlays -= /obj/nevoa/suirou
					usr.move = 1
					M.move = 1
					usr.icon_state = ""
					usr.stamina -= 10

					usr.chakra -= 60

					usr.antiflood = 0
					M.antiflood = 0
					usr.socar_delay = 0
					M.socar_delay = 0

	if(usr.dir == 2)
		for(var/mob/personagens/M in oview(1))
			if(M.y == usr.y-1)
				if(M.x != usr.x)
					return
				usr.antiflood = 1
				M.antiflood = 1
				usr.socar_delay = 1
				M.socar_delay = 1
				usr.move = 0
				M.move = 0
				usr.icon_state = "sparpunch"
				M.overlays += /obj/nevoa/suirou
				spawn(100)
					M.overlays -= /obj/nevoa/suirou
					usr.move = 1
					M.move = 1
					usr.icon_state = ""
					usr.stamina -= 10

					usr.chakra -= 60

					usr.antiflood = 0
					M.antiflood = 0
					usr.socar_delay = 0
					M.socar_delay = 0

	if(usr.dir == 4)
		for(var/mob/personagens/M in oview(1))
			if(M.x == usr.x+1)
				if(M.y != usr.y)
					return
				usr.antiflood = 1
				M.antiflood = 1
				usr.socar_delay = 1
				M.socar_delay = 1
				usr.move = 0
				M.move = 0
				usr.icon_state = "sparpunch"
				M.overlays += /obj/nevoa/suirou
				spawn(100)
					M.overlays -= /obj/nevoa/suirou
					usr.move = 1
					M.move = 1
					usr.icon_state = ""
					usr.stamina -= 10

					usr.chakra -= 60

					usr.antiflood = 0
					M.antiflood = 0
					usr.socar_delay = 0
					M.socar_delay = 0

	if(usr.dir == 8)
		for(var/mob/personagens/M in oview(1))
			if(M.x == usr.x-1)
				if(M.y != usr.y)
					return
				usr.antiflood = 1
				M.antiflood = 1
				usr.socar_delay = 1
				M.socar_delay = 1
				usr.move = 0
				M.move = 0
				usr.icon_state = "sparpunch"
				M.overlays += /obj/nevoa/suirou
				spawn(100)
					M.overlays -= /obj/nevoa/suirou
					usr.move = 1
					M.move = 1
					usr.icon_state = ""
					usr.stamina -= 10

					usr.chakra -= 60

					usr.antiflood = 0
					M.antiflood = 0
					usr.socar_delay = 0
					M.socar_delay = 0
obj/nevoa
	suirou
		icon = 'suirou.dmi'
		icon_state = ""
		density = 0
		layer = MOB_LAYER + 1000

mob/Nevoa
	Suiton1
		icon = 'aguajutsu.dmi'
		icon_state = ""
		density = 1
		dir = 1
		Bump(atom/movable/O)
			if(istype(O, /mob/treinamento/train2))
				usr.ForcaExp += usr.xp * rand(1,5)
				usr.FolegoExp += usr.xp * rand(1,8)
				usr.ChakraExp += usr.xp * rand(1,3)
				usr.VelocidadeExp += usr.xp * rand(1,6)
				usr.LevelUp()
				return
			if(istype(O, /mob/Kaiten))
				if(usr.y > O.y || usr.dir == 2)
					usr.Move(locate(usr.x-1,usr.y,usr.z))
				if(usr.y < O.y || usr.dir == 1)
					usr.Move(locate(usr.x+1,usr.y,usr.z))
				if(usr.x > O.x || usr.dir == 8)
					usr.Move(locate(usr.x,usr.y+1,usr.z))
				if(usr.x < O.x || usr.dir == 4)
					usr.Move(locate(usr.x,usr.y-1,usr.z))
				return
			if(istype(O, /turf))
				del(usr)
				return
			if(O.golpeado == 1)
				if(O == dono)
					return
				else
					if(O.HakkeshouKaiten == 1)
						if(usr.y > O.y || usr.dir == 2)
							usr.Move(locate(usr.x-1,usr.y,usr.z))
						if(usr.y < O.y || usr.dir == 1)
							usr.Move(locate(usr.x+1,usr.y,usr.z))
						if(usr.x > O.x || usr.dir == 8)
							usr.Move(locate(usr.x,usr.y+1,usr.z))
						if(usr.x < O.x || usr.dir == 4)
							usr.Move(locate(usr.x,usr.y-1,usr.z))
						return
					if(O.usandoSharingan1 == 1 || O.usandoSharingan2 == 1 || O.usandoSharingan3 == 1)
						if(O.VelocidadePontos > usr.dono.VelocidadePontos)
							if(O.usandoSharingan1 == 1)
								var/randoms = rand(1,2)
								if(randoms == 1)
									if(usr.y > O.y || usr.dir == 2)
										O.Move(locate(O.x-1,O.y,O.z))
										sleep(20)
										del(usr)
									if(usr.y < O.y || usr.dir == 1)
										O.Move(locate(O.x+1,O.y,O.z))
										sleep(20)
										del(usr)
									if(usr.x > O.x || usr.dir == 8)
										O.Move(locate(O.x,O.y+1,O.z))
										sleep(10)
										del(usr)
									if(usr.x < O.x || usr.dir == 4)
										O.Move(locate(O.x,O.y-1,O.z))
										sleep(20)
										del(usr)
								else
							if(O.usandoSharingan2 == 1)
								if(usr.y > O.y || usr.dir == 2)
									O.Move(locate(O.x-1,O.y,O.z))
									sleep(20)
									del(usr)
								if(usr.y < O.y || usr.dir == 1)
									O.Move(locate(O.x+1,O.y,O.z))
									sleep(20)
									del(usr)
								if(usr.x > O.x || usr.dir == 8)
									O.Move(locate(O.x,O.y+1,O.z))
									sleep(10)
									del(usr)
								if(usr.x < O.x || usr.dir == 4)
									O.Move(locate(O.x,O.y-1,O.z))
									sleep(20)
									del(usr)
								return
						else
							var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ControlePontos + usr.dono.InteligenciaPontos)/100)
							var/dano2 = round((usr.dono.VelocidadePontos / 10))
							var/dano = (dano1 * dano2)
							if(dano > 600)
								O.hp -= 600


								s_damage(O,600,"black")
								del(usr)
								KO(O)
								return
							O.hp -= dano


							s_damage(O,dano,"black")
							del(usr)
							KO(O)
					else
						var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ControlePontos + usr.dono.InteligenciaPontos)/100)
						var/dano2 = round((usr.dono.VelocidadePontos / 10))
						var/dano = (dano1 * dano2)
						if(dano > 600)
							O.hp -= 600


							s_damage(O,600,"black")
							del(usr)
							KO(O)
							return
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/Nevoa
	Suiton2
		icon = 'aguajutsu.dmi'
		icon_state = ""
		density = 1
		dir = 2
		Bump(atom/movable/O)
			if(istype(O, /mob/treinamento/train2))
				usr.ForcaExp += usr.xp * rand(1,5)
				usr.FolegoExp += usr.xp * rand(1,8)
				usr.ChakraExp += usr.xp * rand(1,3)
				usr.VelocidadeExp += usr.xp * rand(1,6)
				usr.LevelUp()
				return
			if(istype(O, /mob/Kaiten))
				if(usr.y > O.y || usr.dir == 2)
					usr.Move(locate(usr.x-1,usr.y,usr.z))
				if(usr.y < O.y || usr.dir == 1)
					usr.Move(locate(usr.x+1,usr.y,usr.z))
				if(usr.x > O.x || usr.dir == 8)
					usr.Move(locate(usr.x,usr.y+1,usr.z))
				if(usr.x < O.x || usr.dir == 4)
					usr.Move(locate(usr.x,usr.y-1,usr.z))
				return
			if(istype(O, /turf))
				del(usr)
				return
			if(O.golpeado == 1)
				if(O == dono)
					return
				else
					if(O.HakkeshouKaiten == 1)
						if(usr.y > O.y || usr.dir == 2)
							usr.Move(locate(usr.x-1,usr.y,usr.z))
						if(usr.y < O.y || usr.dir == 1)
							usr.Move(locate(usr.x+1,usr.y,usr.z))
						if(usr.x > O.x || usr.dir == 8)
							usr.Move(locate(usr.x,usr.y+1,usr.z))
						if(usr.x < O.x || usr.dir == 4)
							usr.Move(locate(usr.x,usr.y-1,usr.z))
						return
					if(O.usandoSharingan1 == 1 || O.usandoSharingan2 == 1 || O.usandoSharingan3 == 1)
						if(O.VelocidadePontos > usr.dono.VelocidadePontos)
							if(O.usandoSharingan1 == 1)
								var/randoms = rand(1,2)
								if(randoms == 1)
									if(usr.y > O.y || usr.dir == 2)
										O.Move(locate(O.x-1,O.y,O.z))
										sleep(20)
										del(usr)
									if(usr.y < O.y || usr.dir == 1)
										O.Move(locate(O.x+1,O.y,O.z))
										sleep(20)
										del(usr)
									if(usr.x > O.x || usr.dir == 8)
										O.Move(locate(O.x,O.y+1,O.z))
										sleep(10)
										del(usr)
									if(usr.x < O.x || usr.dir == 4)
										O.Move(locate(O.x,O.y-1,O.z))
										sleep(20)
										del(usr)
								else
							if(O.usandoSharingan2 == 1)
								if(usr.y > O.y || usr.dir == 2)
									O.Move(locate(O.x-1,O.y,O.z))
									sleep(20)
									del(usr)
								if(usr.y < O.y || usr.dir == 1)
									O.Move(locate(O.x+1,O.y,O.z))
									sleep(20)
									del(usr)
								if(usr.x > O.x || usr.dir == 8)
									O.Move(locate(O.x,O.y+1,O.z))
									sleep(10)
									del(usr)
								if(usr.x < O.x || usr.dir == 4)
									O.Move(locate(O.x,O.y-1,O.z))
									sleep(20)
									del(usr)
								return
						else
							var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ControlePontos + usr.dono.InteligenciaPontos)/100)
							var/dano2 = round((usr.dono.VelocidadePontos / 10))
							var/dano = (dano1 * dano2)
							if(dano > 600)
								O.hp -= 600


								s_damage(O,600,"black")
								del(usr)
								KO(O)
								return
							O.hp -= dano


							s_damage(O,dano,"black")
							del(usr)
							KO(O)
					else
						var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ControlePontos + usr.dono.InteligenciaPontos)/100)
						var/dano2 = round((usr.dono.VelocidadePontos / 10))
						var/dano = (dano1 * dano2)
						if(dano > 600)
							O.hp -= 600


							s_damage(O,600,"black")
							del(usr)
							KO(O)
							return
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/Nevoa
	Suiton3
		icon = 'aguajutsu.dmi'
		icon_state = ""
		density = 1
		dir = 4
		Bump(atom/movable/O)
			if(istype(O, /mob/treinamento/train2))
				usr.ForcaExp += usr.xp * rand(1,5)
				usr.FolegoExp += usr.xp * rand(1,8)
				usr.ChakraExp += usr.xp * rand(1,3)
				usr.VelocidadeExp += usr.xp * rand(1,6)
				usr.LevelUp()
				return
			if(istype(O, /mob/Kaiten))
				if(usr.y > O.y || usr.dir == 2)
					usr.Move(locate(usr.x-1,usr.y,usr.z))
				if(usr.y < O.y || usr.dir == 1)
					usr.Move(locate(usr.x+1,usr.y,usr.z))
				if(usr.x > O.x || usr.dir == 8)
					usr.Move(locate(usr.x,usr.y+1,usr.z))
				if(usr.x < O.x || usr.dir == 4)
					usr.Move(locate(usr.x,usr.y-1,usr.z))
				return
			if(istype(O, /turf))
				del(usr)
				return
			if(O.golpeado == 1)
				if(O == dono)
					return
				else
					if(O.HakkeshouKaiten == 1)
						if(usr.y > O.y || usr.dir == 2)
							usr.Move(locate(usr.x-1,usr.y,usr.z))
						if(usr.y < O.y || usr.dir == 1)
							usr.Move(locate(usr.x+1,usr.y,usr.z))
						if(usr.x > O.x || usr.dir == 8)
							usr.Move(locate(usr.x,usr.y+1,usr.z))
						if(usr.x < O.x || usr.dir == 4)
							usr.Move(locate(usr.x,usr.y-1,usr.z))
						return
					if(O.usandoSharingan1 == 1 || O.usandoSharingan2 == 1 || O.usandoSharingan3 == 1)
						if(O.VelocidadePontos > usr.dono.VelocidadePontos)
							if(O.usandoSharingan1 == 1)
								var/randoms = rand(1,2)
								if(randoms == 1)
									if(usr.y > O.y || usr.dir == 2)
										O.Move(locate(O.x-1,O.y,O.z))
										sleep(20)
										del(usr)
									if(usr.y < O.y || usr.dir == 1)
										O.Move(locate(O.x+1,O.y,O.z))
										sleep(20)
										del(usr)
									if(usr.x > O.x || usr.dir == 8)
										O.Move(locate(O.x,O.y+1,O.z))
										sleep(10)
										del(usr)
									if(usr.x < O.x || usr.dir == 4)
										O.Move(locate(O.x,O.y-1,O.z))
										sleep(20)
										del(usr)
								else
							if(O.usandoSharingan2 == 1)
								if(usr.y > O.y || usr.dir == 2)
									O.Move(locate(O.x-1,O.y,O.z))
									sleep(20)
									del(usr)
								if(usr.y < O.y || usr.dir == 1)
									O.Move(locate(O.x+1,O.y,O.z))
									sleep(20)
									del(usr)
								if(usr.x > O.x || usr.dir == 8)
									O.Move(locate(O.x,O.y+1,O.z))
									sleep(10)
									del(usr)
								if(usr.x < O.x || usr.dir == 4)
									O.Move(locate(O.x,O.y-1,O.z))
									sleep(20)
									del(usr)
								return
						else
							var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ControlePontos + usr.dono.InteligenciaPontos)/100)
							var/dano2 = round((usr.dono.VelocidadePontos / 10))
							var/dano = (dano1 * dano2)
							if(dano > 600)
								O.hp -= 600


								s_damage(O,600,"black")
								del(usr)
								KO(O)
								return
							O.hp -= dano


							s_damage(O,dano,"black")
							del(usr)
							KO(O)
					else
						var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ControlePontos + usr.dono.InteligenciaPontos)/100)
						var/dano2 = round((usr.dono.VelocidadePontos / 10))
						var/dano = (dano1 * dano2)
						if(dano > 600)
							O.hp -= 600


							s_damage(O,600,"black")
							del(usr)
							KO(O)
							return
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/Nevoa
	Suiton4
		icon = 'aguajutsu.dmi'
		icon_state = ""
		density = 1
		dir = 8
		Bump(atom/movable/O)
			if(istype(O, /mob/treinamento/train2))
				usr.ForcaExp += usr.xp * rand(1,5)
				usr.FolegoExp += usr.xp * rand(1,8)
				usr.ChakraExp += usr.xp * rand(1,3)
				usr.VelocidadeExp += usr.xp * rand(1,6)
				usr.LevelUp()
				return
			if(istype(O, /mob/Kaiten))
				if(usr.y > O.y || usr.dir == 2)
					usr.Move(locate(usr.x-1,usr.y,usr.z))
				if(usr.y < O.y || usr.dir == 1)
					usr.Move(locate(usr.x+1,usr.y,usr.z))
				if(usr.x > O.x || usr.dir == 8)
					usr.Move(locate(usr.x,usr.y+1,usr.z))
				if(usr.x < O.x || usr.dir == 4)
					usr.Move(locate(usr.x,usr.y-1,usr.z))
				return
			if(istype(O, /turf))
				del(usr)
				return
			if(O.golpeado == 1)
				if(O == dono)
					return
				else
					if(O.HakkeshouKaiten == 1)
						if(usr.y > O.y || usr.dir == 2)
							usr.Move(locate(usr.x-1,usr.y,usr.z))
						if(usr.y < O.y || usr.dir == 1)
							usr.Move(locate(usr.x+1,usr.y,usr.z))
						if(usr.x > O.x || usr.dir == 8)
							usr.Move(locate(usr.x,usr.y+1,usr.z))
						if(usr.x < O.x || usr.dir == 4)
							usr.Move(locate(usr.x,usr.y-1,usr.z))
						return
					if(O.usandoSharingan1 == 1 || O.usandoSharingan2 == 1 || O.usandoSharingan3 == 1)
						if(O.VelocidadePontos > usr.dono.VelocidadePontos)
							if(O.usandoSharingan1 == 1)
								var/randoms = rand(1,2)
								if(randoms == 1)
									if(usr.y > O.y || usr.dir == 2)
										O.Move(locate(O.x-1,O.y,O.z))
										sleep(20)
										del(usr)
									if(usr.y < O.y || usr.dir == 1)
										O.Move(locate(O.x+1,O.y,O.z))
										sleep(20)
										del(usr)
									if(usr.x > O.x || usr.dir == 8)
										O.Move(locate(O.x,O.y+1,O.z))
										sleep(10)
										del(usr)
									if(usr.x < O.x || usr.dir == 4)
										O.Move(locate(O.x,O.y-1,O.z))
										sleep(20)
										del(usr)
								else
							if(O.usandoSharingan2 == 1)
								if(usr.y > O.y || usr.dir == 2)
									O.Move(locate(O.x-1,O.y,O.z))
									sleep(20)
									del(usr)
								if(usr.y < O.y || usr.dir == 1)
									O.Move(locate(O.x+1,O.y,O.z))
									sleep(20)
									del(usr)
								if(usr.x > O.x || usr.dir == 8)
									O.Move(locate(O.x,O.y+1,O.z))
									sleep(10)
									del(usr)
								if(usr.x < O.x || usr.dir == 4)
									O.Move(locate(O.x,O.y-1,O.z))
									sleep(20)
									del(usr)
								return
						else
							var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ControlePontos + usr.dono.InteligenciaPontos)/100)
							var/dano2 = round((usr.dono.VelocidadePontos / 10))
							var/dano = (dano1 * dano2)
							if(dano > 600)
								O.hp -= 600


								s_damage(O,600,"black")
								del(usr)
								KO(O)
								return
							O.hp -= dano


							s_damage(O,dano,"black")
							del(usr)
							KO(O)
					else
						var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ControlePontos + usr.dono.InteligenciaPontos)/100)
						var/dano2 = round((usr.dono.VelocidadePontos / 10))
						var/dano = (dano1 * dano2)
						if(dano > 600)
							O.hp -= 600


							s_damage(O,600,"black")
							del(usr)
							KO(O)
							return
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/Nevoa/verb/Suiton()
	set category = "Jutsus"
	set name="Suiton Suihui No Jutsu"
	if(usr.stamina <=10)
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
	usr.antiflood = 1
	sleep(5)
	usr.antiflood = 0
	usr.stamina -= 10

	usr.chakra -= 30

	sleep(20)
	view(10) << "[usr.name] falou:<font color=blue><b> Suiton Suihui No Jutsu!"
	for(var/mob/personagens/S in oview(9))
		if(S.usandoSharingan3 == 1)
			S.verbs += /mob/Nevoa/verb/Suiton
	if(((ControlePontos + InteligenciaPontos + FolegoPontos)) < 150)
		var/randomkh = rand(1,2)
		if(randomkh == 1)
			if(usr.dir == 1)
				var/mob/katon = new/mob/Nevoa/Suiton1(locate(usr.x,usr.y,usr.z))
				katon.dono = usr
				if(usr.usandoSuimen == 1)
					katon.usandoSuimen = 1
				walk(katon,NORTH,1)
			if(usr.dir == 2)
				var/mob/katon = new/mob/Nevoa/Suiton2(locate(usr.x,usr.y,usr.z))
				katon.dono = usr
				if(usr.usandoSuimen == 1)
					katon.usandoSuimen = 1
				walk(katon,SOUTH,1)
			if(usr.dir == 4)
				var/mob/katon = new/mob/Nevoa/Suiton3(locate(usr.x,usr.y,usr.z))
				katon.dono = usr
				if(usr.usandoSuimen == 1)
					katon.usandoSuimen = 1
				walk(katon,EAST,1)
			if(usr.dir == 8)
				var/mob/katon = new/mob/Nevoa/Suiton4(locate(usr.x,usr.y,usr.z))
				katon.dono = usr
				if(usr.usandoSuimen == 1)
					katon.usandoSuimen = 1
				walk(katon,WEST,1)
		else
			return
	else
		if(usr.dir == 1)
			var/mob/katon = new/mob/Nevoa/Suiton1(locate(usr.x,usr.y,usr.z))
			katon.dono = usr
			if(usr.usandoSuimen == 1)
				katon.usandoSuimen = 1
			walk(katon,NORTH,1)
		if(usr.dir == 2)
			var/mob/katon = new/mob/Nevoa/Suiton2(locate(usr.x,usr.y,usr.z))
			katon.dono = usr
			if(usr.usandoSuimen == 1)
				katon.usandoSuimen = 1
			walk(katon,SOUTH,1)
		if(usr.dir == 4)
			var/mob/katon = new/mob/Nevoa/Suiton3(locate(usr.x,usr.y,usr.z))
			katon.dono = usr
			if(usr.usandoSuimen == 1)
				katon.usandoSuimen = 1
			walk(katon,EAST,1)
		if(usr.dir == 8)
			var/mob/katon = new/mob/Nevoa/Suiton4(locate(usr.x,usr.y,usr.z))
			katon.dono = usr
			if(usr.usandoSuimen == 1)
				katon.usandoSuimen = 1
			walk(katon,WEST,1)
mob/NPCClan
	Zahuha
		name = "Zahuha"
		icon = 'Mestres.dmi'
		icon_state = "nevoa"
		DblClick()
			set src in oview(2)
			if(usr.vila != "Nevoa")
				return
			var/Ninjustu = ((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos))
			if(usr.aprendeuSuiton != 1)
				if(Ninjustu < 100)
					usr << "Você é fraco!"
					return
				usr.aprendeuSuiton = 1
				usr.verbs += /mob/Nevoa/verb/Suiton
				usr << "Você aprendeu Suiton Suihui No Jutsu!"
			if(usr.aprendeuSuirou != 1)
				if(Ninjustu < 150)
					usr << "Você é fraco!"
					return
				usr.aprendeuSuirou = 1
				usr.verbs += /mob/nevoa/verb/Suirou
				usr << "Você aprendeu Suiton Suirou no Jutsu"
				return
			if(usr.aprendeuMizuBunshin != 1)
				if(Ninjustu < 200)
					usr << "Você é fraco!"
					return
				usr.aprendeuMizuBunshin = 1
				usr.verbs += /mob/nevoa/verb/MizuBunshin
				usr << "Você aprendeu Mizu Bunshin!"
			if(usr.aprendeuSuitonSuiryuudanNoJutsu != 1)
				if(Ninjustu < 300)
					usr << "Você é fraco!"
					return
				usr.aprendeuSuitonSuiryuudanNoJutsu = 1
				usr.verbs += /mob/nevoa/verb/SuitonSuiryuudanNoJutsu
				usr << "Você aprendeu Suiton Suiryuudan No Jutsu!"
				return
			if(usr.aprendeuSuishuuha != 1)
				if(Ninjustu < 350)
					usr << "Você é fraco!"
					return
				usr.aprendeuSuishuuha = 1
				usr.verbs += /mob/nevoa/verb/Suishuuha
				usr << "Você aprendeu Suiton Suishuuha No Jutsu!"
				switch(input("Você deseja seguir qual estilo de luta agora?", "ESTILO NEVOA", text) in list ("ESTILO CLAN HAKU", "ESTILO ZABUBZA"))
					if("ESTILO ZABUBZA")
						usr.subclan = 1
						usr.sclan = 4
					if("ESTILO CLAN HAKU")
						usr.sclan = 5
						usr.subclan = 1
				return
			if(usr.subclan != 1)
				if(Ninjustu < 351)
					usr << "Você é fraco!"
					return
				switch(input("Você deseja seguir qual estilo de luta agora?", "ESTILO NEVOA", text) in list ("ESTILO CLAN HAKU", "ESTILO ZABUBZA"))
					if("ESTILO ZABUBZA")
						usr.subclan = 1
						usr.sclan = 4
					if("ESTILO CLAN HAKU")
						usr.sclan = 5
						usr.subclan = 1
	Zabuza
		name = "Zabuza"
		icon = 'Mestres.dmi'
		icon_state = "nevoa3"
		DblClick()
			set src in oview(2)
			if(usr.clan != "Momochi")
				return
			var/Ninjustu = ((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos))
			if(usr.aprendeuSuiton != 1)
				if(Ninjustu < 150)
					usr << "Você é fraco!"
					return
				usr.aprendeuSuiton = 1
				usr.verbs += /mob/Nevoa/verb/Suiton
				usr << "Você aprendeu Suiton Suihui No Jutsu!"
			if(usr.aprendeuSuirou != 1)
				if(Ninjustu < 300)
					usr << "Você é fraco!"
					return
				usr.aprendeuSuirou = 1
				usr.verbs += /mob/nevoa/verb/Suirou
				usr << "Você aprendeu Suiton Suirou no Jutsu"
				return
			if(usr.aprendeuMizuBunshin != 1)
				if(Ninjustu < 500)
					usr << "Você é fraco!"
					return
				usr.aprendeuMizuBunshin = 1
				usr.verbs += /mob/nevoa/verb/MizuBunshin
				usr << "Você aprendeu Mizu Bunshin!"
			if(usr.aprendeuSuitonSuiryuudanNoJutsu != 1)
				if(Ninjustu < 800)
					usr << "Você é fraco!"
					return
				usr.aprendeuSuitonSuiryuudanNoJutsu = 1
				usr.verbs += /mob/nevoa/verb/SuitonSuiryuudanNoJutsu
				usr << "Você aprendeu Suiton Suiryuudan No Jutsu!"
				return
			if(usr.aprendeuSuishuuha != 1)
				if(Ninjustu < 1000)
					usr << "Você é fraco!"
					return
				usr.aprendeuSuishuuha = 1
				usr.verbs += /mob/nevoa/verb/Suishuuha
				usr << "Você aprendeu Suiton Suishuuha No Jutsu!"
				return
			if(usr.aprendeuShunshin != 1)
				if(Ninjustu < 1300)
					usr << "Você é fraco!"
					return
				usr.aprendeuShunshin = 1
				usr.verbs += /mob/nevoa/verb/Shunshin
				usr << "Você aprendeu Mizu Shunshin No Jutsu!"
				return
			if(usr.espada2 != 1)
				if(Ninjustu < 1500)
					usr << "Você é fraco!"
					return
				usr.espada2 = 1
				var/c = new/obj/itens/EspadaZabuza
				usr.contents += c
				usr << "<b>Você ganhou uma espada"
				return
	Haku
		name = "Haku"
		icon = 'Mestres.dmi'
		icon_state = "nevoa2"
		DblClick()
			set src in oview(2)
			if(usr.clan != "Koori")
				return
			var/Ninjustu = ((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos))
			if(usr.aprendeuSuiton != 1)
				if(Ninjustu < 150)
					usr << "Você é fraco!"
					return
				usr.aprendeuSuiton = 1
				usr.verbs += /mob/Nevoa/verb/Suiton
				usr << "Você aprendeu Suiton Suihui No Jutsu!"
			if(usr.aprendeuSuirou != 1)
				if(Ninjustu < 300)
					usr << "Você é fraco!"
					return
				usr.aprendeuSuirou = 1
				usr.verbs += /mob/nevoa/verb/Suirou
				usr << "Você aprendeu Suiton Suirou no Jutsu"
				return
			if(usr.aprendeuMizuBunshin != 1)
				if(Ninjustu < 500)
					usr << "Você é fraco!"
					return
				usr.aprendeuMizuBunshin = 1
				usr.verbs += /mob/nevoa/verb/MizuBunshin
				usr << "Você aprendeu Mizu Bunshin!"
			if(usr.aprendeuSuitonSuiryuudanNoJutsu != 1)
				if(Ninjustu < 800)
					usr << "Você é fraco!"
					return
				usr.aprendeuSuitonSuiryuudanNoJutsu = 1
				usr.verbs += /mob/nevoa/verb/SuitonSuiryuudanNoJutsu
				usr << "Você aprendeu Suiton Suiryuudan No Jutsu!"
				return
			if(usr.aprendeuSuishuuha != 1)
				if(Ninjustu < 1000)
					usr << "Você é fraco!"
					return
				usr.aprendeuSuishuuha = 1
				usr.verbs += /mob/nevoa/verb/Suishuuha
				usr << "Você aprendeu Suiton Suishuuha No Jutsu!"
				return
			if(usr.aprendeuMakyouHyoushou != 1)
				if(Ninjustu < 1500)
					usr << "Você é fraco!"
					return
				usr.aprendeuMakyouHyoushou = 1
				usr.verbs += /mob/nevoa/verb/MakyouHyoushou
				usr << "Você aprendeu Makyou Hyoushou No Jutsu!"
				return
mob/var
	aprendeuSuishuuha
	aprendeuSuiton
	aprendeuSuirou
	aprendeuSuitonSuiryuudanNoJutsu
	aprendeuMizuBunshin
	aprendeuShunshin
	aprendeuMakyouHyoushou
	subclan

	Shunshin
	Shunshin2
	espada
	escudo
	espada2
	aprendeuShousen2
	aprendeuChakranoMesu2
	aprendeuKoriShinchuunoJutsu
	aprendeuNehanShoujanoJutsu
	aprendeuKasumiJuuhanoJutsu
	aprendeuKikaiEscudonoJutsu
mob/nevoa/verb/MizuBunshin()
	set category = "Jutsus"
	set name="Mizu Bunshin no Jutsu"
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
	if(usr.MizuBunshin == 1)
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

	view(10) << "[usr.name] falou:<font color=blue><b>Mizu Bunshin no Jutsu!"
	for(var/mob/personagens/S in oview(9))
		if(S.usandoSharingan3 == 1)
			S.verbs += /mob/nevoa/verb/MizuBunshin
	if(((VelocidadePontos + ControlePontos + InteligenciaPontos)) < 200)
		return
	var/mob/t = new/mob/personagens/clone2(locate(usr.x-1,usr.y,usr.z))
	t.overlays += /obj/MizuBunshin/MizuBunshin
	usr.MizuBunshin = 1
	sleep(20)
	t.icon = usr.icon
	t.overlays = usr.overlays
	t.name = usr.name
	t.MizuBunshin = 1 // ONDE EO
	t.dono = usr
	usr.verbs += /mob/MizuBunshin/verb/Norte
	usr.verbs += /mob/MizuBunshin/verb/Sul
	usr.verbs += /mob/MizuBunshin/verb/Leste
	usr.verbs += /mob/MizuBunshin/verb/Oeste
	usr.verbs += /mob/MizuBunshin/verb/Desfazer
	usr.verbs += /mob/MizuBunshin/verb/Atacar

mob/MizuBunshin
	verb/Atacar()
		set category = "MizuBunshin"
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
mob/MizuBunshin/verb/Norte()
	set category = "MizuBunshin"
	set name="Norte"
	for(var/mob/personagens/clone2/M in world)
		if(M.MizuBunshin == 1)
			if(M.dono == usr)
				M.Move(locate(M.x,M.y+1,M.z))
mob/MizuBunshin/verb/Sul()
	set category = "MizuBunshin"
	set name="Sul"
	for(var/mob/personagens/clone2/M in world)
		if(M.MizuBunshin == 1)
			if(M.dono == usr)
				M.Move(locate(M.x,M.y-1,M.z))
mob/MizuBunshin/verb/Leste()
	set category = "MizuBunshin"
	set name="Leste"
	for(var/mob/personagens/clone2/M in world)
		if(M.MizuBunshin == 1)
			if(M.dono == usr)
				M.Move(locate(M.x+1,M.y,M.z))
mob/MizuBunshin/verb/Oeste()
	set category = "MizuBunshin"
	set name="Oeste"
	for(var/mob/personagens/clone2/M in world)
		if(M.MizuBunshin == 1)
			if(M.dono == usr)
				M.Move(locate(M.x-1,M.y,M.z))
mob/MizuBunshin/verb/Desfazer()
	set category = "MizuBunshin"
	set name="Desfazer"
	if(usr.MizuBunshin == 1)
		usr.verbs -= /mob/MizuBunshin/verb/Norte
		usr.verbs -= /mob/MizuBunshin/verb/Sul
		usr.verbs -= /mob/MizuBunshin/verb/Leste
		usr.verbs -= /mob/MizuBunshin/verb/Oeste
		usr.verbs -= /mob/MizuBunshin/verb/Desfazer
		usr.verbs -= /mob/MizuBunshin/verb/Atacar
		usr.MizuBunshin = 0
	for(var/mob/personagens/clone2/M in world)
		if(M.MizuBunshin == 1)
			if(M.dono == usr)
				del(M)
				usr.MizuBunshin = 0
				usr.verbs -= /mob/MizuBunshin/verb/Norte
				usr.verbs -= /mob/MizuBunshin/verb/Sul
				usr.verbs -= /mob/MizuBunshin/verb/Leste
				usr.verbs -= /mob/MizuBunshin/verb/Oeste
				usr.verbs -= /mob/MizuBunshin/verb/Desfazer
				usr.verbs -= /mob/MizuBunshin/verb/Atacar

mob/var
	MizuBunshin
obj/MizuBunshin
	MizuBunshin
		icon = 'Mizu Bushin.dmi'
		icon_state = ""
		density = 1
mob/Suishuuha
	c1
		icon = 'Suishuuha.dmi'
		icon_state = "1"
		density = 0
		layer = MOB_LAYER + 1000
		dir = 4
	c2
		icon = 'Suishuuha.dmi'
		icon_state = "2"
		density = 0
		layer = MOB_LAYER + 1000
		dir = 4
	c3
		icon = 'Suishuuha.dmi'
		icon_state = "3"
		density = 0
		layer = MOB_LAYER + 1000
		dir = 4
	b1
		icon = 'Suishuuha.dmi'
		icon_state = "4"
		density = 1
		layer = MOB_LAYER + 1000
		dir = 4
	b2 // esse
		icon = 'Suishuuha.dmi'
		icon_state = "5"
		density = 0
		layer = MOB_LAYER + 1000
		dir = 4
	b3
		icon = 'Suishuuha.dmi'
		icon_state = "6"
		density = 1
		layer = MOB_LAYER + 100
		dir = 4
	a1
		icon = 'Suishuuha.dmi'
		icon_state = "7"
		density = 0
		layer = MOB_LAYER + 1000
		dir = 4
	a2
		icon = 'Suishuuha.dmi'
		icon_state = "8"
		density = 0
		layer = MOB_LAYER + 1000
		dir = 4
	a3
		icon = 'Suishuuha.dmi'
		icon_state = "9"
		density = 0
		layer = MOB_LAYER + 1000
		dir = 4
//	Move(I)
//		var/mob/Ryuusa/areialol = new /obj/aguajutsu/agua(locate(src.x,src.y,src.z))
//		src.loc = I
//		for(var/mob/personagens/M in oview(1,I)) // dano para quem estiver em 5 kadrados para baixo
//			var/dano1 = ((VelocidadePontos + ControlePontos + InteligenciaPontos)/100)
//			M.hp -= (10 * dano1)
//			M.KO()
obj/aguajutsu
	agua
		icon = 'agua.dmi'
		icon_state = "agua5"
		density = 0
mob/nevoa/verb/Suishuuha() // verb
	set category = "Jutsus" // aba do jutsu
	set name="Suiton Suishuuha No Jutsu" // nome do jutsu
	if(usr.stamina <= 30)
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
	usr.icon_state = "selo"
	usr.overlays += /obj/selos/rato
	sleep(3) // deixa um tempo antes de tirar o overlay do rato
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
	usr.icon_state = ""
	view(10) << "[usr.name] falou:<font color=blue><b>Suiton Suishuuha No Jutsu!"
	sleep(10)
	usr.stamina -= 30

	usr.chakra -= 100

	if(((VelocidadePontos + ControlePontos + InteligenciaPontos)) < 10)
		return
	if(usr.dir == 2) // poem isso em todos
		usr.antiflood = 1
		var/mob/a1xx = new/mob/Suishuuha/a1(locate(usr.x-3,usr.y-3,usr.z))
		var/mob/a2xx = new/mob/Suishuuha/a2(locate(usr.x-2,usr.y-3,usr.z))
		var/mob/a3xx = new/mob/Suishuuha/a3(locate(usr.x-1,usr.y-3,usr.z))
		var/mob/b1xx = new/mob/Suishuuha/b1(locate(usr.x-3,usr.y-2,usr.z))
		var/mob/b2xx = new/mob/Suishuuha/b2(locate(usr.x-2,usr.y-2,usr.z))
		var/mob/b3xx = new/mob/Suishuuha/b3(locate(usr.x-1,usr.y-2,usr.z))
		var/mob/c1xx = new/mob/Suishuuha/c1(locate(usr.x-3,usr.y-1,usr.z))
		var/mob/c2xx = new/mob/Suishuuha/c2(locate(usr.x-2,usr.y-1,usr.z))
		var/mob/c3xx = new/mob/Suishuuha/c3(locate(usr.x-1,usr.y-1,usr.z))
		var/mob/a1x = new/mob/Suishuuha/a1(locate(usr.x-2,usr.y-3,usr.z))
		var/mob/a2x = new/mob/Suishuuha/a2(locate(usr.x-1,usr.y-3,usr.z))
		var/mob/a3x = new/mob/Suishuuha/a3(locate(usr.x,usr.y-3,usr.z))
		var/mob/b1x = new/mob/Suishuuha/b1(locate(usr.x-2,usr.y-2,usr.z))
		var/mob/b2x = new/mob/Suishuuha/b2(locate(usr.x-1,usr.y-2,usr.z))
		var/mob/b3x = new/mob/Suishuuha/b3(locate(usr.x,usr.y-2,usr.z))
		var/mob/c1x = new/mob/Suishuuha/c1(locate(usr.x-2,usr.y-1,usr.z))
		var/mob/c2x = new/mob/Suishuuha/c2(locate(usr.x-1,usr.y-1,usr.z))
		var/mob/c3x = new/mob/Suishuuha/c3(locate(usr.x,usr.y-1,usr.z))
		var/mob/a1 = new/mob/Suishuuha/a1(locate(usr.x-1,usr.y-3,usr.z))
		var/mob/a2 = new/mob/Suishuuha/a2(locate(usr.x,usr.y-3,usr.z))
		var/mob/a3 = new/mob/Suishuuha/a3(locate(usr.x+1,usr.y-3,usr.z))
		var/mob/b1 = new/mob/Suishuuha/b1(locate(usr.x-1,usr.y-2,usr.z))
		var/mob/b2 = new/mob/Suishuuha/b2(locate(usr.x,usr.y-2,usr.z))
		var/mob/b3 = new/mob/Suishuuha/b3(locate(usr.x+1,usr.y-2,usr.z))
		var/mob/c1 = new/mob/Suishuuha/c1(locate(usr.x-1,usr.y-1,usr.z))
		var/mob/c2 = new/mob/Suishuuha/c2(locate(usr.x,usr.y-1,usr.z))
		var/mob/c3 = new/mob/Suishuuha/c3(locate(usr.x+1,usr.y-1,usr.z))
		var/mob/a1xxx = new/mob/Suishuuha/a1(locate(usr.x,usr.y-3,usr.z))
		var/mob/a2xxx = new/mob/Suishuuha/a2(locate(usr.x+1,usr.y-3,usr.z))
		var/mob/a3xxx = new/mob/Suishuuha/a3(locate(usr.x+2,usr.y-3,usr.z))
		var/mob/b1xxx = new/mob/Suishuuha/b1(locate(usr.x,usr.y-2,usr.z))
		var/mob/b2xxx = new/mob/Suishuuha/b2(locate(usr.x+1,usr.y-2,usr.z))
		var/mob/b3xxx = new/mob/Suishuuha/b3(locate(usr.x+2,usr.y-2,usr.z))
		var/mob/c1xxx = new/mob/Suishuuha/c1(locate(usr.x,usr.y-1,usr.z))
		var/mob/c2xxx = new/mob/Suishuuha/c2(locate(usr.x+1,usr.y-1,usr.z))
		var/mob/c3xxx = new/mob/Suishuuha/c3(locate(usr.x+2,usr.y-1,usr.z))
		var/mob/a1xxxx = new/mob/Suishuuha/a1(locate(usr.x+1,usr.y-3,usr.z))
		var/mob/a2xxxx = new/mob/Suishuuha/a2(locate(usr.x+2,usr.y-3,usr.z))
		var/mob/a3xxxx = new/mob/Suishuuha/a3(locate(usr.x+3,usr.y-3,usr.z))
		var/mob/b1xxxx = new/mob/Suishuuha/b1(locate(usr.x+1,usr.y-2,usr.z))
		var/mob/b2xxxx = new/mob/Suishuuha/b2(locate(usr.x+2,usr.y-2,usr.z))
		var/mob/b3xxxx = new/mob/Suishuuha/b3(locate(usr.x+3,usr.y-2,usr.z))
		var/mob/c1xxxx = new/mob/Suishuuha/c1(locate(usr.x+1,usr.y-1,usr.z))
		var/mob/c2xxxx = new/mob/Suishuuha/c2(locate(usr.x+2,usr.y-1,usr.z))
		var/mob/c3xxxx = new/mob/Suishuuha/c3(locate(usr.x+3,usr.y-1,usr.z))
		a1xx.dono = usr
		a2xx.dono = usr
		a3xx.dono = usr
		b1xx.dono = usr
		b2xx.dono = usr
		b3xx.dono = usr
		c1xx.dono = usr
		c2xx.dono = usr
		c3xx.dono = usr
		a1x.dono = usr
		a2x.dono = usr
		a3x.dono = usr
		b1x.dono = usr
		b2x.dono = usr
		b3x.dono = usr
		c1x.dono = usr
		c2x.dono = usr
		c3x.dono = usr
		a1.dono = usr
		a2.dono = usr
		a3.dono = usr
		b1.dono = usr
		b2.dono = usr
		b3.dono = usr
		c1.dono = usr
		c2.dono = usr
		c3.dono = usr
		a1xxx.dono = usr
		a2xxx.dono = usr
		a3xxx.dono = usr
		b1xxx.dono = usr
		b2xxx.dono = usr
		b3xxx.dono = usr
		c1xxx.dono = usr
		c2xxx.dono = usr
		c3xxx.dono = usr
		a1xxxx.dono = usr
		a2xxxx.dono = usr
		a3xxxx.dono = usr
		b1xxxx.dono = usr
		b2xxxx.dono = usr
		b3xxxx.dono = usr
		c1xxxx.dono = usr
		c2xxxx.dono = usr
		c3xxxx.dono = usr
		for(var/mob/personagens/M in oview(5)) // dano para quem estiver em 5 kadrados para baixo
			if(M.y < usr.y) // localizacao y de M for menor que a de usr
				var/dano1 = ((VelocidadePontos + ControlePontos + InteligenciaPontos))
				var/danoso = (dano1 / 10)
				M.hp -= danoso

				s_damage(M,danoso,"black")
				M.KO()
	/*	for(var/mob/Ryuusa/O in oview(5))
			if(O.dono != usr)
				return
			O.Move(locate(a1xx.x,a1xx.y-1,a1xx.z))*/

		a1xx.Move(locate(a1xx.x,a1xx.y-1,a1xx.z))
		a2xx.Move(locate(a2xx.x,a2xx.y-1,a2xx.z))
		a3xx.Move(locate(a3xx.x,a3xx.y-1,a3xx.z))
		b1xx.Move(locate(b1xx.x,b1xx.y-1,b1xx.z))
		b2xx.Move(locate(b2xx.x,b2xx.y-1,b2xx.z))
		b3xx.Move(locate(b3xx.x,b3xx.y-1,b3xx.z))
		c1xx.Move(locate(c1xx.x,c1xx.y-1,c1xx.z))
		c2xx.Move(locate(c2xx.x,c2xx.y-1,c2xx.z))
		c3xx.Move(locate(c3xx.x,c3xx.y-1,c3xx.z))
		a1x.Move(locate(a1x.x,a1x.y-1,a1x.z))
		a2x.Move(locate(a2x.x,a2x.y-1,a2x.z))
		a3x.Move(locate(a3x.x,a3x.y-1,a3x.z))
		b1x.Move(locate(b1x.x,b1x.y-1,b1x.z))
		b2x.Move(locate(b2x.x,b2x.y-1,b2x.z))
		b3x.Move(locate(b3x.x,b3x.y-1,b3x.z))
		c1x.Move(locate(c1x.x,c1x.y-1,c1x.z))
		c2x.Move(locate(c2x.x,c2x.y-1,c2x.z))
		c3x.Move(locate(c3x.x,c3x.y-1,c3x.z))
		a1.Move(locate(a1.x,a1.y-1,a1.z))
		a2.Move(locate(a2.x,a2.y-1,a2.z))
		a3.Move(locate(a3.x,a3.y-1,a3.z))
		b1.Move(locate(b1.x,b1.y-1,b1.z))
		b2.Move(locate(b2.x,b2.y-1,b2.z))
		b3.Move(locate(b3.x,b3.y-1,b3.z))
		c1.Move(locate(c1.x,c1.y-1,c1.z))
		c2.Move(locate(c2.x,c2.y-1,c2.z))
		c3.Move(locate(c3.x,c3.y-1,c3.z))
		a1xxx.Move(locate(a1xxx.x,a1xxx.y-1,a1xxx.z))
		a2xxx.Move(locate(a2xxx.x,a2xxx.y-1,a2xxx.z))
		a3xxx.Move(locate(a3xxx.x,a3xxx.y-1,a3xxx.z))
		b1xxx.Move(locate(b1xxx.x,b1xxx.y-1,b1xxx.z))
		b2xxx.Move(locate(b2xxx.x,b2xxx.y-1,b2xxx.z))
		b3xxx.Move(locate(b3xxx.x,b3xxx.y-1,b3xxx.z))
		c1xxx.Move(locate(c1xxx.x,c1xxx.y-1,c1xxx.z))
		c2xxx.Move(locate(c2xxx.x,c2xxx.y-1,c2xxx.z))
		c3xxx.Move(locate(c3xxx.x,c3xxx.y-1,c3xxx.z))
		a1xxxx.Move(locate(a1xxxx.x,a1xxxx.y-1,a1xxxx.z))
		a2xxxx.Move(locate(a2xxxx.x,a2xxxx.y-1,a2xxxx.z))
		a3xxxx.Move(locate(a3xxxx.x,a3xxxx.y-1,a3xxxx.z))
		b1xxxx.Move(locate(b1xxxx.x,b1xxxx.y-1,b1xxxx.z))
		b2xxxx.Move(locate(b2xxxx.x,b2xxxx.y-1,b2xxxx.z))
		b3xxxx.Move(locate(b3xxxx.x,b3xxxx.y-1,b3xxxx.z))
		c1xxxx.Move(locate(c1xxxx.x,c1xxxx.y-1,c1xxxx.z))
		c2xxxx.Move(locate(c2xxxx.x,c2xxxx.y-1,c2xxxx.z))
		c3xxxx.Move(locate(c3xxxx.x,c3xxxx.y-1,c3xxxx.z))
		spawn(10)

			a1xx.Move(locate(a1xx.x,a1xx.y-1,a1xx.z))
			a2xx.Move(locate(a2xx.x,a2xx.y-1,a2xx.z))
			a3xx.Move(locate(a3xx.x,a3xx.y-1,a3xx.z))
			b1xx.Move(locate(b1xx.x,b1xx.y-1,b1xx.z))
			b2xx.Move(locate(b2xx.x,b2xx.y-1,b2xx.z))
			b3xx.Move(locate(b3xx.x,b3xx.y-1,b3xx.z))
			c1xx.Move(locate(c1xx.x,c1xx.y-1,c1xx.z))
			c2xx.Move(locate(c2xx.x,c2xx.y-1,c2xx.z))
			c3xx.Move(locate(c3xx.x,c3xx.y-1,c3xx.z))
			a1x.Move(locate(a1x.x,a1x.y-1,a1x.z))
			a2x.Move(locate(a2x.x,a2x.y-1,a2x.z))
			a3x.Move(locate(a3x.x,a3x.y-1,a3x.z))
			b1x.Move(locate(b1x.x,b1x.y-1,b1x.z))
			b2x.Move(locate(b2x.x,b2x.y-1,b2x.z))
			b3x.Move(locate(b3x.x,b3x.y-1,b3x.z))
			c1x.Move(locate(c1x.x,c1x.y-1,c1x.z))
			c2x.Move(locate(c2x.x,c2x.y-1,c2x.z))
			c3x.Move(locate(c3x.x,c3x.y-1,c3x.z))
			a1.Move(locate(a1.x,a1.y-1,a1.z))
			a2.Move(locate(a2.x,a2.y-1,a2.z))
			a3.Move(locate(a3.x,a3.y-1,a3.z))
			b1.Move(locate(b1.x,b1.y-1,b1.z))
			b2.Move(locate(b2.x,b2.y-1,b2.z))
			b3.Move(locate(b3.x,b3.y-1,b3.z))
			c1.Move(locate(c1.x,c1.y-1,c1.z))
			c2.Move(locate(c2.x,c2.y-1,c2.z))
			c3.Move(locate(c3.x,c3.y-1,c3.z))
			a1xxx.Move(locate(a1xxx.x,a1xxx.y-1,a1xxx.z))
			a2xxx.Move(locate(a2xxx.x,a2xxx.y-1,a2xxx.z))
			a3xxx.Move(locate(a3xxx.x,a3xxx.y-1,a3xxx.z))
			b1xxx.Move(locate(b1xxx.x,b1xxx.y-1,b1xxx.z))
			b2xxx.Move(locate(b2xxx.x,b2xxx.y-1,b2xxx.z))
			b3xxx.Move(locate(b3xxx.x,b3xxx.y-1,b3xxx.z))
			c1xxx.Move(locate(c1xxx.x,c1xxx.y-1,c1xxx.z))
			c2xxx.Move(locate(c2xxx.x,c2xxx.y-1,c2xxx.z))
			c3xxx.Move(locate(c3xxx.x,c3xxx.y-1,c3xxx.z))
			a1xxxx.Move(locate(a1xxxx.x,a1xxxx.y-1,a1xxxx.z))
			a2xxxx.Move(locate(a2xxxx.x,a2xxxx.y-1,a2xxxx.z))
			a3xxxx.Move(locate(a3xxxx.x,a3xxxx.y-1,a3xxxx.z))
			b1xxxx.Move(locate(b1xxxx.x,b1xxxx.y-1,b1xxxx.z))
			b2xxxx.Move(locate(b2xxxx.x,b2xxxx.y-1,b2xxxx.z))
			b3xxxx.Move(locate(b3xxxx.x,b3xxxx.y-1,b3xxxx.z))
			c1xxxx.Move(locate(c1xxxx.x,c1xxxx.y-1,c1xxxx.z))
			c2xxxx.Move(locate(c2xxxx.x,c2xxxx.y-1,c2xxxx.z))
			c3xxxx.Move(locate(c3xxxx.x,c3xxxx.y-1,c3xxxx.z))
		spawn(10)

			a1xx.Move(locate(a1xx.x,a1xx.y-1,a1xx.z))
			a2xx.Move(locate(a2xx.x,a2xx.y-1,a2xx.z))
			a3xx.Move(locate(a3xx.x,a3xx.y-1,a3xx.z))
			b1xx.Move(locate(b1xx.x,b1xx.y-1,b1xx.z))
			b2xx.Move(locate(b2xx.x,b2xx.y-1,b2xx.z))
			b3xx.Move(locate(b3xx.x,b3xx.y-1,b3xx.z))
			c1xx.Move(locate(c1xx.x,c1xx.y-1,c1xx.z))
			c2xx.Move(locate(c2xx.x,c2xx.y-1,c2xx.z))
			c3xx.Move(locate(c3xx.x,c3xx.y-1,c3xx.z))
			a1x.Move(locate(a1x.x,a1x.y-1,a1x.z))
			a2x.Move(locate(a2x.x,a2x.y-1,a2x.z))
			a3x.Move(locate(a3x.x,a3x.y-1,a3x.z))
			b1x.Move(locate(b1x.x,b1x.y-1,b1x.z))
			b2x.Move(locate(b2x.x,b2x.y-1,b2x.z))
			b3x.Move(locate(b3x.x,b3x.y-1,b3x.z))
			c1x.Move(locate(c1x.x,c1x.y-1,c1x.z))
			c2x.Move(locate(c2x.x,c2x.y-1,c2x.z))
			c3x.Move(locate(c3x.x,c3x.y-1,c3x.z))
			a1.Move(locate(a1.x,a1.y-1,a1.z))
			a2.Move(locate(a2.x,a2.y-1,a2.z))
			a3.Move(locate(a3.x,a3.y-1,a3.z))
			b1.Move(locate(b1.x,b1.y-1,b1.z))
			b2.Move(locate(b2.x,b2.y-1,b2.z))
			b3.Move(locate(b3.x,b3.y-1,b3.z))
			c1.Move(locate(c1.x,c1.y-1,c1.z))
			c2.Move(locate(c2.x,c2.y-1,c2.z))
			c3.Move(locate(c3.x,c3.y-1,c3.z))
			a1xxx.Move(locate(a1xxx.x,a1xxx.y-1,a1xxx.z))
			a2xxx.Move(locate(a2xxx.x,a2xxx.y-1,a2xxx.z))
			a3xxx.Move(locate(a3xxx.x,a3xxx.y-1,a3xxx.z))
			b1xxx.Move(locate(b1xxx.x,b1xxx.y-1,b1xxx.z))
			b2xxx.Move(locate(b2xxx.x,b2xxx.y-1,b2xxx.z))
			b3xxx.Move(locate(b3xxx.x,b3xxx.y-1,b3xxx.z))
			c1xxx.Move(locate(c1xxx.x,c1xxx.y-1,c1xxx.z))
			c2xxx.Move(locate(c2xxx.x,c2xxx.y-1,c2xxx.z))
			c3xxx.Move(locate(c3xxx.x,c3xxx.y-1,c3xxx.z))
			a1xxxx.Move(locate(a1xxxx.x,a1xxxx.y-1,a1xxxx.z))
			a2xxxx.Move(locate(a2xxxx.x,a2xxxx.y-1,a2xxxx.z))
			a3xxxx.Move(locate(a3xxxx.x,a3xxxx.y-1,a3xxxx.z))
			b1xxxx.Move(locate(b1xxxx.x,b1xxxx.y-1,b1xxxx.z))
			b2xxxx.Move(locate(b2xxxx.x,b2xxxx.y-1,b2xxxx.z))
			b3xxxx.Move(locate(b3xxxx.x,b3xxxx.y-1,b3xxxx.z))
			c1xxxx.Move(locate(c1xxxx.x,c1xxxx.y-1,c1xxxx.z))
			c2xxxx.Move(locate(c2xxxx.x,c2xxxx.y-1,c2xxxx.z))
			c3xxxx.Move(locate(c3xxxx.x,c3xxxx.y-1,c3xxxx.z))
		spawn(10)

			a1xx.Move(locate(a1xx.x,a1xx.y-1,a1xx.z))
			a2xx.Move(locate(a2xx.x,a2xx.y-1,a2xx.z))
			a3xx.Move(locate(a3xx.x,a3xx.y-1,a3xx.z))
			b1xx.Move(locate(b1xx.x,b1xx.y-1,b1xx.z))
			b2xx.Move(locate(b2xx.x,b2xx.y-1,b2xx.z))
			b3xx.Move(locate(b3xx.x,b3xx.y-1,b3xx.z))
			c1xx.Move(locate(c1xx.x,c1xx.y-1,c1xx.z))
			c2xx.Move(locate(c2xx.x,c2xx.y-1,c2xx.z))
			c3xx.Move(locate(c3xx.x,c3xx.y-1,c3xx.z))
			a1x.Move(locate(a1x.x,a1x.y-1,a1x.z))
			a2x.Move(locate(a2x.x,a2x.y-1,a2x.z))
			a3x.Move(locate(a3x.x,a3x.y-1,a3x.z))
			b1x.Move(locate(b1x.x,b1x.y-1,b1x.z))
			b2x.Move(locate(b2x.x,b2x.y-1,b2x.z))
			b3x.Move(locate(b3x.x,b3x.y-1,b3x.z))
			c1x.Move(locate(c1x.x,c1x.y-1,c1x.z))
			c2x.Move(locate(c2x.x,c2x.y-1,c2x.z))
			c3x.Move(locate(c3x.x,c3x.y-1,c3x.z))
			a1.Move(locate(a1.x,a1.y-1,a1.z))
			a2.Move(locate(a2.x,a2.y-1,a2.z))
			a3.Move(locate(a3.x,a3.y-1,a3.z))
			b1.Move(locate(b1.x,b1.y-1,b1.z))
			b2.Move(locate(b2.x,b2.y-1,b2.z))
			b3.Move(locate(b3.x,b3.y-1,b3.z))
			c1.Move(locate(c1.x,c1.y-1,c1.z))
			c2.Move(locate(c2.x,c2.y-1,c2.z))
			c3.Move(locate(c3.x,c3.y-1,c3.z))
			a1xxx.Move(locate(a1xxx.x,a1xxx.y-1,a1xxx.z))
			a2xxx.Move(locate(a2xxx.x,a2xxx.y-1,a2xxx.z))
			a3xxx.Move(locate(a3xxx.x,a3xxx.y-1,a3xxx.z))
			b1xxx.Move(locate(b1xxx.x,b1xxx.y-1,b1xxx.z))
			b2xxx.Move(locate(b2xxx.x,b2xxx.y-1,b2xxx.z))
			b3xxx.Move(locate(b3xxx.x,b3xxx.y-1,b3xxx.z))
			c1xxx.Move(locate(c1xxx.x,c1xxx.y-1,c1xxx.z))
			c2xxx.Move(locate(c2xxx.x,c2xxx.y-1,c2xxx.z))
			c3xxx.Move(locate(c3xxx.x,c3xxx.y-1,c3xxx.z))
			a1xxxx.Move(locate(a1xxxx.x,a1xxxx.y-1,a1xxxx.z))
			a2xxxx.Move(locate(a2xxxx.x,a2xxxx.y-1,a2xxxx.z))
			a3xxxx.Move(locate(a3xxxx.x,a3xxxx.y-1,a3xxxx.z))
			b1xxxx.Move(locate(b1xxxx.x,b1xxxx.y-1,b1xxxx.z))
			b2xxxx.Move(locate(b2xxxx.x,b2xxxx.y-1,b2xxxx.z))
			b3xxxx.Move(locate(b3xxxx.x,b3xxxx.y-1,b3xxxx.z))
			c1xxxx.Move(locate(c1xxxx.x,c1xxxx.y-1,c1xxxx.z))
			c2xxxx.Move(locate(c2xxxx.x,c2xxxx.y-1,c2xxxx.z))
			c3xxxx.Move(locate(c3xxxx.x,c3xxxx.y-1,c3xxxx.z))
		spawn(10)

			a1xx.Move(locate(a1xx.x,a1xx.y-1,a1xx.z))
			a2xx.Move(locate(a2xx.x,a2xx.y-1,a2xx.z))
			a3xx.Move(locate(a3xx.x,a3xx.y-1,a3xx.z))
			b1xx.Move(locate(b1xx.x,b1xx.y-1,b1xx.z))
			b2xx.Move(locate(b2xx.x,b2xx.y-1,b2xx.z))
			b3xx.Move(locate(b3xx.x,b3xx.y-1,b3xx.z))
			c1xx.Move(locate(c1xx.x,c1xx.y-1,c1xx.z))
			c2xx.Move(locate(c2xx.x,c2xx.y-1,c2xx.z))
			c3xx.Move(locate(c3xx.x,c3xx.y-1,c3xx.z))
			a1x.Move(locate(a1x.x,a1x.y-1,a1x.z))
			a2x.Move(locate(a2x.x,a2x.y-1,a2x.z))
			a3x.Move(locate(a3x.x,a3x.y-1,a3x.z))
			b1x.Move(locate(b1x.x,b1x.y-1,b1x.z))
			b2x.Move(locate(b2x.x,b2x.y-1,b2x.z))
			b3x.Move(locate(b3x.x,b3x.y-1,b3x.z))
			c1x.Move(locate(c1x.x,c1x.y-1,c1x.z))
			c2x.Move(locate(c2x.x,c2x.y-1,c2x.z))
			c3x.Move(locate(c3x.x,c3x.y-1,c3x.z))
			a1.Move(locate(a1.x,a1.y-1,a1.z))
			a2.Move(locate(a2.x,a2.y-1,a2.z))
			a3.Move(locate(a3.x,a3.y-1,a3.z))
			b1.Move(locate(b1.x,b1.y-1,b1.z))
			b2.Move(locate(b2.x,b2.y-1,b2.z))
			b3.Move(locate(b3.x,b3.y-1,b3.z))
			c1.Move(locate(c1.x,c1.y-1,c1.z))
			c2.Move(locate(c2.x,c2.y-1,c2.z))
			c3.Move(locate(c3.x,c3.y-1,c3.z))
			a1xxx.Move(locate(a1xxx.x,a1xxx.y-1,a1xxx.z))
			a2xxx.Move(locate(a2xxx.x,a2xxx.y-1,a2xxx.z))
			a3xxx.Move(locate(a3xxx.x,a3xxx.y-1,a3xxx.z))
			b1xxx.Move(locate(b1xxx.x,b1xxx.y-1,b1xxx.z))
			b2xxx.Move(locate(b2xxx.x,b2xxx.y-1,b2xxx.z))
			b3xxx.Move(locate(b3xxx.x,b3xxx.y-1,b3xxx.z))
			c1xxx.Move(locate(c1xxx.x,c1xxx.y-1,c1xxx.z))
			c2xxx.Move(locate(c2xxx.x,c2xxx.y-1,c2xxx.z))
			c3xxx.Move(locate(c3xxx.x,c3xxx.y-1,c3xxx.z))
			a1xxxx.Move(locate(a1xxxx.x,a1xxxx.y-1,a1xxxx.z))
			a2xxxx.Move(locate(a2xxxx.x,a2xxxx.y-1,a2xxxx.z))
			a3xxxx.Move(locate(a3xxxx.x,a3xxxx.y-1,a3xxxx.z))
			b1xxxx.Move(locate(b1xxxx.x,b1xxxx.y-1,b1xxxx.z))
			b2xxxx.Move(locate(b2xxxx.x,b2xxxx.y-1,b2xxxx.z))
			b3xxxx.Move(locate(b3xxxx.x,b3xxxx.y-1,b3xxxx.z))
			c1xxxx.Move(locate(c1xxxx.x,c1xxxx.y-1,c1xxxx.z))
			c2xxxx.Move(locate(c2xxxx.x,c2xxxx.y-1,c2xxxx.z))
			c3xxxx.Move(locate(c3xxxx.x,c3xxxx.y-1,c3xxxx.z))
		spawn(10)

			a1xx.Move(locate(a1xx.x,a1xx.y-1,a1xx.z))
			a2xx.Move(locate(a2xx.x,a2xx.y-1,a2xx.z))
			a3xx.Move(locate(a3xx.x,a3xx.y-1,a3xx.z))
			b1xx.Move(locate(b1xx.x,b1xx.y-1,b1xx.z))
			b2xx.Move(locate(b2xx.x,b2xx.y-1,b2xx.z))
			b3xx.Move(locate(b3xx.x,b3xx.y-1,b3xx.z))
			c1xx.Move(locate(c1xx.x,c1xx.y-1,c1xx.z))
			c2xx.Move(locate(c2xx.x,c2xx.y-1,c2xx.z))
			c3xx.Move(locate(c3xx.x,c3xx.y-1,c3xx.z))
			a1x.Move(locate(a1x.x,a1x.y-1,a1x.z))
			a2x.Move(locate(a2x.x,a2x.y-1,a2x.z))
			a3x.Move(locate(a3x.x,a3x.y-1,a3x.z))
			b1x.Move(locate(b1x.x,b1x.y-1,b1x.z))
			b2x.Move(locate(b2x.x,b2x.y-1,b2x.z))
			b3x.Move(locate(b3x.x,b3x.y-1,b3x.z))
			c1x.Move(locate(c1x.x,c1x.y-1,c1x.z))
			c2x.Move(locate(c2x.x,c2x.y-1,c2x.z))
			c3x.Move(locate(c3x.x,c3x.y-1,c3x.z))
			a1.Move(locate(a1.x,a1.y-1,a1.z))
			a2.Move(locate(a2.x,a2.y-1,a2.z))
			a3.Move(locate(a3.x,a3.y-1,a3.z))
			b1.Move(locate(b1.x,b1.y-1,b1.z))
			b2.Move(locate(b2.x,b2.y-1,b2.z))
			b3.Move(locate(b3.x,b3.y-1,b3.z))
			c1.Move(locate(c1.x,c1.y-1,c1.z))
			c2.Move(locate(c2.x,c2.y-1,c2.z))
			c3.Move(locate(c3.x,c3.y-1,c3.z))
			a1xxx.Move(locate(a1xxx.x,a1xxx.y-1,a1xxx.z))
			a2xxx.Move(locate(a2xxx.x,a2xxx.y-1,a2xxx.z))
			a3xxx.Move(locate(a3xxx.x,a3xxx.y-1,a3xxx.z))
			b1xxx.Move(locate(b1xxx.x,b1xxx.y-1,b1xxx.z))
			b2xxx.Move(locate(b2xxx.x,b2xxx.y-1,b2xxx.z))
			b3xxx.Move(locate(b3xxx.x,b3xxx.y-1,b3xxx.z))
			c1xxx.Move(locate(c1xxx.x,c1xxx.y-1,c1xxx.z))
			c2xxx.Move(locate(c2xxx.x,c2xxx.y-1,c2xxx.z))
			c3xxx.Move(locate(c3xxx.x,c3xxx.y-1,c3xxx.z))
			a1xxxx.Move(locate(a1xxxx.x,a1xxxx.y-1,a1xxxx.z))
			a2xxxx.Move(locate(a2xxxx.x,a2xxxx.y-1,a2xxxx.z))
			a3xxxx.Move(locate(a3xxxx.x,a3xxxx.y-1,a3xxxx.z))
			b1xxxx.Move(locate(b1xxxx.x,b1xxxx.y-1,b1xxxx.z))
			b2xxxx.Move(locate(b2xxxx.x,b2xxxx.y-1,b2xxxx.z))
			b3xxxx.Move(locate(b3xxxx.x,b3xxxx.y-1,b3xxxx.z))
			c1xxxx.Move(locate(c1xxxx.x,c1xxxx.y-1,c1xxxx.z))
			c2xxxx.Move(locate(c2xxxx.x,c2xxxx.y-1,c2xxxx.z))
			c3xxxx.Move(locate(c3xxxx.x,c3xxxx.y-1,c3xxxx.z))
		spawn(10)

			a1xx.Move(locate(a1xx.x,a1xx.y-1,a1xx.z))
			a2xx.Move(locate(a2xx.x,a2xx.y-1,a2xx.z))
			a3xx.Move(locate(a3xx.x,a3xx.y-1,a3xx.z))
			b1xx.Move(locate(b1xx.x,b1xx.y-1,b1xx.z))
			b2xx.Move(locate(b2xx.x,b2xx.y-1,b2xx.z))
			b3xx.Move(locate(b3xx.x,b3xx.y-1,b3xx.z))
			c1xx.Move(locate(c1xx.x,c1xx.y-1,c1xx.z))
			c2xx.Move(locate(c2xx.x,c2xx.y-1,c2xx.z))
			c3xx.Move(locate(c3xx.x,c3xx.y-1,c3xx.z))
			a1x.Move(locate(a1x.x,a1x.y-1,a1x.z))
			a2x.Move(locate(a2x.x,a2x.y-1,a2x.z))
			a3x.Move(locate(a3x.x,a3x.y-1,a3x.z))
			b1x.Move(locate(b1x.x,b1x.y-1,b1x.z))
			b2x.Move(locate(b2x.x,b2x.y-1,b2x.z))
			b3x.Move(locate(b3x.x,b3x.y-1,b3x.z))
			c1x.Move(locate(c1x.x,c1x.y-1,c1x.z))
			c2x.Move(locate(c2x.x,c2x.y-1,c2x.z))
			c3x.Move(locate(c3x.x,c3x.y-1,c3x.z))
			a1.Move(locate(a1.x,a1.y-1,a1.z))
			a2.Move(locate(a2.x,a2.y-1,a2.z))
			a3.Move(locate(a3.x,a3.y-1,a3.z))
			b1.Move(locate(b1.x,b1.y-1,b1.z))
			b2.Move(locate(b2.x,b2.y-1,b2.z))
			b3.Move(locate(b3.x,b3.y-1,b3.z))
			c1.Move(locate(c1.x,c1.y-1,c1.z))
			c2.Move(locate(c2.x,c2.y-1,c2.z))
			c3.Move(locate(c3.x,c3.y-1,c3.z))
			a1xxx.Move(locate(a1xxx.x,a1xxx.y-1,a1xxx.z))
			a2xxx.Move(locate(a2xxx.x,a2xxx.y-1,a2xxx.z))
			a3xxx.Move(locate(a3xxx.x,a3xxx.y-1,a3xxx.z))
			b1xxx.Move(locate(b1xxx.x,b1xxx.y-1,b1xxx.z))
			b2xxx.Move(locate(b2xxx.x,b2xxx.y-1,b2xxx.z))
			b3xxx.Move(locate(b3xxx.x,b3xxx.y-1,b3xxx.z))
			c1xxx.Move(locate(c1xxx.x,c1xxx.y-1,c1xxx.z))
			c2xxx.Move(locate(c2xxx.x,c2xxx.y-1,c2xxx.z))
			c3xxx.Move(locate(c3xxx.x,c3xxx.y-1,c3xxx.z))
			a1xxxx.Move(locate(a1xxxx.x,a1xxxx.y-1,a1xxxx.z))
			a2xxxx.Move(locate(a2xxxx.x,a2xxxx.y-1,a2xxxx.z))
			a3xxxx.Move(locate(a3xxxx.x,a3xxxx.y-1,a3xxxx.z))
			b1xxxx.Move(locate(b1xxxx.x,b1xxxx.y-1,b1xxxx.z))
			b2xxxx.Move(locate(b2xxxx.x,b2xxxx.y-1,b2xxxx.z))
			b3xxxx.Move(locate(b3xxxx.x,b3xxxx.y-1,b3xxxx.z))
			c1xxxx.Move(locate(c1xxxx.x,c1xxxx.y-1,c1xxxx.z))
			c2xxxx.Move(locate(c2xxxx.x,c2xxxx.y-1,c2xxxx.z))
			c3xxxx.Move(locate(c3xxxx.x,c3xxxx.y-1,c3xxxx.z))
		spawn(10)

			a1xx.Move(locate(a1xx.x,a1xx.y-1,a1xx.z))
			a2xx.Move(locate(a2xx.x,a2xx.y-1,a2xx.z))
			a3xx.Move(locate(a3xx.x,a3xx.y-1,a3xx.z))
			b1xx.Move(locate(b1xx.x,b1xx.y-1,b1xx.z))
			b2xx.Move(locate(b2xx.x,b2xx.y-1,b2xx.z))
			b3xx.Move(locate(b3xx.x,b3xx.y-1,b3xx.z))
			c1xx.Move(locate(c1xx.x,c1xx.y-1,c1xx.z))
			c2xx.Move(locate(c2xx.x,c2xx.y-1,c2xx.z))
			c3xx.Move(locate(c3xx.x,c3xx.y-1,c3xx.z))
			a1x.Move(locate(a1x.x,a1x.y-1,a1x.z))
			a2x.Move(locate(a2x.x,a2x.y-1,a2x.z))
			a3x.Move(locate(a3x.x,a3x.y-1,a3x.z))
			b1x.Move(locate(b1x.x,b1x.y-1,b1x.z))
			b2x.Move(locate(b2x.x,b2x.y-1,b2x.z))
			b3x.Move(locate(b3x.x,b3x.y-1,b3x.z))
			c1x.Move(locate(c1x.x,c1x.y-1,c1x.z))
			c2x.Move(locate(c2x.x,c2x.y-1,c2x.z))
			c3x.Move(locate(c3x.x,c3x.y-1,c3x.z))
			a1.Move(locate(a1.x,a1.y-1,a1.z))
			a2.Move(locate(a2.x,a2.y-1,a2.z))
			a3.Move(locate(a3.x,a3.y-1,a3.z))
			b1.Move(locate(b1.x,b1.y-1,b1.z))
			b2.Move(locate(b2.x,b2.y-1,b2.z))
			b3.Move(locate(b3.x,b3.y-1,b3.z))
			c1.Move(locate(c1.x,c1.y-1,c1.z))
			c2.Move(locate(c2.x,c2.y-1,c2.z))
			c3.Move(locate(c3.x,c3.y-1,c3.z))
			a1xxx.Move(locate(a1xxx.x,a1xxx.y-1,a1xxx.z))
			a2xxx.Move(locate(a2xxx.x,a2xxx.y-1,a2xxx.z))
			a3xxx.Move(locate(a3xxx.x,a3xxx.y-1,a3xxx.z))
			b1xxx.Move(locate(b1xxx.x,b1xxx.y-1,b1xxx.z))
			b2xxx.Move(locate(b2xxx.x,b2xxx.y-1,b2xxx.z))
			b3xxx.Move(locate(b3xxx.x,b3xxx.y-1,b3xxx.z))
			c1xxx.Move(locate(c1xxx.x,c1xxx.y-1,c1xxx.z))
			c2xxx.Move(locate(c2xxx.x,c2xxx.y-1,c2xxx.z))
			c3xxx.Move(locate(c3xxx.x,c3xxx.y-1,c3xxx.z))
			a1xxxx.Move(locate(a1xxxx.x,a1xxxx.y-1,a1xxxx.z))
			a2xxxx.Move(locate(a2xxxx.x,a2xxxx.y-1,a2xxxx.z))
			a3xxxx.Move(locate(a3xxxx.x,a3xxxx.y-1,a3xxxx.z))
			b1xxxx.Move(locate(b1xxxx.x,b1xxxx.y-1,b1xxxx.z))
			b2xxxx.Move(locate(b2xxxx.x,b2xxxx.y-1,b2xxxx.z))
			b3xxxx.Move(locate(b3xxxx.x,b3xxxx.y-1,b3xxxx.z))
			c1xxxx.Move(locate(c1xxxx.x,c1xxxx.y-1,c1xxxx.z))
			c2xxxx.Move(locate(c2xxxx.x,c2xxxx.y-1,c2xxxx.z))
			c3xxxx.Move(locate(c3xxxx.x,c3xxxx.y-1,c3xxxx.z))
		spawn(10)

			a1xx.Move(locate(a1xx.x,a1xx.y-1,a1xx.z))
			a2xx.Move(locate(a2xx.x,a2xx.y-1,a2xx.z))
			a3xx.Move(locate(a3xx.x,a3xx.y-1,a3xx.z))
			b1xx.Move(locate(b1xx.x,b1xx.y-1,b1xx.z))
			b2xx.Move(locate(b2xx.x,b2xx.y-1,b2xx.z))
			b3xx.Move(locate(b3xx.x,b3xx.y-1,b3xx.z))
			c1xx.Move(locate(c1xx.x,c1xx.y-1,c1xx.z))
			c2xx.Move(locate(c2xx.x,c2xx.y-1,c2xx.z))
			c3xx.Move(locate(c3xx.x,c3xx.y-1,c3xx.z))
			a1x.Move(locate(a1x.x,a1x.y-1,a1x.z))
			a2x.Move(locate(a2x.x,a2x.y-1,a2x.z))
			a3x.Move(locate(a3x.x,a3x.y-1,a3x.z))
			b1x.Move(locate(b1x.x,b1x.y-1,b1x.z))
			b2x.Move(locate(b2x.x,b2x.y-1,b2x.z))
			b3x.Move(locate(b3x.x,b3x.y-1,b3x.z))
			c1x.Move(locate(c1x.x,c1x.y-1,c1x.z))
			c2x.Move(locate(c2x.x,c2x.y-1,c2x.z))
			c3x.Move(locate(c3x.x,c3x.y-1,c3x.z))
			a1.Move(locate(a1.x,a1.y-1,a1.z))
			a2.Move(locate(a2.x,a2.y-1,a2.z))
			a3.Move(locate(a3.x,a3.y-1,a3.z))
			b1.Move(locate(b1.x,b1.y-1,b1.z))
			b2.Move(locate(b2.x,b2.y-1,b2.z))
			b3.Move(locate(b3.x,b3.y-1,b3.z))
			c1.Move(locate(c1.x,c1.y-1,c1.z))
			c2.Move(locate(c2.x,c2.y-1,c2.z))
			c3.Move(locate(c3.x,c3.y-1,c3.z))
			a1xxx.Move(locate(a1xxx.x,a1xxx.y-1,a1xxx.z))
			a2xxx.Move(locate(a2xxx.x,a2xxx.y-1,a2xxx.z))
			a3xxx.Move(locate(a3xxx.x,a3xxx.y-1,a3xxx.z))
			b1xxx.Move(locate(b1xxx.x,b1xxx.y-1,b1xxx.z))
			b2xxx.Move(locate(b2xxx.x,b2xxx.y-1,b2xxx.z))
			b3xxx.Move(locate(b3xxx.x,b3xxx.y-1,b3xxx.z))
			c1xxx.Move(locate(c1xxx.x,c1xxx.y-1,c1xxx.z))
			c2xxx.Move(locate(c2xxx.x,c2xxx.y-1,c2xxx.z))
			c3xxx.Move(locate(c3xxx.x,c3xxx.y-1,c3xxx.z))
			a1xxxx.Move(locate(a1xxxx.x,a1xxxx.y-1,a1xxxx.z))
			a2xxxx.Move(locate(a2xxxx.x,a2xxxx.y-1,a2xxxx.z))
			a3xxxx.Move(locate(a3xxxx.x,a3xxxx.y-1,a3xxxx.z))
			b1xxxx.Move(locate(b1xxxx.x,b1xxxx.y-1,b1xxxx.z))
			b2xxxx.Move(locate(b2xxxx.x,b2xxxx.y-1,b2xxxx.z))
			b3xxxx.Move(locate(b3xxxx.x,b3xxxx.y-1,b3xxxx.z))
			c1xxxx.Move(locate(c1xxxx.x,c1xxxx.y-1,c1xxxx.z))
			c2xxxx.Move(locate(c2xxxx.x,c2xxxx.y-1,c2xxxx.z))
			c3xxxx.Move(locate(c3xxxx.x,c3xxxx.y-1,c3xxxx.z))
		spawn(10)

			a1xx.Move(locate(a1xx.x,a1xx.y-1,a1xx.z))
			a2xx.Move(locate(a2xx.x,a2xx.y-1,a2xx.z))
			a3xx.Move(locate(a3xx.x,a3xx.y-1,a3xx.z))
			b1xx.Move(locate(b1xx.x,b1xx.y-1,b1xx.z))
			b2xx.Move(locate(b2xx.x,b2xx.y-1,b2xx.z))
			b3xx.Move(locate(b3xx.x,b3xx.y-1,b3xx.z))
			c1xx.Move(locate(c1xx.x,c1xx.y-1,c1xx.z))
			c2xx.Move(locate(c2xx.x,c2xx.y-1,c2xx.z))
			c3xx.Move(locate(c3xx.x,c3xx.y-1,c3xx.z))
			a1x.Move(locate(a1x.x,a1x.y-1,a1x.z))
			a2x.Move(locate(a2x.x,a2x.y-1,a2x.z))
			a3x.Move(locate(a3x.x,a3x.y-1,a3x.z))
			b1x.Move(locate(b1x.x,b1x.y-1,b1x.z))
			b2x.Move(locate(b2x.x,b2x.y-1,b2x.z))
			b3x.Move(locate(b3x.x,b3x.y-1,b3x.z))
			c1x.Move(locate(c1x.x,c1x.y-1,c1x.z))
			c2x.Move(locate(c2x.x,c2x.y-1,c2x.z))
			c3x.Move(locate(c3x.x,c3x.y-1,c3x.z))
			a1.Move(locate(a1.x,a1.y-1,a1.z))
			a2.Move(locate(a2.x,a2.y-1,a2.z))
			a3.Move(locate(a3.x,a3.y-1,a3.z))
			b1.Move(locate(b1.x,b1.y-1,b1.z))
			b2.Move(locate(b2.x,b2.y-1,b2.z))
			b3.Move(locate(b3.x,b3.y-1,b3.z))
			c1.Move(locate(c1.x,c1.y-1,c1.z))
			c2.Move(locate(c2.x,c2.y-1,c2.z))
			c3.Move(locate(c3.x,c3.y-1,c3.z))
			a1xxx.Move(locate(a1xxx.x,a1xxx.y-1,a1xxx.z))
			a2xxx.Move(locate(a2xxx.x,a2xxx.y-1,a2xxx.z))
			a3xxx.Move(locate(a3xxx.x,a3xxx.y-1,a3xxx.z))
			b1xxx.Move(locate(b1xxx.x,b1xxx.y-1,b1xxx.z))
			b2xxx.Move(locate(b2xxx.x,b2xxx.y-1,b2xxx.z))
			b3xxx.Move(locate(b3xxx.x,b3xxx.y-1,b3xxx.z))
			c1xxx.Move(locate(c1xxx.x,c1xxx.y-1,c1xxx.z))
			c2xxx.Move(locate(c2xxx.x,c2xxx.y-1,c2xxx.z))
			c3xxx.Move(locate(c3xxx.x,c3xxx.y-1,c3xxx.z))
			a1xxxx.Move(locate(a1xxxx.x,a1xxxx.y-1,a1xxxx.z))
			a2xxxx.Move(locate(a2xxxx.x,a2xxxx.y-1,a2xxxx.z))
			a3xxxx.Move(locate(a3xxxx.x,a3xxxx.y-1,a3xxxx.z))
			b1xxxx.Move(locate(b1xxxx.x,b1xxxx.y-1,b1xxxx.z))
			b2xxxx.Move(locate(b2xxxx.x,b2xxxx.y-1,b2xxxx.z))
			b3xxxx.Move(locate(b3xxxx.x,b3xxxx.y-1,b3xxxx.z))
			c1xxxx.Move(locate(c1xxxx.x,c1xxxx.y-1,c1xxxx.z))
			c2xxxx.Move(locate(c2xxxx.x,c2xxxx.y-1,c2xxxx.z))
			c3xxxx.Move(locate(c3xxxx.x,c3xxxx.y-1,c3xxxx.z))
			// tipo isso aki ta andando muito vai lagar o jogo conerteza

/*
			a1.Move(locate(a1.x,a1.y-1,a1.z))
			a2.Move(locate(a2.x,a2.y-1,a2.z))
			a2x.Move(locate(a2x.x,a2x.y-1,a2x.z))
			a2xx.Move(locate(a2xx.x,a2xx.y-1,a2xx.z))
			a3.Move(locate(a3.x,a3.y-1,a3.z))
			b1.Move(locate(b1.x,b1.y-1,b1.z))
			b2.Move(locate(b2.x,b2.y-1,b2.z))
			b2x.Move(locate(b2x.x,b2x.y-1,b2x.z))
			b2xx.Move(locate(b2xx.x,b2xx.y-1,b2xx.z))
			b3.Move(locate(b3.x,b3.y-1,b3.z))
			b3xx.Move(locate(b3xx.x,b3xx.y-1,b3xx.z))
			c1.Move(locate(c1.x,c1.y-1,c1.z))
			c2.Move(locate(c2.x,c2.y-1,c2.z))
			c2x.Move(locate(a1.x,a1.y-1,a1.z))
			c2xx.Move(locate(c2xx.x,c2xx.y-1,c2xx.z))
			c3.Move(locate(c3.x,c3.y-1,c3.z))
*/
// me desculpa huiona confundi aki :( vc trabalhou atoa mais trabalhou bem =x
// mauz UEHUAEUHEUh nao precisava disso tudo

		sleep(1)
		usr.antiflood = 0
		del(a1xx)
		del(a2xx)
		del(a3xx)
		del(c1xx)
		del(c2xx)
		del(c3xx)
		del(b1xx)
		del(b2xx)
		del(b3xx)
		del(a1x)
		del(a2x)
		del(a3x)
		del(c1x)
		del(c2x)
		del(c3x)
		del(b1x)
		del(b2x)
		del(b3x)
		del(a1)
		del(a2)
		del(a3)
		del(c1)
		del(c2)
		del(c3)
		del(b1)
		del(b2)
		del(b3)
		del(a1xxx)
		del(a2xxx)
		del(a3xxx)
		del(c1xxx)
		del(c2xxx)
		del(c3xxx)
		del(b1xxx)
		del(b2xxx)
		del(b3xxx)
		del(a1xxxx)
		del(a2xxxx)
		del(a3xxxx)
		del(c1xxxx)
		del(c2xxxx)
		del(c3xxxx)
		del(b1xxxx)
		del(b2xxxx)
		del(b3xxxx)
		usr.icon_state = ""



obj/haku
	a1
		icon = 'haku.dmi'
		icon_state = "1"
		density = 1
		layer = MOB_LAYER + 10
	a2
		icon = 'haku.dmi'
		icon_state = "2"
		density = 1
		layer = MOB_LAYER + 10
	a3
		icon = 'haku.dmi'
		icon_state = "3"
		density = 1
		layer = MOB_LAYER + 10
	a4
		icon = 'haku.dmi'
		icon_state = "4"
		density = 1
		layer = MOB_LAYER + 10
	a5
		icon = 'haku.dmi'
		icon_state = "5"
		density = 1
		layer = MOB_LAYER + 10
	a6
		icon = 'haku.dmi'
		icon_state = "6"
		density = 1
		layer = MOB_LAYER + 10
	z1
		icon = 'haku.dmi'
		icon_state = "z1"
		density = 1
		layer = MOB_LAYER + 10
	z3
		icon = 'haku.dmi'
		icon_state = "z3"
		density = 1
		layer = MOB_LAYER + 10
	z4
		icon = 'haku.dmi'
		icon_state = "z4"
		density = 1
		layer = MOB_LAYER + 10
	z5
		icon = 'haku.dmi'
		icon_state = "z5"
		density = 1
		layer = MOB_LAYER + 10
	z6
		icon = 'haku.dmi'
		icon_state = "z6"
		density = 1
		layer = MOB_LAYER + 10


mob/nevoa/verb/MakyouHyoushou()
	set category = "Jutsus"
	set name="Makyou Hyoushou no Jutsu"
	if(usr.stamina <= 100)
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.chakra <= 150)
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
	usr.stamina -= 100

	usr.chakra -= 150

	view(10) << "[usr.name] falou:<font color=blue><b>Makyou Hyoushou no Jutsu!"
	var/list/menu = new()
	var/list/niguem = "Niguem"
	for(var/mob/personagens/T in oview(3))
		menu += T
	for(var/mob/rounnin/X in oview(3))
		menu += X
	menu += niguem
	var/A = input("Quem você deseja atacar?", "Makyou Hyoushou no Jutsu") in menu
	var/mob/M = A
	if(M == niguem)
		usr.antiflood = 0
		..()
	else

		M.move = 0
		usr.move = 0
		usr.x = M:x
		usr.y = M:y
		usr.z = M:z
		usr.loc = locate(usr.x,usr.y,usr.z)
		usr.Move(locate(usr.loc))
		var/a1 = new/obj/haku/a1(locate(M.x-1,M.y,M.z))
		var/a2 = new/obj/haku/a2(locate(M.x,M.y,M.z))
		var/a3 = new/obj/haku/a3(locate(M.x+1,M.y,M.z))
		var/a4 = new/obj/haku/a4(locate(M.x-1,M.y+1,M.z))
		var/a5 = new/obj/haku/a5(locate(M.x,M.y+1,M.z))
		var/a6 = new/obj/haku/a6(locate(M.x+1,M.y+1,M.z))

		var/a7 = new/obj/haku/z3(locate(M.x-1,M.y,M.z))
		var/a8 = new/obj/haku/z1(locate(M.x+1,M.y,M.z))
		var/a9 = new/obj/haku/z4(locate(M.x-1,M.y+1,M.z))
		var/a10 = new/obj/haku/z5(locate(M.x,M.y+1,M.z))
		var/a11 = new/obj/haku/z6(locate(M.x+1,M.y+1,M.z))
		view(9) << sound('ff85a338.wav')
		sleep(1)
		view(9) << sound('ff85a338.wav')
		sleep(1)
		view(9) << sound('ff85a338.wav')
		sleep(1)
		view(9) << sound('ff85a338.wav')
		sleep(1)
		view(9) << sound('ff85a338.wav')
		sleep(1)
		view(9) << sound('ff85a338.wav')
		sleep(1)
		view(9) << sound('ff85a338.wav')
		sleep(1)
		view(9) << sound('ff85a338.wav')
		sleep(1)
		view(9) << sound('ff85a338.wav')
		sleep(1)
		view(9) << sound('ff85a338.wav')
		sleep(1)
		view(9) << sound('ff85a338.wav')
		sleep(1)
		view(9) << sound('ff85a338.wav')
		sleep(1)
		view(9) << sound('ff85a338.wav')
		sleep(1)
		view(9) << sound('ff85a338.wav')
		sleep(1)
		view(9) << sound('ff85a338.wav')
		sleep(1)
		view(9) << sound('ff85a338.wav')
		sleep(1)
		view(9) << sound('ff85a338.wav')
		sleep(1)
		view(9) << sound('ff85a338.wav')
		sleep(1)
		view(9) << sound('ff85a338.wav')
		sleep(1)
		view(9) << sound('ff85a338.wav')
		sleep(1)
		view(9) << sound('ff85a338.wav')
		del(a1)
		del(a2)
		del(a3)
		del(a4)
		del(a5)
		del(a6)
		del(a7)
		del(a8)
		del(a9)
		del(a11)
		del(a10)
		usr.antiflood = 0
		usr.x = M:x
		usr.y = M:y-1
		usr.z = M:z
		usr.loc = locate(usr.x,usr.y,usr.z)
		usr.Move(locate(usr.loc))
		M.move = 1
		usr.move = 1




		usr.antiflood = 0

		var/ataquex = ((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)/10)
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
			return
		var/danoso = (dano3 * 3)
		M.hp -= danoso

		s_damage(M,danoso,"black")
		M.KO()

obj/Shunshin
	Agua
		icon = 'shushin.dmi'
		icon_state = ""
		density = 0
		layer = MOB_LAYER -1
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
			if(usr.Shunshin == 1)
				for(var/obj/Shunshin/M in view(9))
					if(M.density == 0)
						usr.x = M.x
						usr.y = M.y
						usr.z = M.z
						usr.client.eye = usr.loc


mob/nevoa/verb/Shunshin()
	set category = "Jutsus"
	set name="Mizu Shunshin no Jutsu"
	if(usr.stamina <= 30)
		usr << "Você está sem energia!"
		return
	if(usr.Shunshin == 1)
		usr << "Você está usando este jutsus"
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
	if(usr.antiflood == 1)
		spawn(20)
			usr.antiflood = 0
		return
	usr.antiflood = 1
	usr.stamina -= 30

	usr.chakra -= 100

	usr.Shunshin = 1
	view(10) << "[usr.name] falou:<font color=blue><b>Mizu Shunshin no Jutsu!"
	var/a1 = new/obj/Shunshin/Agua(locate(usr.x,usr.y,usr.z))
	var/a2 = new/obj/Shunshin/Agua(locate(usr.x+6,usr.y+2,usr.z))
	var/a3 = new/obj/Shunshin/Agua(locate(usr.x-5,usr.y-8,usr.z))
	var/a4 = new/obj/Shunshin/Agua(locate(usr.x+3,usr.y-4,usr.z))
	var/a5 = new/obj/Shunshin/Agua(locate(usr.x-7,usr.y+3,usr.z))
	var/a6 = new/obj/Shunshin/Agua(locate(usr.x,usr.y+3,usr.z))
	spawn(300)
		del(a1)
		del(a2)
		del(a3)
		del(a4)
		del(a5)
		del(a6)
		usr.antiflood = 0
		usr.Shunshin = 0

