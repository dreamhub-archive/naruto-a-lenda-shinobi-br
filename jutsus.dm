mob/var
	aprendeuKage
mob/jutsus
	verb
		KageBunshin()
			set name = "Kage Bunshin no Jutsu"
			set category = "Jutsus"
			if(usr.stamina <= 100)
				usr << "Você está sem energia!"
				return
			if(usr.descansando == 1)
				usr << "Você está descansando!"
				return
			if(usr.descansando == 1)
				usr << "Você está descansando!"
				return
			if(usr.ko == 1)
				usr << "Você está agonizado!"
				return
			usr.stamina -= 100

			if((ControlePontos + InteligenciaPontos + FolegoPontos) < 500)
				usr << "Você não consegue usar o Kage Bunshin no Jutsu!"
				return
			var/clones = input(src, "Quantos clones você quer fazer?", "Kage Bushin No Jutsu", "") as num

			if(usr.chakra <= clones * 50)
				usr << "Você está sem chakra"
				return
			usr.chakra -= 50 * clones

			view(10) << "[usr.name] falou:<font color=silver>Kage Bunshin no Jutsu<b>!"
			var/b = 0

			loop
			if(b == clones)
				goto loop2
			var/lol = rand(1,2)
			if(lol == 1)
				var/x = rand(1,3)
				var/y = rand(1,3)
				var/mob/c = new/mob/personagens/clone3(locate(usr.x+x,usr.y+y,usr.z))
				c.icon = usr.icon
				c.overlays = usr.overlays
				c.name = "[usr.name] [b]"
				c.dono = usr
				c.stamina = usr.stamina
				usr.ukage = 1
			if(lol == 2)
				var/x = rand(-1,-3)
				var/y = rand(-1,-3)
				var/mob/c = new/mob/personagens/clone3(locate(usr.x+x,usr.y+y,usr.z))
				c.icon = usr.icon
				c.overlays = usr.overlays
				c.name = "[usr.name] [b]"
				c.dono = usr
				c.stamina = usr.stamina
				usr.ukage = 1
			b += 1
			goto loop
			loop2

mob/var
	comandando
	ukage
	kclone
mob/personagens
	clone3
		icon_state = ""
		density = 1
		move = 1
		kclone = 1
		clone = 1
mob/proc
	Comand()
		for(var/mob/personagens/clone3/M in world)
			if(usr.comandando == M.name)
				return M
mob
	DblClick()
		if(src.kclone == 1)
			if(dono == usr)
				dono.comandando = src.name
				return
		else
			if(usr.comandando == null)
				return
			if(usr.ukage == 0)
				return
			if(dono == usr)
				return
			else
				var/mob/K = usr.Comand()
				K.Atacark(src)
				view(9) << sound('ff85a338.wav')
mob
	proc
		Atacark(var/mob/M)
			if(src.stamina < 3)
				del(src)
				return
			if(M in view(1,src))
				..()
			else
				walk_to(src,M,1,5)
			if(istype(M, /mob/treinamento/train) && M in view(1,src))
				flick("sparfury",src)
				src.stamina -= rand(10,12)

				src.dono.ForcaExp += src.dono.xp * rand(5,9)
				src.dono.FolegoExp += src.dono.xp * rand(5,9)
				src.dono.ChakraExp += src.dono.xp * rand(5,9)
				src.dono.LevelUp()
				var/ataque = ((src.dono.VelocidadePontos + src.dono.ForcaPontos + src.dono.FolegoPontos)/10)
				var/dano1 = ataque
				var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/15)
				var/dano2 = (defesa)
				var/dano3 = (dano1 - dano2)
				s_damage(M,dano3,"black")
				if(istype(M,/mob/treinamento/train/Madeira))
					var/randomx = rand(1,20)
					if(randomx == 10)
						src << "Você axou um musgo no chão!"
						src.questmusgo += 1
				spawn(30) src.Atacark(M)
				return
			if(istype(M, /mob/personagens/humano) && M in view(1,src))
				if(M.ko == 1)
					return
				src.stamina -= rand(1,3)

				var/ataque = ((src.dono.VelocidadePontos + src.dono.ForcaPontos + src.dono.FolegoPontos)/10)
				var/dano1 = ataque
				var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/5)
				var/dano2 = (defesa)
				var/dano3 = round((dano1 - dano2))
				flick("sparhit",M)
				if(src.espada == null)
					src.espada = 0
				if(dano3 < 0)
					flick("sparfury",src)
					var/dano4 = round((ataque * 0.1))
					M.hp -= dano4

					s_damage(M,dano4,"black")
					M.KO()
					spawn(30) src.Atacark(M)
					return
				if(M.escudo == 1)
					flick("sparfury",src)
					src.chakra -= rand(3,5)

					var/danoso = (dano3 * 0.5)
					M.hp -= danoso

					s_damage(M,danoso,"black")
					M.KO()
					spawn(30) src.Atacark(M)
					return
				if(src.Jyuuken == 1)
					flick("sparfury",src)
					var/danoso = (dano3 * 3)
					M.hp -= danoso

					s_damage(M,danoso,"black")
					M.KO()
					M.chakra -= rand(1,3)

					spawn(30) src.Atacark(M)
					return
				if(src.espada == 3)
					flick("sparfury",src)
					M.stamina -= rand(1,2)

					var/danoso = round(dano3 + (dano3 * 0.10))
					M.hp -= danoso

					s_damage(M,danoso,"black")
					M.KO()
					spawn(30) src.Atacark(M)
					return
				if(src.espada == 2)
					flick("espada",src)
					M.stamina -= rand(2,3)

					var/danoso = round(dano3 + (dano3 * 0.15))
					M.hp -= danoso

					s_damage(M,danoso,"black")
					M.KO()
					spawn(30) src.Atacark(M)
					return
				if(src.espada == 1)
					flick("espada",src)
					M.stamina -= rand(1,3)

					var/danoso = round(dano3 + (dano3 * 0.5))
					M.hp -= danoso

					s_damage(M,danoso,"black")
					M.KO()
					spawn(30) src.Atacark(M)
					return
				M.hp -= dano3

				s_damage(M,dano3,"black")
				M.KO()
				var/random = rand(1,3)
				if(random == 3)
					if(dano3 < 0)
						view(6) << "[M] desvia do ataque de [src]!"
					if(dano3 < 10 && dano3 > 0)
						view(6) << "[src] ataca [M] causando um dano fraco de [dano3]! ficando com [M.hp]"
					if(dano3 < 30 && dano3 > 10)
						view(6) << "[src] ataca [M] causando um dano de [dano3]! ficando com [M.hp]"
					if(dano3 < 50 && dano3 > 30)
						view(6) << "[src] ataca [M] causando um dano de [dano3]! ficando com [M.hp]"
					if(dano3 < 100 && dano3 > 50)
						view(5) << "[src] ataca [M] causando um grande dano de [dano3] ficando com [M.hp]"
					if(dano3 > 100)
						view(6) << "[src] ataca [M] causando um imenso dano de [dano3] ficando com [M.hp]"
				spawn(30) src.Atacark(M)
				return
			if(istype(M, /mob/rounnin) && M in view(1))
				if(M.ko == 1)
					return
				src.stamina -= rand(1,3)

				var/ataque = ((src.dono.VelocidadePontos + src.dono.ForcaPontos + src.dono.FolegoPontos)/10)
				var/dano1 = ataque
				var/defesa = ((M.VelocidadePontos + M.ForcaPontos)/5)
				var/dano2 = (defesa)
				var/dano3 = round((dano1 - dano2))
				flick("sparhit",M)
				if(src.espada == null)
					src.espada = 0
				if(dano3 < 0)
					flick("sparfury",src)
					var/dano4 = round((ataque * 0.1))
					M.hp -= dano4

					s_damage(M,dano4,"black")
					M.KO()
					spawn(30) src.Atacark(M)
					return
				if(M.escudo == 1)
					flick("sparfury",src)
					src.chakra -= rand(3,5)

					var/danoso = (dano3 * 0.5)
					M.hp -= danoso

					s_damage(M,danoso,"black")
					M.KO()
					spawn(30) src.Atacark(M)
					return
				if(src.Jyuuken == 1)
					flick("sparfury",src)
					var/danoso = (dano3 * 3)
					M.hp -= danoso

					s_damage(M,danoso,"black")
					M.KO()
					M.chakra -= rand(1,3)

					spawn(30) src.Atacark(M)
					return
				if(src.espada == 3)
					flick("sparfury",src)
					M.stamina -= rand(1,2)

					var/danoso = (dano3 + (dano3 * 0.10))
					M.hp -= danoso

					s_damage(M,danoso,"black")
					M.KO()
					spawn(30) src.Atacark(M)
					return
				if(src.espada == 2)
					flick("espada",src)
					M.stamina -= rand(2,3)

					var/danoso = (dano3 + (dano3 * 0.15))
					M.hp -= danoso

					s_damage(M,danoso,"black")
					M.KO()
					spawn(30) src.Atacark(M)
					return
				if(src.espada == 1)
					flick("espada",src)
					M.stamina -= rand(1,3)

					var/danoso = (dano3 + (dano3 * 0.5))
					M.hp -= danoso

					s_damage(M,danoso,"black")
					M.KO()
					spawn(30) src.Atacark(M)
					return
				M.hp -= dano3

				s_damage(M,dano3,"black")
				M.KO()
				var/random = rand(1,3)
				if(random == 3)
					if(dano3 < 0)
						view(6) << "[M] desvia do ataque de [src]!"
					if(dano3 < 10 && dano3 > 0)
						view(6) << "[src] ataca [M] causando um dano fraco de [dano3]! ficando com [M.hp]"
					if(dano3 < 30 && dano3 > 10)
						view(6) << "[src] ataca [M] causando um dano de [dano3]! ficando com [M.hp]"
					if(dano3 < 50 && dano3 > 30)
						view(6) << "[src] ataca [M] causando um dano de [dano3]! ficando com [M.hp]"
					if(dano3 < 100 && dano3 > 50)
						view(5) << "[src] ataca [M] causando um grande dano de [dano3] ficando com [M.hp]"
					if(dano3 > 100)
						view(6) << "[src] ataca [M] causando um imenso dano de [dano3] ficando com [M.hp]"
				spawn(30) src.Atacark(M)
				return
mob/basicos/verb/Kuchyiose()
	set category = "Jutsus"
	set name="Kuchyiose No Jutsu"
	usr.gamabunta(list(usr.icon,'gammabunta1.dmi'))
mob/var/matoub
mob/Admin/verb/MatarBunshin()
	set category = "Jutsus"
	set name="Matar Bunshin"
	for(var/mob/personagens/clone/C in world)
		del(C)
mob/basicos/verb/BushinNoJutsu()
	set category = "Jutsus"
	set name="Bushin No Jutsu"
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
	if(usr.fazendo1 == 1)
		return
	usr.fazendo1 = 1
	usr.stamina -= 10

	usr.chakra -= 30

	var/clones = input(src, "Quantos clones você quer fazer?", "Bushin No Jutsu", "") as null|num
	if(((clones / 2)) < ((ControlePontos + InteligenciaPontos + FolegoPontos) / 100))
		usr.ControleExp += usr.xp * 20
		usr.ChakraExp += usr.xp * 3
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
		usr.overlays += /obj/fumaca/fumaca
		sleep(5)
		usr.overlays -= /obj/fumaca/fumaca
		usr.icon_state = ""
		if(clones == 1)
			var/mob/t = new/mob/personagens/clone(locate(usr.x,usr.y,usr.z))
			t.icon = usr.icon
			t.overlays = usr.overlays
			t.name = usr.name
			spawn((usr.ControlePontos + usr.InteligenciaPontos + usr.FolegoPontos))
				del(t)
		if(clones == 2)
			var/mob/t = new/mob/personagens/clone(locate(usr.x,usr.y,usr.z))
			t.icon = usr.icon
			t.overlays = usr.overlays
			t.name = usr.name
			spawn((usr.ControlePontos + usr.InteligenciaPontos + usr.FolegoPontos))
				del(t)
			var/mob/tt = new/mob/personagens/clone(locate(usr.x,usr.y,usr.z))
			tt.icon = usr.icon
			tt.overlays = usr.overlays
			tt.name = usr.name
			spawn((usr.ControlePontos + usr.InteligenciaPontos + usr.FolegoPontos))
				del(tt)
		if(clones == 3)
			var/mob/t = new/mob/personagens/clone(locate(usr.x,usr.y,usr.z))
			t.icon = usr.icon
			t.overlays = usr.overlays
			t.name = usr.name
			spawn((usr.ControlePontos + usr.InteligenciaPontos + usr.FolegoPontos))
				del(t)
			var/mob/tt = new/mob/personagens/clone(locate(usr.x,usr.y,usr.z))
			tt.icon = usr.icon
			tt.overlays = usr.overlays
			tt.name = usr.name
			spawn((usr.ControlePontos + usr.InteligenciaPontos + usr.FolegoPontos))
				del(tt)
			var/mob/ttt = new/mob/personagens/clone(locate(usr.x,usr.y,usr.z))
			ttt.icon = usr.icon
			ttt.overlays = usr.overlays
			ttt.name = usr.name
			spawn((usr.ControlePontos + usr.InteligenciaPontos + usr.FolegoPontos))
				del(ttt)
		if(clones == 4)
			var/mob/t = new/mob/personagens/clone(locate(usr.x,usr.y,usr.z))
			t.icon = usr.icon
			t.overlays = usr.overlays
			t.name = usr.name
			spawn((usr.ControlePontos + usr.InteligenciaPontos + usr.FolegoPontos))
				del(t)
			var/mob/tt = new/mob/personagens/clone(locate(usr.x,usr.y,usr.z))
			tt.icon = usr.icon
			tt.overlays = usr.overlays
			tt.name = usr.name
			spawn((usr.ControlePontos + usr.InteligenciaPontos + usr.FolegoPontos))
				del(tt)
			var/mob/ttt = new/mob/personagens/clone(locate(usr.x,usr.y,usr.z))
			ttt.icon = usr.icon
			ttt.overlays = usr.overlays
			ttt.name = usr.name
			spawn((usr.ControlePontos + usr.InteligenciaPontos + usr.FolegoPontos))
				del(tt)
			var/mob/tttt = new/mob/personagens/clone(locate(usr.x,usr.y,usr.z))
			tttt.icon = usr.icon
			tttt.overlays = usr.overlays
			tttt.name = usr.name
			spawn((usr.ControlePontos + usr.InteligenciaPontos + usr.FolegoPontos))
				del(ttt)
		if(clones == 5)
			var/mob/t = new/mob/personagens/clone(locate(usr.x,usr.y,usr.z))
			t.icon = usr.icon
			t.overlays = usr.overlays
			t.name = usr.name
			spawn((usr.ControlePontos + usr.InteligenciaPontos + usr.FolegoPontos))
				del(t)
			var/mob/tt = new/mob/personagens/clone(locate(usr.x,usr.y,usr.z))
			tt.icon = usr.icon
			tt.overlays = usr.overlays
			tt.name = usr.name
			spawn((usr.ControlePontos + usr.InteligenciaPontos + usr.FolegoPontos))
				del(tt)
			var/mob/ttt = new/mob/personagens/clone(locate(usr.x,usr.y,usr.z))
			ttt.icon = usr.icon
			ttt.overlays = usr.overlays
			ttt.name = usr.name
			spawn((usr.ControlePontos + usr.InteligenciaPontos + usr.FolegoPontos))
				del(ttt)
			var/mob/tttt = new/mob/personagens/clone(locate(usr.x,usr.y,usr.z))
			tttt.icon = usr.icon
			tttt.overlays = usr.overlays
			tttt.name = usr.name
			spawn((usr.ControlePontos + usr.InteligenciaPontos + usr.FolegoPontos))
				del(tttt)
			var/mob/ttttt = new/mob/personagens/clone(locate(usr.x,usr.y,usr.z))
			ttttt.icon = usr.icon
			ttttt.overlays = usr.overlays
			ttttt.name = usr.name
			spawn((usr.ControlePontos + usr.InteligenciaPontos + usr.FolegoPontos))
				del(ttttt)
		spawn(10)
		usr.fazendo1 = 0
	else
		usr.fazendo = 1
		view(10) << "[usr.name] falou:<font color=red><b>Bushin No Jutsu!"
		usr.icon_state = "selo"
		usr.overlays += /obj/selos/concentrando
		sleep(2)
		usr.overlays -= /obj/selos/concentrando
		usr.overlays += /obj/selos/tigre
		sleep(1)
		usr.overlays -= /obj/selos/tigre
		usr.overlays += /obj/selos/javali
		sleep(1)
		usr.overlays -= /obj/selos/javali
		usr.overlays += /obj/selos/boi
		sleep(1)
		usr.overlays -= /obj/selos/boi
		usr.overlays += /obj/selos/cachorro
		sleep(1)
		usr.overlays -= /obj/selos/cachorro
		usr.overlays += /obj/fumaca/fumaca
		sleep(4)
		usr.overlays -= /obj/fumaca/fumaca
		usr.icon_state = ""
		usr.fazendo1 = 0
		return
mob/personagens
	clone
		icon_state = ""
		density = 1
		golpeado = 1
		team = rgb(0,0,255)
		move = 1
		clone =1
	clone2
		icon_state = ""
		density = 1
		golpeado = 1
		team = rgb(0,0,255)
		move = 1
		clone =1
mob/personagens/clone
	New()
		..()
		spawn(15)
			andar()
		return

mob
	proc
		andar()
			if (client)
				return 1

			//step_rand(src)
			var/xrandom = rand(1,4)
			if(xrandom == 1)
				usr.Move(locate(usr.x+1,usr.y,usr.z))
			if(xrandom == 2)
				usr.Move(locate(usr.x,usr.y+1,usr.z))
			if(xrandom == 3)
				usr.Move(locate(usr.x-1,usr.y,usr.z))
			if(xrandom == 4)
				usr.Move(locate(usr.x,usr.y-1,usr.z))
			spawn(15)
				andar()
mob/basicos/verb/HengeNoJutsu()
	set category = "Jutsus"
	set name="Henge No Jutsu"
	if(usr.henge == 1)
		usr.overlays = ""
		usr.over()
		for(var/obj/itens/T in usr.contents)
			if(T.vestida == 1)
				usr.overlays += T.icon
		usr.icon = usr.iconx
		usr.henge = 0
		usr.fazendo2 = 0
		return
	if(usr.stamina <= 5)
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.chakra <= 10)
		usr << "Você está sem chakra"
		return
	if(usr.ko == 1)
		usr << "Você está agonizado!"
		return
	usr.fazendo2 = 1
	usr.stamina -= 5

	usr.chakra -= 10

	var/list/menux = new()
	for(var/mob/personagens/T in view(10))
		menux += T
	menux -= usr
	menux += "Nada"
	var/mob/M = input("Henge No Jutsu", "Jutsus") in menux
	if(M == "Nada")
		return
	view(10) << "[usr.name] falou:<font color=red><b>Henge No Jutsu!"
	usr.fazendo2 = 1
	if(((ControlePontos + InteligenciaPontos + FolegoPontos)) < 120)
		usr.ControleExp += usr.xp * 10
		usr.ChakraExp += usr.xp * 3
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
		/*spawn(300)
			usr.overlays = usr.oversold
			usr.icon = usr.iconx
			usr.henge = 0
			usr.fazendo2 = 0*/
mob/kawamiri
	madeira
		icon = 'kawarimi.dmi'
		icon_state = ""
		density = 1
		dono
		kawamiri = 1
		golpeado = 1
		var/list/toverlays
mob/basicos/verb/KawamiriNoJutsu()
	set category = "Jutsus"
	set name="Kawamiri No Jutsu"
	if(usr.kawamiri == 1)
		return
	if(usr.stamina <=5)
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
	usr.stamina -= 5

	usr.chakra -= 30

	usr.fazendo3 = 1
	if(((ControlePontos + InteligenciaPontos + FolegoPontos)) < 150)
		usr.overlays += /obj/fumaca/fumaca
		sleep(5)
		usr.overlays -= /obj/fumaca/fumaca
		usr << "Você não foi bem sucedido em seu Kawarimi No Jutsu!</font></b>"
		return
	else
		usr.ControleExp += usr.xp * 20
		usr.ChakraExp += usr.xp * 5
		usr.InteligenciaExp += usr.xp * 5
		usr.LevelUp()
		usr << "Você usou:<font color=red><b>Kawamiri No Jutsu!</font></b>"
		var/mob/t = new/mob/kawamiri/madeira(locate(usr.x,usr.y,usr.z))
		t.dono = usr.name
		t.name = usr.name
		t.icon = usr.icon
		t.overlays = usr.overlays
		t.kawamirix = 1
		t.dir = usr.dir
		var/ticon = usr.icon
		usr.overlays -= usr.overlays
		usr.icon = 'xmale.dmi'
		usr.icon_state = ""
		usr.invisibility = 1
		usr.kawamiri = 1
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
			usr.over()

mob/doton
	doryu1
		icon = 'doryu dango.dmi'
		icon_state = ""
		density = 1
		dir = 1
		Bump(var/atom/movable/O)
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
							if(dano > 200)
								O.hp -= 200


								s_damage(O,200,"black")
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
						if(dano > 200)
							O.hp -= 200


							s_damage(O,200,"black")
							del(usr)
							KO(O)
							return
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
	doryu2
		icon = 'doryu dango.dmi'
		icon_state = ""
		density = 1
		dir = 2
		Bump(atom/movable/O)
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
							if(dano > 200)
								O.hp -= 200


								s_damage(O,200,"black")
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
						if(dano > 200)
							O.hp -= 200


							s_damage(O,200,"black")
							del(usr)
							KO(O)
							return
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
	doryu3
		icon = 'doryu dango.dmi'
		icon_state = ""
		density = 1
		dir = 4
		Bump(atom/movable/O)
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
							if(dano > 200)
								O.hp -= 200


								s_damage(O,200,"black")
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
						if(dano > 200)
							O.hp -= 200


							s_damage(O,200,"black")
							del(usr)
							KO(O)
							return
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
	doryu4
		icon = 'doryu dango.dmi'
		icon_state = ""
		density = 1
		dir = 8
		Bump(atom/movable/O)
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
							if(dano > 200)
								O.hp -= 200


								s_damage(O,200,"black")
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
						if(dano > 200)
							O.hp -= 200


							s_damage(O,200,"black")
							del(usr)
							KO(O)
							return
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/basicos/verb/DotonDoryuDangoNoJutsu()
	set category = "Jutsus"
	set name="Doton Doryu Dango No Jutsu"
	if(usr.stamina <= 5)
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
	sleep(5)
	view(10) << "[usr.name] falou:<font color=#800000><b>Doton Doryu Dango No jutsu!"
	for(var/mob/personagens/S in oview(9))
		if(S.usandoSharingan3 == 1)
			S.verbs += /mob/basicos/verb/DotonDoryuDangoNoJutsu
	usr.stamina -= 5

	usr.chakra -= 30

	if(((ControlePontos + InteligenciaPontos + FolegoPontos)) < 150)
		var/randomkh = rand(1,2)
		if(randomkh == 1)
			if(usr.dir == 1)
				var/mob/doryu = new/mob/doton/doryu1(locate(usr.x,usr.y,usr.z))
				doryu.dono = usr
				if(usr.usandoSuimen == 1)
					doryu.usandoSuimen = 1
				walk(doryu,NORTH,1)
				spawn(150)
					del doryu
			if(usr.dir == 2)
				var/mob/doryu = new/mob/doton/doryu2(locate(usr.x,usr.y,usr.z))
				doryu.dono = usr
				if(usr.usandoSuimen == 1)
					doryu.usandoSuimen = 1
				walk(doryu,SOUTH,1)
				spawn(150)
					del doryu
			if(usr.dir == 4)
				var/mob/doryu = new/mob/doton/doryu3(locate(usr.x,usr.y,usr.z))
				doryu.dono = usr
				if(usr.usandoSuimen == 1)
					doryu.usandoSuimen = 1
				walk(doryu,EAST,1)
				spawn(150)
					del doryu
			if(usr.dir == 8)
				var/mob/doryu = new/mob/doton/doryu4(locate(usr.x,usr.y,usr.z))
				doryu.dono = usr
				if(usr.usandoSuimen == 1)
					doryu.usandoSuimen = 1
				walk(doryu,WEST,1)
				spawn(150)
					del doryu
		else
			return
	else
		if(usr.dir == 1)
			var/mob/doryu = new/mob/doton/doryu1(locate(usr.x,usr.y,usr.z))
			doryu.dono = usr
			if(usr.usandoSuimen == 1)
				doryu.usandoSuimen = 1
			walk(doryu,NORTH,1)
			spawn(150)
				del doryu
		if(usr.dir == 2)
			var/mob/doryu = new/mob/doton/doryu2(locate(usr.x,usr.y,usr.z))
			doryu.dono = usr
			if(usr.usandoSuimen == 1)
				doryu.usandoSuimen = 1
			walk(doryu,SOUTH,1)
			spawn(150)
				del doryu
		if(usr.dir == 4)
			var/mob/doryu = new/mob/doton/doryu3(locate(usr.x,usr.y,usr.z))
			doryu.dono = usr
			if(usr.usandoSuimen == 1)
				doryu.usandoSuimen = 1
			walk(doryu,EAST,1)
			spawn(150)
				del doryu
		if(usr.dir == 8)
			var/mob/doryu = new/mob/doton/doryu4(locate(usr.x,usr.y,usr.z))
			doryu.dono = usr
			if(usr.usandoSuimen == 1)
				doryu.usandoSuimen = 1
			walk(doryu,WEST,1)
			spawn(150)
				del doryu

mob/katon
	housenka1
		icon = 'katon.dmi'
		icon_state = "housenka"
		density = 1
		dir = 1
		Bump(atom/movable/O)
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
							if(dano > 200)
								O.hp -= 200


								s_damage(O,200,"black")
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
						if(dano > 200)
							O.hp -= 200


							s_damage(O,200,"black")
							del(usr)
							KO(O)
							return
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/katon
	housenka2
		icon = 'katon.dmi'
		icon_state = "housenka"
		density = 1
		dir = 2
		Bump(atom/movable/O)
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
							if(dano > 200)
								O.hp -= 200


								s_damage(O,200,"black")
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
						if(dano > 200)
							O.hp -= 200


							s_damage(O,200,"black")
							del(usr)
							KO(O)
							return
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/katon
	housenka3
		icon = 'katon.dmi'
		icon_state = "housenka"
		density = 1
		dir = 4
		Bump(atom/movable/O)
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
							if(dano > 200)
								O.hp -= 200


								s_damage(O,200,"black")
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
						if(dano > 200)
							O.hp -= 200


							s_damage(O,200,"black")
							del(usr)
							KO(O)
							return
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/katon
	housenka4
		icon = 'katon.dmi'
		icon_state = "housenka"
		density = 1
		dir = 8
		Bump(atom/movable/O)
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
							if(dano > 200)
								O.hp -= 200


								s_damage(O,200,"black")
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
						if(dano > 200)
							O.hp -= 200


							s_damage(O,200,"black")
							del(usr)
							KO(O)
							return
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/basicos/verb/KatonHousenkaNoJutsu()
	set category = "Jutsus"
	set name="Katon Housenka No Jutsu"
	if(usr.stamina <= 5)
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
	usr.stamina -= 5

	usr.chakra -= 30

	usr.icon_state = "selo"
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
	view(10) << "[usr.name] falou:<font color=red><b>Katon Housenka No Jutsu!"
	for(var/mob/personagens/S in oview(9))
		if(S.usandoSharingan3 == 1)
			S.verbs += /mob/basicos/verb/KatonHousenkaNoJutsu
	if(((ControlePontos + InteligenciaPontos + FolegoPontos)) < 150)
		var/randomkh = rand(1,2)
		if(randomkh == 1)
			if(usr.dir == 1)
				var/mob/doryu = new/mob/katon/housenka1(locate(usr.x,usr.y,usr.z))
				doryu.dono = usr
				if(usr.usandoSuimen == 1)
					doryu.usandoSuimen = 1
				walk(doryu,NORTH,1)
				spawn(150)
					del doryu
			if(usr.dir == 2)
				var/mob/doryu = new/mob/katon/housenka2(locate(usr.x,usr.y,usr.z))
				doryu.dono = usr
				if(usr.usandoSuimen == 1)
					doryu.usandoSuimen = 1
				walk(doryu,SOUTH,1)
				spawn(150)
					del doryu
			if(usr.dir == 4)
				var/mob/doryu = new/mob/katon/housenka3(locate(usr.x,usr.y,usr.z))
				doryu.dono = usr
				if(usr.usandoSuimen == 1)
					doryu.usandoSuimen = 1
				walk(doryu,EAST,1)
				spawn(150)
					del doryu
			if(usr.dir == 8)
				var/mob/doryu = new/mob/katon/housenka4(locate(usr.x,usr.y,usr.z))
				doryu.dono = usr
				if(usr.usandoSuimen == 1)
					doryu.usandoSuimen = 1
				walk(doryu,WEST,1)
				spawn(150)
					del doryu
		else
			return
	else
		if(usr.dir == 1)
			var/mob/doryu = new/mob/katon/housenka1(locate(usr.x,usr.y,usr.z))
			doryu.dono = usr
			if(usr.usandoSuimen == 1)
				doryu.usandoSuimen = 1
			walk(doryu,NORTH,1)
			spawn(150)
				del doryu
		if(usr.dir == 2)
			var/mob/doryu = new/mob/katon/housenka2(locate(usr.x,usr.y,usr.z))
			doryu.dono = usr
			if(usr.usandoSuimen == 1)
				doryu.usandoSuimen = 1
			walk(doryu,SOUTH,1)
			spawn(150)
				del doryu
		if(usr.dir == 4)
			var/mob/doryu = new/mob/katon/housenka3(locate(usr.x,usr.y,usr.z))
			doryu.dono = usr
			if(usr.usandoSuimen == 1)
				doryu.usandoSuimen = 1
			walk(doryu,EAST,1)
			spawn(150)
				del doryu
		if(usr.dir == 8)
			var/mob/doryu = new/mob/katon/housenka4(locate(usr.x,usr.y,usr.z))
			doryu.dono = usr
			if(usr.usandoSuimen == 1)
				doryu.usandoSuimen = 1
			walk(doryu,WEST,1)
			spawn(150)
				del doryu
mob/Konoha
	Shuriken1
		icon = 'shuriken.dmi'
		icon_state = "Shuriken"
		density = 1
		dir = 1
		Bump(atom/movable/O)
			if(istype(O, /mob/treinamento/train2))
				usr.dono.ForcaExp += usr.xp * rand(1,5)
				usr.dono.FolegoExp += usr.xp * rand(1,8)
				usr.dono.ChakraExp += usr.xp * rand(1,3)
				usr.dono.VelocidadeExp += usr.xp * rand(1,6)
				del(src)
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
							var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ForcaPontos + usr.dono.InteligenciaPontos)/100)
							var/dano2 = round((usr.dono.VelocidadePontos / 10))
							var/dano = (dano1 * dano2)
							if(dano > 150)
								O.hp -= 150


								s_damage(O,150,"black")
								del(usr)
								KO(O)
								return
							O.hp -= dano


							s_damage(O,dano,"black")
							del(usr)
							KO(O)
					else
						var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ForcaPontos + usr.dono.InteligenciaPontos)/100)
						var/dano2 = round((usr.dono.VelocidadePontos / 10))
						var/dano = (dano1 * dano2)
						if(dano > 150)
							O.hp -= 150


							s_damage(O,150,"black")
							del(usr)
							KO(O)
							return
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/Konoha
	Shuriken2
		icon = 'shuriken.dmi'
		icon_state = "Shuriken"
		density = 1
		dir = 2
		Bump(atom/movable/O)
			if(istype(O, /mob/treinamento/train2))
				usr.dono.ForcaExp += usr.xp * rand(1,5)
				usr.dono.FolegoExp += usr.xp * rand(1,8)
				usr.dono.ChakraExp += usr.xp * rand(1,3)
				usr.dono.VelocidadeExp += usr.xp * rand(1,6)
				del(src)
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
							var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ForcaPontos + usr.dono.InteligenciaPontos)/100)
							var/dano2 = round((usr.dono.VelocidadePontos / 10))
							var/dano = (dano1 * dano2)
							if(dano > 150)
								O.hp -= 150


								s_damage(O,150,"black")
								del(usr)
								KO(O)
								return
							O.hp -= dano


							s_damage(O,dano,"black")
							del(usr)
							KO(O)
					else
						var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ForcaPontos + usr.dono.InteligenciaPontos)/100)
						var/dano2 = round((usr.dono.VelocidadePontos / 10))
						var/dano = (dano1 * dano2)
						if(dano > 150)
							O.hp -= 150


							s_damage(O,150,"black")
							del(usr)
							KO(O)
							return
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/Konoha
	Shuriken3
		icon = 'shuriken.dmi'
		icon_state = "Shuriken"
		density = 1
		dir = 4
		Bump(atom/movable/O)
			if(istype(O, /mob/treinamento/train))
				usr.dono.ForcaExp += usr.xp * rand(1,5)
				usr.dono.FolegoExp += usr.xp * rand(1,8)
				usr.dono.ChakraExp += usr.xp * rand(1,3)
				usr.dono.VelocidadeExp += usr.xp * rand(1,6)
				del(src)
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
							var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ForcaPontos + usr.dono.InteligenciaPontos)/100)
							var/dano2 = round((usr.dono.VelocidadePontos / 10))
							var/dano = (dano1 * dano2)
							if(dano > 150)
								O.hp -= 150


								s_damage(O,150,"black")
								del(usr)
								KO(O)
								return
							O.hp -= dano


							s_damage(O,dano,"black")
							del(usr)
							KO(O)
					else
						var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ForcaPontos + usr.dono.InteligenciaPontos)/100)
						var/dano2 = round((usr.dono.VelocidadePontos / 10))
						var/dano = (dano1 * dano2)
						if(dano > 150)
							O.hp -= 150


							s_damage(O,150,"black")
							del(usr)
							KO(O)
							return
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/Konoha
	Shuriken4
		icon = 'shuriken.dmi'
		icon_state = "Shuriken"
		density = 1
		dir = 8
		Bump(atom/movable/O)
			if(istype(O, /mob/treinamento/train2))
				usr.dono.ForcaExp += usr.xp * rand(1,5)
				usr.dono.FolegoExp += usr.xp * rand(1,8)
				usr.dono.ChakraExp += usr.xp * rand(1,3)
				usr.dono.VelocidadeExp += usr.xp * rand(1,6)
				del(src)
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
							var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ForcaPontos + usr.dono.InteligenciaPontos)/100)
							var/dano2 = round((usr.dono.VelocidadePontos / 10))
							var/dano = (dano1 * dano2)
							if(dano > 150)
								O.hp -= 150


								s_damage(O,150,"black")
								del(usr)
								KO(O)
								return
							O.hp -= dano


							s_damage(O,dano,"black")
							del(usr)
							KO(O)
					else
						var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ForcaPontos + usr.dono.InteligenciaPontos)/100)
						var/dano2 = round((usr.dono.VelocidadePontos / 10))
						var/dano = (dano1 * dano2)
						if(dano > 150)
							O.hp -= 150


							s_damage(O,150,"black")
							del(usr)
							KO(O)
							return
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/Konoha
	Kunai1
		icon = 'Kunai.dmi'
		icon_state = ""
		density = 1
		dir = 1
		Bump(atom/movable/O)
			if(istype(O, /mob/treinamento/train2))
				usr.dono.ForcaExp += usr.xp * rand(1,5)
				usr.dono.FolegoExp += usr.xp * rand(1,8)
				usr.dono.ChakraExp += usr.xp * rand(1,3)
				usr.dono.VelocidadeExp += usr.xp * rand(1,6)
				del(src)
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
							var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ForcaPontos + usr.dono.InteligenciaPontos)/100)
							var/dano2 = round((usr.dono.VelocidadePontos / 10))
							var/dano = (dano1 * dano2)
							if(dano > 150)
								O.hp -= 150


								s_damage(O,150,"black")
								del(usr)
								KO(O)
								return
							O.hp -= dano


							s_damage(O,dano,"black")
							del(usr)
							KO(O)
					else
						var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ForcaPontos + usr.dono.InteligenciaPontos)/100)
						var/dano2 = round((usr.dono.VelocidadePontos / 10))
						var/dano = (dano1 * dano2)
						if(dano > 150)
							O.hp -= 150


							s_damage(O,150,"black")
							del(usr)
							KO(O)
							return
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/Konoha
	Kunai2
		icon = 'Kunai.dmi'
		icon_state = ""
		density = 1
		dir = 2
		Bump(atom/movable/O)
			if(istype(O, /mob/treinamento/train2))
				usr.dono.ForcaExp += usr.xp * rand(1,5)
				usr.dono.FolegoExp += usr.xp * rand(1,8)
				usr.dono.ChakraExp += usr.xp * rand(1,3)
				usr.dono.VelocidadeExp += usr.xp * rand(1,6)
				del(src)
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
							var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ForcaPontos + usr.dono.InteligenciaPontos)/100)
							var/dano2 = round((usr.dono.VelocidadePontos / 10))
							var/dano = (dano1 * dano2)
							if(dano > 150)
								O.hp -= 150


								s_damage(O,150,"black")
								del(usr)
								KO(O)
								return
							O.hp -= dano


							s_damage(O,dano,"black")
							del(usr)
							KO(O)
					else
						var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ForcaPontos + usr.dono.InteligenciaPontos)/100)
						var/dano2 = round((usr.dono.VelocidadePontos / 10))
						var/dano = (dano1 * dano2)
						if(dano > 150)
							O.hp -= 150


							s_damage(O,150,"black")
							del(usr)
							KO(O)
							return
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/Konoha
	Kunai3
		icon = 'Kunai.dmi'
		icon_state = ""
		density = 1
		dir = 4
		Bump(atom/movable/O)
			if(istype(O, /mob/treinamento/train2))
				usr.dono.ForcaExp += usr.xp * rand(1,5)
				usr.dono.FolegoExp += usr.xp * rand(1,8)
				usr.dono.ChakraExp += usr.xp * rand(1,3)
				usr.dono.VelocidadeExp += usr.xp * rand(1,6)
				del(src)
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
							var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ForcaPontos + usr.dono.InteligenciaPontos)/100)
							var/dano2 = round((usr.dono.VelocidadePontos / 10))
							var/dano = (dano1 * dano2)
							if(dano > 150)
								O.hp -= 150


								s_damage(O,150,"black")
								del(usr)
								KO(O)
								return
							O.hp -= dano


							s_damage(O,dano,"black")
							del(usr)
							KO(O)
					else
						var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ForcaPontos + usr.dono.InteligenciaPontos)/100)
						var/dano2 = round((usr.dono.VelocidadePontos / 10))
						var/dano = (dano1 * dano2)
						if(dano > 150)
							O.hp -= 150


							s_damage(O,150,"black")
							del(usr)
							KO(O)
							return
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/Konoha
	Kunai4
		icon = 'Kunai.dmi'
		icon_state = ""
		density = 1
		dir = 8
		Bump(atom/movable/O)
			if(istype(O, /mob/treinamento/train2))
				usr.dono.ForcaExp += usr.xp * rand(1,5)
				usr.dono.FolegoExp += usr.xp * rand(1,8)
				usr.dono.ChakraExp += usr.xp * rand(1,3)
				usr.dono.VelocidadeExp += usr.xp * rand(1,6)
				del(src)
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
							var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ForcaPontos + usr.dono.InteligenciaPontos)/100)
							var/dano2 = round((usr.dono.VelocidadePontos / 10))
							var/dano = (dano1 * dano2)
							if(dano > 150)
								O.hp -= 150


								s_damage(O,150,"black")
								del(usr)
								KO(O)
								return
							O.hp -= dano


							s_damage(O,dano,"black")
							del(usr)
							KO(O)
					else
						var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ForcaPontos + usr.dono.InteligenciaPontos)/100)
						var/dano2 = round((usr.dono.VelocidadePontos / 10))
						var/dano = (dano1 * dano2)
						if(dano > 150)
							O.hp -= 150


							s_damage(O,150,"black")
							del(usr)
							KO(O)
							return
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/Konoha
	FShuriken1
		icon = 'fumma_shuriken.dmi'
		icon_state = ""
		density = 1
		dir = 1
		Bump(atom/movable/O)
			if(istype(O, /mob/treinamento/train2))
				usr.dono.ForcaExp += usr.xp * rand(1,5)
				usr.dono.FolegoExp += usr.xp * rand(1,8)
				usr.dono.ChakraExp += usr.xp * rand(1,3)
				usr.dono.VelocidadeExp += usr.xp * rand(1,6)
				del(src)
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
							var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ForcaPontos + usr.dono.InteligenciaPontos)/100)
							var/dano2 = round((usr.dono.VelocidadePontos / 10))
							var/dano = (dano1 * dano2)
							if(dano > 150)
								O.hp -= 150


								s_damage(O,150,"black")
								del(usr)
								KO(O)
								return
							O.hp -= dano


							s_damage(O,dano,"black")
							del(usr)
							KO(O)
					else
						var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ForcaPontos + usr.dono.InteligenciaPontos)/100)
						var/dano2 = round((usr.dono.VelocidadePontos / 10))
						var/dano = (dano1 * dano2)
						if(dano > 150)
							O.hp -= 150


							s_damage(O,150,"black")
							del(usr)
							KO(O)
							return
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/Konoha
	FShuriken2
		icon = 'fumma_shuriken.dmi'
		icon_state = ""
		density = 1
		dir = 2
		Bump(atom/movable/O)
			if(istype(O, /mob/treinamento/train2))
				usr.dono.ForcaExp += usr.xp * rand(1,5)
				usr.dono.FolegoExp += usr.xp * rand(1,8)
				usr.dono.ChakraExp += usr.xp * rand(1,3)
				usr.dono.VelocidadeExp += usr.xp * rand(1,6)
				del(src)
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
							var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ForcaPontos + usr.dono.InteligenciaPontos)/100)
							var/dano2 = round((usr.dono.VelocidadePontos / 10))
							var/dano = (dano1 * dano2)
							if(dano > 150)
								O.hp -= 150


								s_damage(O,150,"black")
								del(usr)
								KO(O)
								return
							O.hp -= dano


							s_damage(O,dano,"black")
							del(usr)
							KO(O)
					else
						var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ForcaPontos + usr.dono.InteligenciaPontos)/100)
						var/dano2 = round((usr.dono.VelocidadePontos / 10))
						var/dano = (dano1 * dano2)
						if(dano > 150)
							O.hp -= 150


							s_damage(O,150,"black")
							del(usr)
							KO(O)
							return
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/Konoha
	FShuriken3
		icon = 'fumma_shuriken.dmi'
		icon_state = ""
		density = 1
		dir = 4
		Bump(atom/movable/O)
			if(istype(O, /mob/treinamento/train2))
				usr.dono.ForcaExp += usr.xp * rand(1,5)
				usr.dono.FolegoExp += usr.xp * rand(1,8)
				usr.dono.ChakraExp += usr.xp * rand(1,3)
				usr.dono.VelocidadeExp += usr.xp * rand(1,6)
				del(src)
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
							var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ForcaPontos + usr.dono.InteligenciaPontos)/100)
							var/dano2 = round((usr.dono.VelocidadePontos / 10))
							var/dano = (dano1 * dano2)
							if(dano > 150)
								O.hp -= 150
								s_damage(O,150,"black")


								del(usr)
								KO(O)
								return
							O.hp -= dano
							s_damage(O,dano,"black")


							del(usr)
							KO(O)
					else
						var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ForcaPontos + usr.dono.InteligenciaPontos)/100)
						var/dano2 = round((usr.dono.VelocidadePontos / 10))
						var/dano = (dano1 * dano2)
						if(dano > 150)
							O.hp -= 150


							s_damage(O,150,"black")
							del(usr)
							KO(O)
							return
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/Konoha
	FShuriken4
		icon = 'fumma_shuriken.dmi'
		icon_state = ""
		density = 1
		dir = 8
		Bump(atom/movable/O)
			if(istype(O, /mob/treinamento/train2))
				usr.dono.ForcaExp += usr.xp * rand(1,5)
				usr.dono.FolegoExp += usr.xp * rand(1,8)
				usr.dono.ChakraExp += usr.xp * rand(1,3)
				usr.dono.VelocidadeExp += usr.xp * rand(1,6)
				del(src)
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
							var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ForcaPontos + usr.dono.InteligenciaPontos)/100)
							var/dano2 = round((usr.dono.VelocidadePontos / 10))
							var/dano = (dano1 * dano2)
							if(dano > 150)
								O.hp -= 150


								s_damage(O,150,"black")
								del(usr)
								KO(O)
								return
							O.hp -= dano


							s_damage(O,dano,"black")
							del(usr)
							KO(O)
					else
						var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ForcaPontos + usr.dono.InteligenciaPontos)/100)
						var/dano2 = round((usr.dono.VelocidadePontos / 10))
						var/dano = (dano1 * dano2)
						if(dano > 150)
							O.hp -= 150


							s_damage(O,150,"black")
							del(usr)
							KO(O)
							return
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)

mob/Konoha
	Agulhas1
		icon = 'agulhas.dmi'
		icon_state = ""
		density = 1
		dir = 1
		Bump(atom/movable/O)
			if(istype(O, /mob/treinamento/train2))
				usr.dono.ForcaExp += usr.xp * rand(1,5)
				usr.dono.FolegoExp += usr.xp * rand(1,8)
				usr.dono.ChakraExp += usr.xp * rand(1,3)
				usr.dono.VelocidadeExp += usr.xp * rand(1,6)
				del(src)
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
							O.move = 0
							spawn(20)
								O.move = 1
							var/danoso = rand(1,3)
							O.hp -= danoso


							s_damage(O,danoso,"black")
							del(usr)
							KO(O)
					else
						O.move = 0
						spawn(20)
							O.move = 1
						var/danoso = rand(1,3)
						O.hp -= danoso


						s_damage(O,danoso,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/Konoha
	Agulhas2
		icon = 'agulhas.dmi'
		icon_state = ""
		density = 1
		dir = 2
		Bump(atom/movable/O)
			if(istype(O, /mob/treinamento/train2))
				usr.dono.ForcaExp += usr.xp * rand(1,5)
				usr.dono.FolegoExp += usr.xp * rand(1,8)
				usr.dono.ChakraExp += usr.xp * rand(1,3)
				usr.dono.VelocidadeExp += usr.xp * rand(1,6)
				del(src)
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
							O.move = 0
							spawn(20)
								O.move = 1
							var/danoso = rand(1,3)
							O.hp -= danoso


							s_damage(O,danoso,"black")
							del(usr)
							KO(O)
					else
						O.move = 0
						spawn(20)
							O.move = 1
						var/danoso = rand(1,3)
						O.hp -= danoso


						s_damage(O,danoso,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/Konoha
	Agulhas3
		icon = 'agulhas.dmi'
		icon_state = ""
		density = 1
		dir = 4
		Bump(atom/movable/O)
			if(istype(O, /mob/treinamento/train2))
				usr.dono.ForcaExp += usr.xp * rand(1,5)
				usr.dono.FolegoExp += usr.xp * rand(1,8)
				usr.dono.ChakraExp += usr.xp * rand(1,3)
				usr.dono.VelocidadeExp += usr.xp * rand(1,6)
				del(src)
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
							O.move = 0
							spawn(20)
								O.move = 1
							var/danoso = rand(1,3)
							O.hp -= danoso


							s_damage(O,danoso,"black")
							del(usr)
							KO(O)
					else
						O.move = 0
						spawn(20)
							O.move = 1
						var/danoso = rand(1,3)
						O.hp -= danoso


						s_damage(O,danoso,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/Konoha
	Agulhas4
		icon = 'agulhas.dmi'
		icon_state = ""
		density = 1
		dir = 8
		Bump(atom/movable/O)
			if(istype(O, /mob/treinamento/train2))
				usr.dono.ForcaExp += usr.xp * rand(1,5)
				usr.dono.FolegoExp += usr.xp * rand(1,8)
				usr.dono.ChakraExp += usr.xp * rand(1,3)
				usr.dono.VelocidadeExp += usr.xp * rand(1,6)
				del(src)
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
							O.move = 0
							spawn(20)
								O.move = 1
							var/danoso = rand(1,3)
							O.hp -= danoso


							s_damage(O,danoso,"black")
							del(usr)
							KO(O)
					else
						O.move = 0
						spawn(20)
							O.move = 1
						var/danoso = rand(1,3)
						O.hp -= danoso


						s_damage(O,danoso,"black")
						del(usr)
						KO(O)
			else
				del(usr)


mob/basicos/verb/KonohaShurikenNoJutsu()
	set category = "Jutsus"
	set name="Konoha Shuriken No Jutsu"
	if(usr.stamina <=5)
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
	usr.stamina -= 5

	usr.chakra -= 30

	sleep(10)
	view(10) << "[usr.name] falou:<font color=green><b> Konoha Shuriken No Jutsu!"
	for(var/mob/personagens/S in oview(9))
		if(S.usandoSharingan3 == 1)
			S.verbs += /mob/basicos/verb/KonohaShurikenNoJutsu
	if(((ControlePontos + InteligenciaPontos + FolegoPontos)) < 150)
		var/randomkh = rand(1,2)
		if(randomkh == 1)
			if(usr.dir == 1)
				var/mob/katon = new/mob/Konoha/Shuriken1(locate(usr.x,usr.y,usr.z))
				katon.dono = usr
				if(usr.usandoSuimen == 1)
					katon.usandoSuimen = 1
				walk(katon,NORTH,1)
				spawn(150)
					del katon
			if(usr.dir == 2)
				var/mob/katon = new/mob/Konoha/Shuriken2(locate(usr.x,usr.y,usr.z))
				katon.dono = usr
				if(usr.usandoSuimen == 1)
					katon.usandoSuimen = 1
				walk(katon,SOUTH,1)
				spawn(150)
					del katon
			if(usr.dir == 4)
				var/mob/katon = new/mob/Konoha/Shuriken3(locate(usr.x,usr.y,usr.z))
				katon.dono = usr
				if(usr.usandoSuimen == 1)
					katon.usandoSuimen = 1
				walk(katon,EAST,1)
				spawn(150)
					del katon
			if(usr.dir == 8)
				var/mob/katon = new/mob/Konoha/Shuriken4(locate(usr.x,usr.y,usr.z))
				katon.dono = usr
				if(usr.usandoSuimen == 1)
					katon.usandoSuimen = 1
				walk(katon,WEST,1)
				spawn(150)
					del katon
		else
			return
	else
		if(usr.dir == 1)
			var/mob/katon = new/mob/Konoha/Shuriken1(locate(usr.x,usr.y,usr.z))
			katon.dono = usr
			if(usr.usandoSuimen == 1)
				katon.usandoSuimen = 1
			walk(katon,NORTH,1)
			spawn(150)
				del katon
		if(usr.dir == 2)
			var/mob/katon = new/mob/Konoha/Shuriken2(locate(usr.x,usr.y,usr.z))
			katon.dono = usr
			if(usr.usandoSuimen == 1)
				katon.usandoSuimen = 1
			walk(katon,SOUTH,1)
			spawn(150)
				del katon
		if(usr.dir == 4)
			var/mob/katon = new/mob/Konoha/Shuriken3(locate(usr.x,usr.y,usr.z))
			katon.dono = usr
			if(usr.usandoSuimen == 1)
				katon.usandoSuimen = 1
			walk(katon,EAST,1)
			spawn(150)
				del katon
		if(usr.dir == 8)
			var/mob/katon = new/mob/Konoha/Shuriken4(locate(usr.x,usr.y,usr.z))
			katon.dono = usr
			if(usr.usandoSuimen == 1)
				katon.usandoSuimen = 1
			walk(katon,WEST,1)
			spawn(150)
				del katon
mob/Konoha
	raio1
		icon = 'raios.dmi'
		icon_state = ""
		density = 1
		dir = 1
		Bump(atom/movable/O)
			if(istype(O, /mob/treinamento/train2))
				usr.ForcaExp += usr.xp * rand(1,5)
				usr.FolegoExp += usr.xp * rand(1,8)
				usr.ChakraExp += usr.xp * rand(1,3)
				usr.VelocidadeExp += usr.xp * rand(1,6)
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
							var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ForcaPontos + usr.dono.InteligenciaPontos)/100)
							var/dano2 = round((usr.dono.VelocidadePontos / 10))
							var/dano = ((dano1 * dano2) * 3)
							O.hp -= dano


							s_damage(O,dano,"black")
							del(usr)
							KO(O)
					else
						var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ForcaPontos + usr.dono.InteligenciaPontos)/100)
						var/dano2 = round((usr.dono.VelocidadePontos / 10))
						var/dano = ((dano1 * dano2) * 3)
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/Konoha
	raio2
		icon = 'raios.dmi'
		icon_state = ""
		density = 1
		dir = 2
		Bump(atom/movable/O)
			if(istype(O, /mob/treinamento/train2))
				usr.ForcaExp += usr.xp * rand(1,5)
				usr.FolegoExp += usr.xp * rand(1,8)
				usr.ChakraExp += usr.xp * rand(1,3)
				usr.VelocidadeExp += usr.xp * rand(1,6)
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
							var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ForcaPontos + usr.dono.InteligenciaPontos)/100)
							var/dano2 = round((usr.dono.VelocidadePontos / 10))
							var/dano = ((dano1 * dano2) * 2)
							O.hp -= dano


							s_damage(O,dano,"black")
							del(usr)
							KO(O)
					else
						var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ForcaPontos + usr.dono.InteligenciaPontos)/100)
						var/dano2 = round((usr.dono.VelocidadePontos / 10))
						var/dano = ((dano1 * dano2) * 2)
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/Konoha
	raio3
		icon = 'raios.dmi'
		icon_state = ""
		density = 1
		dir = 4
		Bump(atom/movable/O)
			if(istype(O, /mob/treinamento/train2))
				usr.ForcaExp += usr.xp * rand(1,5)
				usr.FolegoExp += usr.xp * rand(1,8)
				usr.ChakraExp += usr.xp * rand(1,3)
				usr.VelocidadeExp += usr.xp * rand(1,6)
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
							var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ForcaPontos + usr.dono.InteligenciaPontos)/100)
							var/dano2 = round((usr.dono.VelocidadePontos / 10))
							var/dano = ((dano1 * dano2) * 2)
							O.hp -= dano


							s_damage(O,dano,"black")
							del(usr)
							KO(O)
					else
						var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ControlePontos + usr.dono.InteligenciaPontos)/100)
						var/dano2 = round((usr.dono.VelocidadePontos / 10))
						var/dano = ((dano1 * dano2) * 2)
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/Konoha
	raio4
		icon = 'raios.dmi'
		icon_state = ""
		density = 1
		dir = 8
		Bump(atom/movable/O)
			if(istype(O, /mob/treinamento/train2))
				usr.ForcaExp += usr.xp * rand(1,5)
				usr.FolegoExp += usr.xp * rand(1,8)
				usr.ChakraExp += usr.xp * rand(1,3)
				usr.VelocidadeExp += usr.xp * rand(1,6)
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
							var/dano1 = ((VelocidadePontos + ForcaPontos + FolegoPontos))
							var/dano2 = round((usr.dono.VelocidadePontos / 10))
							var/dano = ((dano1 * dano2) * 2)
							O.hp -= dano


							s_damage(O,dano,"black")
							del(usr)
							KO(O)
					else
						var/dano1 = ((VelocidadePontos + ForcaPontos + FolegoPontos))
						var/dano2 = round((usr.dono.VelocidadePontos / 10))
						var/dano = ((dano1 * dano2) * 2)
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/Konoha
	kawara1
		icon = 'kawara.dmi'
		icon_state = ""
		density = 1
		dir = 1
		Bump(atom/movable/O)
			if(istype(O, /mob/treinamento/train2))
				usr.ForcaExp += usr.xp * rand(1,5)
				usr.FolegoExp += usr.xp * rand(1,8)
				usr.ChakraExp += usr.xp * rand(1,3)
				usr.VelocidadeExp += usr.xp * rand(1,6)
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
							var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ForcaPontos + usr.dono.InteligenciaPontos)/100)
							var/dano2 = round((usr.dono.VelocidadePontos / 10))
							var/dano = ((dano1 * dano2) * 3)
							O.hp -= dano


							s_damage(O,dano,"black")
							del(usr)
							KO(O)
					else
						var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ForcaPontos + usr.dono.InteligenciaPontos)/100)
						var/dano2 = round((usr.dono.VelocidadePontos / 10))
						var/dano = ((dano1 * dano2) * 3)
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/Konoha
	kawara2
		icon = 'kawara.dmi'
		icon_state = ""
		density = 1
		dir = 2
		Bump(atom/movable/O)
			if(istype(O, /mob/treinamento/train2))
				usr.ForcaExp += usr.xp * rand(1,5)
				usr.FolegoExp += usr.xp * rand(1,8)
				usr.ChakraExp += usr.xp * rand(1,3)
				usr.VelocidadeExp += usr.xp * rand(1,6)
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
							var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ForcaPontos + usr.dono.InteligenciaPontos)/100)
							var/dano2 = round((usr.dono.VelocidadePontos / 10))
							var/dano = ((dano1 * dano2) * 3)
							O.hp -= dano


							s_damage(O,dano,"black")
							del(usr)
							KO(O)
					else
						var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ForcaPontos + usr.dono.InteligenciaPontos)/100)
						var/dano2 = round((usr.dono.VelocidadePontos / 10))
						var/dano = ((dano1 * dano2) * 3)
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/Konoha
	kawara3
		icon = 'kawara.dmi'
		icon_state = ""
		density = 1
		dir = 4
		Bump(atom/movable/O)
			if(istype(O, /mob/treinamento/train2))
				usr.ForcaExp += usr.xp * rand(1,5)
				usr.FolegoExp += usr.xp * rand(1,8)
				usr.ChakraExp += usr.xp * rand(1,3)
				usr.VelocidadeExp += usr.xp * rand(1,6)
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
							var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ForcaPontos + usr.dono.InteligenciaPontos)/100)
							var/dano2 = round((usr.dono.VelocidadePontos / 10))
							var/dano = ((dano1 * dano2) * 3)
							O.hp -= dano


							s_damage(O,dano,"black")
							del(usr)
							KO(O)
					else
						var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ControlePontos + usr.dono.InteligenciaPontos)/100)
						var/dano2 = round((usr.dono.VelocidadePontos / 10))
						var/dano = ((dano1 * dano2) * 3)
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/Konoha
	kawara4
		icon = 'kawara.dmi'
		icon_state = ""
		density = 1
		dir = 8
		Bump(atom/movable/O)
			if(istype(O, /mob/treinamento/train2))
				usr.ForcaExp += usr.xp * rand(1,5)
				usr.FolegoExp += usr.xp * rand(1,8)
				usr.ChakraExp += usr.xp * rand(1,3)
				usr.VelocidadeExp += usr.xp * rand(1,6)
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
							var/dano1 = ((VelocidadePontos + ForcaPontos + FolegoPontos))
							var/dano2 = round((usr.dono.VelocidadePontos / 10))
							var/dano = ((dano1 * dano2) * 3)
							O.hp -= dano


							s_damage(O,dano,"black")
							del(usr)
							KO(O)
					else
						var/dano1 = ((VelocidadePontos + ForcaPontos + FolegoPontos))
						var/dano2 = round((usr.dono.VelocidadePontos / 10))
						var/dano = ((dano1 * dano2) * 3)
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/basicos/verb/Raizouikazuchi()
	set category = "Jutsus"
	set name="Raizou Ikazuchi no Jutsu"
	if(usr.stamina <=5)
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
	usr.stamina -= 5

	usr.chakra -= 40

	sleep(10)
	view(10) << "[usr.name] falou:<font color=green><b> Raizou Ikazuchi no Jutsuu!"
	for(var/mob/personagens/S in oview(9))
		if(S.usandoSharingan3 == 1)
			S.verbs += /mob/basicos/verb/Raizouikazuchi
	if(((ControlePontos + InteligenciaPontos + FolegoPontos)) < 150)
		var/randomkh = rand(1,2)
		if(randomkh == 1)
			if(usr.dir == 1)
				var/mob/katon = new/mob/Konoha/raio1(locate(usr.x,usr.y,usr.z))
				katon.dono = usr
				if(usr.usandoSuimen == 1)
					katon.usandoSuimen = 1
				walk(katon,NORTH,1)
				spawn(150)
					del katon
			if(usr.dir == 2)
				var/mob/katon = new/mob/Konoha/raio2(locate(usr.x,usr.y,usr.z))
				katon.dono = usr
				if(usr.usandoSuimen == 1)
					katon.usandoSuimen = 1
				walk(katon,SOUTH,1)
				spawn(150)
					del katon
			if(usr.dir == 4)
				var/mob/katon = new/mob/Konoha/raio3(locate(usr.x,usr.y,usr.z))
				katon.dono = usr
				if(usr.usandoSuimen == 1)
					katon.usandoSuimen = 1
				walk(katon,EAST,1)
				spawn(150)
					del katon
			if(usr.dir == 8)
				var/mob/katon = new/mob/Konoha/raio4(locate(usr.x,usr.y,usr.z))
				katon.dono = usr
				if(usr.usandoSuimen == 1)
					katon.usandoSuimen = 1
				walk(katon,WEST,1)
				spawn(150)
					del katon
		else
			return
	else
		if(usr.dir == 1)
			var/mob/katon = new/mob/Konoha/raio1(locate(usr.x,usr.y,usr.z))
			katon.dono = usr
			if(usr.usandoSuimen == 1)
				katon.usandoSuimen = 1
			walk(katon,NORTH,1)
			spawn(150)
				del katon
		if(usr.dir == 2)
			var/mob/katon = new/mob/Konoha/raio2(locate(usr.x,usr.y,usr.z))
			katon.dono = usr
			if(usr.usandoSuimen == 1)
				katon.usandoSuimen = 1
			walk(katon,SOUTH,1)
			spawn(150)
				del katon
		if(usr.dir == 4)
			var/mob/katon = new/mob/Konoha/raio3(locate(usr.x,usr.y,usr.z))
			katon.dono = usr
			if(usr.usandoSuimen == 1)
				katon.usandoSuimen = 1
			walk(katon,EAST,1)
			spawn(150)
				del katon
		if(usr.dir == 8)
			var/mob/katon = new/mob/Konoha/raio4(locate(usr.x,usr.y,usr.z))
			katon.dono = usr
			if(usr.usandoSuimen == 1)
				katon.usandoSuimen = 1
			walk(katon,WEST,1)
			spawn(150)
				del katon
mob/basicos/verb/KawaraShurikenNoJutsu()
	set category = "Jutsus"
	set name="KawaraShuriken No Jutsu"
	if(usr.stamina <=5)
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
	usr.stamina -= 5

	usr.chakra -= 40

	sleep(10)
	view(10) << "[usr.name] falou:<font color=green><b> Kawara Shuriken No Jutsu!"
	for(var/mob/personagens/S in oview(9))
		if(S.usandoSharingan3 == 1)
			S.verbs += /mob/basicos/verb/KawaraShurikenNoJutsu
	if(((ControlePontos + InteligenciaPontos + FolegoPontos)) < 150)
		var/randomkh = rand(1,2)
		if(randomkh == 1)
			if(usr.dir == 1)
				var/mob/katon = new/mob/Konoha/kawara1(locate(usr.x,usr.y,usr.z))
				katon.dono = usr
				if(usr.usandoSuimen == 1)
					katon.usandoSuimen = 1
				walk(katon,NORTH,1)
				spawn(150)
					del katon
			if(usr.dir == 2)
				var/mob/katon = new/mob/Konoha/kawara2(locate(usr.x,usr.y,usr.z))
				katon.dono = usr
				if(usr.usandoSuimen == 1)
					katon.usandoSuimen = 1
				walk(katon,SOUTH,1)
				spawn(150)
					del katon
			if(usr.dir == 4)
				var/mob/katon = new/mob/Konoha/kawara3(locate(usr.x,usr.y,usr.z))
				katon.dono = usr
				if(usr.usandoSuimen == 1)
					katon.usandoSuimen = 1
				walk(katon,EAST,1)
				spawn(150)
					del katon
			if(usr.dir == 8)
				var/mob/katon = new/mob/Konoha/kawara4(locate(usr.x,usr.y,usr.z))
				katon.dono = usr
				if(usr.usandoSuimen == 1)
					katon.usandoSuimen = 1
				walk(katon,WEST,1)
				spawn(150)
					del katon
		else
			return
	else
		if(usr.dir == 1)
			var/mob/katon = new/mob/Konoha/kawara1(locate(usr.x,usr.y,usr.z))
			katon.dono = usr
			if(usr.usandoSuimen == 1)
				katon.usandoSuimen = 1
			walk(katon,NORTH,1)
			spawn(150)
				del katon
		if(usr.dir == 2)
			var/mob/katon = new/mob/Konoha/kawara2(locate(usr.x,usr.y,usr.z))
			katon.dono = usr
			if(usr.usandoSuimen == 1)
				katon.usandoSuimen = 1
			walk(katon,SOUTH,1)
			spawn(150)
				del katon
		if(usr.dir == 4)
			var/mob/katon = new/mob/Konoha/kawara3(locate(usr.x,usr.y,usr.z))
			katon.dono = usr
			if(usr.usandoSuimen == 1)
				katon.usandoSuimen = 1
			walk(katon,EAST,1)
			spawn(150)
				del katon
		if(usr.dir == 8)
			var/mob/katon = new/mob/Konoha/kawara4(locate(usr.x,usr.y,usr.z))
			katon.dono = usr
			if(usr.usandoSuimen == 1)
				katon.usandoSuimen = 1
			walk(katon,WEST,1)
			spawn(150)
				del katon
mob/basicos/verb/SuimenNoJutsu()
	set category = "Jutsus"
	set name="Suimen hokou no gyou"
	for(var/mob/personagens/S in oview(9))
		if(S.usandoSharingan3 == 1)
			S.verbs += /mob/basicos/verb/SuimenNoJutsu
	if(usr.usandoSuimen == 1)
		usr << "Você desativou o Suimen hokou no gyou!"
		usr.usandoSuimen = 0
		return
	else
		usr.usandoSuimen = 1
		usr <<	"[usr.name] falou:<font color=#00FFFF><b>Suimen hokou no gyou!"
		return
mob/var
	usandoKinibori
mob/basicos/verb/Kinibori()
	set category = "Jutsus"
	set name="Kinibori"
	for(var/mob/personagens/S in oview(9))
		if(S.usandoSharingan3 == 1)
			S.verbs += /mob/basicos/verb/Kinibori
	if(usr.usandoKinibori == 1)
		usr.usandoKinibori = 0
	else
		usr.usandoKinibori = 1
		usr <<	"[usr.name] falou:<font color=#008080><b>Kinibori!"