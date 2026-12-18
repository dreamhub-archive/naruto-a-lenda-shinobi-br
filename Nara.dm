mob/var
	aprendeuKageManeNoJutsu
	aprendeuKageShibariNoJutsu
mob/NPCClan
	Yong
		name = "Yong"
		icon = 'Mestres.dmi'
		icon_state = "Nara"
		DblClick()
			set src in oview(2)
			if(usr.sclan == 0 && usr.sclan == 1)
				return
			if(usr.clan != "Nara")
				return
			var/Ninjustu = ((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos))
			if(usr.aprendeuKageManeNoJutsu == 0)
				if(Ninjustu < 250)
					usr << "Você é fraco!"
					return
				usr.aprendeuKageManeNoJutsu = 1
				usr.verbs += /mob/Nara/verb/KageManeNoJutsu
				usr << "Você aprendeu Kage Mane no Jutsu!"
				return
			if(usr.aprendeuKageShibariNoJutsu == 0)
				if(Ninjustu < 500)
					usr << "Você é fraco!"
					return
				usr.aprendeuKageShibariNoJutsu = 1
				usr.verbs += /mob/Nara/verb/KageShibariNoJutsu
				usr << "Você aprendeu Kage Shibari no Jutsu!"
				return
mob/Nara/verb/KageManeNoJutsu()
	set category = "Jutsus"
	set name="Kage Mane No Jutsu"
	if(usr.stamina <= 5)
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
	if(usr.antiflood == 1)
		spawn(20)
			usr.antiflood = 0
		return
	usr.antiflood = 1
	usr.chakra -= 40

	usr.icon_state = "selo"
	usr.overlays += /obj/selos/concentrando
	sleep(3)
	usr.overlays -= /obj/selos/concentrando
	usr.overlays += /obj/fumaca/fumaca
	spawn(5)
	usr.overlays -= /obj/fumaca/fumaca
	usr.icon_state = ""
	if(((VelocidadePontos + ControlePontos + InteligenciaPontos)) < 100)
		return
	view(9) << "[usr] falou:<font color=red>Kage Mane no Jutsu"
	if(usr.usandokage == 1)
		for(var/mob/personagens/M in world)
			if(usr.dono == M && usr.usandokage == 1)
				usr.dono = ""
				M.dono = ""
				M.move = 1
				usr.usandokage = 0
				usr.underlays -= /mob/Manes2/owned
				M.underlays -= /mob/Manes2/owned
				usr.underlays -= usr.underlays
				M.underlays -= M.underlays
		return
	usr.Mane3()
	usr.chakra -= 50

	usr.antiflood = 0
	var/tempo = usr.chakra * 10
	spawn(tempo)
		usr.usandokage = 0
		for(var/mob/personagens/M in world)
			if(usr.dono == M && usr.usandokage == 1)
				usr.dono = ""
				M.dono = ""
				M.move = 1
				usr.usandokage = 0
				usr.underlays -= /mob/Manes2/owned
				M.underlays -= /mob/Manes2/owned
				usr.underlays -= usr.underlays
				M.underlays -= M.underlays

mob
	Manes2
		icon = 'Kage_shibari.dmi'
		density = 1
		phodeuse
			icon_state = "phodeuse"
			layer = MOB_LAYER + 1001
		owned
			icon_state = "owned"
			layer = MOB_LAYER + 1001
		fim
			icon_state = "fim"
			layer = MOB_LAYER + 1001
			New()
				spawn(1)
					Inicio()
					Check()
				..()
			proc
				Inicio()
					walk(src,usr.dir,1)
				Check()
					while(src)
						var/turf/T = get_step(src,src.dir)
						if(!T)
							owner.usandokage = 0
							owner.icon_state = ""
							owner.move = 1
							if(src)
								for(var/mob/O in src.Mane)
									del(O)
								del(src)
						sleep(1)
			Bump(var/mob/personagens/M)
				if(isturf(M))
					owner.usandokage = 0
					owner.icon_state = ""
					for(var/mob/O in src.Mane)
						del(O)
					del(src)
				if(ismob(M))
					owner.usandokage = 1
					owner.move = 1
					M.move = 0
					var/own = new/mob/Manes2/owned
					var/own2 = new/mob/Manes2/owned
					owner.dono = M
					owner.underlays += own2
					M.underlays += own
					M.dono = usr
					for(var/mob/O in src.Mane)
						del(O)
					del(src)

				else
					if(!ismob(M) && !isturf(M) && !isobj(M) && !isarea(M))
						owner.usandokage = 0
						owner.icon_state = ""
						owner.move = 1
						for(var/mob/O in src.Mane)
							del(O)
						del(src)
			Bump(var/mob/personagens/M)
				if(isturf(M))
					owner.usandokage = 0
					owner.icon_state = ""
					for(var/mob/O in src.Mane)
						del(O)
					del(src)
				if(ismob(M))
					owner.usandokage = 1
					owner.move = 1
					M.move = 0
					var/own = new/mob/Manes2/owned
					var/own2 = new/mob/Manes2/owned
					owner.dono = M
					owner.underlays += own2
					M.underlays += own
					M.dono = usr
					for(var/mob/O in src.Mane)
						del(O)
					del(src)

				else
					if(!ismob(M) && !isturf(M) && !isobj(M) && !isarea(M))
						owner.usandokage = 0
						owner.icon_state = ""
						owner.move = 1
						for(var/mob/O in src.Mane)
							del(O)
						del(src)


		Meio
			icon_state = "meio"
			density = 1
		Inicio
			icon_state = "inicio"
			density = 1
		enforcando
			icon_state = "enforcando"
			density = 1
	Move()
		if(istype(src,/mob/Manes2/fim))
			var/mob/Meio = new/mob/Manes2/Meio(src.loc)
			Meio.owner = src
			src.Mane.Add(Meio)
			Meio.dir = src.dir
			moved++
			if(moved == total)
				owner.usandokage = 0
				owner.icon_state = ""
				owner.move = 1
				if(src)
					for(var/mob/O in src.Mane)
						del(O)
					del(src)
		..()
		if(istype(src,/mob/Manes2/fim2))
			var/mob/Meio = new/mob/Manes2/Meio(src.loc)
			Meio.owner = src
			src.Mane.Add(Meio)
			Meio.dir = src.dir
			moved++
			if(moved == total)
				owner.usandokage = 0
				owner.icon_state = ""
				owner.move = 1
				if(src)
					for(var/mob/O in src.Mane)
						del(O)
					del(src)
		..()
mob
	proc
		Mane3()
			var/mob/Inicio = new/mob/Manes2/Inicio()
			var/mob/fim = new/mob/Manes2/fim()
			fim.Mane.Add(Inicio)
			if(usr.dir == NORTH)
				Inicio.loc = locate(usr.x,usr.y+1,usr.z)
				Inicio.dir = usr.dir
				fim.loc = locate(usr.x,usr.y+2,usr.z)
			if(usr.dir == SOUTH).
				Inicio.loc = locate(usr.x,usr.y-1,usr.z)
				Inicio.dir = usr.dir
				fim.loc = locate(usr.x,usr.y-2,usr.z)
			if(usr.dir == WEST)
				Inicio.loc = locate(usr.x-1,usr.y,usr.z)
				Inicio.dir = usr.dir
				fim.loc = locate(usr.x-2,usr.y,usr.z)
			if(usr.dir == EAST)
				Inicio.loc = locate(usr.x+1,usr.y,usr.z)
				Inicio.dir = usr.dir
				fim.loc = locate(usr.x+2,usr.y,usr.z)
			fim.total = 8
			fim.dir = usr.dir
			fim.owner = usr
mob/Nara/verb/KageShibariNoJutsu()
	set category = "Jutsus"
	set name="KageShibariNoJutsu"
	if(usr.stamina <= 5)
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
	if(usr.antiflood == 1)
		spawn(20)
			usr.antiflood = 0
		return
	usr.antiflood = 1
	usr.chakra -= 40
	usr.stamina -= 5
	usr.icon_state = "selo"
	usr.overlays += /obj/selos/concentrando
	sleep(3)
	usr.overlays -= /obj/selos/concentrando
	usr.overlays += /obj/fumaca/fumaca
	spawn(5)
	usr.overlays -= /obj/fumaca/fumaca
	usr.icon_state = ""
	if(((VelocidadePontos + ControlePontos + InteligenciaPontos)) < 250)
		return
	view(9) << "[usr] falou:<font color=red>Kage Shibari no Jutsu"
	if(usr.usandokage == 1)
		for(var/mob/personagens/M in world)
			if(usr.dono == M && usr.usandokage == 1)
				spawn(200)
					if(usr.usandokage == 1)
						if((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos) > (M.VelocidadePontos + M.ControlePontos + M.InteligenciaPontos))
							var/danoso = M.hp
							M.hp -= danoso
							s_damage(M,danoso,"black")
							M.KO()
						else
							var/danoso = round((M.hp / 2))
							M.hp -= danoso
							s_damage(M,danoso,"black")
							M.KO()


mob
	var
		usandokage = 0
		ownado

mob
	var
		mob/owner = null
		total = 0
		moved = 0
		list/Mane = list()
	Manes2
		icon = 'Kage_shibari.dmi'
		density = 1
		fim2
			icon_state = "fim"
			layer = MOB_LAYER + 1001
			New()
				spawn(1)
					Inicio()
					Check()
				..()
			proc
				Inicio()
					walk(src,usr.dir,1)
				Check()
					while(src)
						var/turf/T = get_step(src,src.dir)
						if(!T)
							owner.usandokage = 0
							owner.icon_state = ""
							owner.move = 1
							if(src)
								for(var/mob/O in src.Mane)
									del(O)
								del(src)
						sleep(1)
			Bump(atom/movable/M)
				if(isturf(M))
					owner.usandokage = 0
					owner.icon_state = ""
					owner.move = 1
					for(var/mob/O in src.Mane)
						del(O)
					del(src)
				if(ismob(M))
					owner.move = 1
					M.move = 1
					owner.dono = M
					var/fode =  new/mob/Manes2/phodeuse
					M.underlays += fode
					sleep(10)
					var/dano1 = ((owner.VelocidadePontos + owner.ControlePontos + owner.InteligenciaPontos))
					var/dano2 = round((owner.VelocidadePontos / 10))
					var/dano = (dano1 * dano2)
					var/danoso = round(dano * 20)
					M.hp -= danoso
					s_damage(M,danoso,"black")
					M.move = 1
					owner.usandokage = 0
					var/fode1 =  new/mob/Manes2/phodeuse
					var/enf =  new/mob/Manes2/enforcando
					M.underlays -= fode1
					M.underlays += enf
					sleep(5)
					var/enf1 =  new/mob/Manes2/enforcando
					M.underlays -= enf1
					usr.underlays -= usr.underlays
					M.underlays -= M.underlays
					for(var/mob/O in src.Mane)
						del(O)
					del(src)
				else
					if(!ismob(M) && !isturf(M) && !isobj(M) && !isarea(M))
						owner.usandokage = 0
						owner.icon_state = ""
						owner.move = 1
						for(var/mob/O in src.Mane)
							del(O)
						del(src)


mob
	proc
		Mane3x()
			var/mob/Inicio = new/mob/Manes2/Inicio()
			var/mob/fim = new/mob/Manes2/fim2()
			fim.Mane.Add(Inicio)
			if(usr.dir == NORTH)
				Inicio.loc = locate(usr.x,usr.y+1,usr.z)
				Inicio.dir = usr.dir
				fim.loc = locate(usr.x,usr.y+2,usr.z)
			if(usr.dir == SOUTH).
				Inicio.loc = locate(usr.x,usr.y-1,usr.z)
				Inicio.dir = usr.dir
				fim.loc = locate(usr.x,usr.y-2,usr.z)
			if(usr.dir == WEST)
				Inicio.loc = locate(usr.x-1,usr.y,usr.z)
				Inicio.dir = usr.dir
				fim.loc = locate(usr.x-2,usr.y,usr.z)
			if(usr.dir == EAST)
				Inicio.loc = locate(usr.x+1,usr.y,usr.z)
				Inicio.dir = usr.dir
				fim.loc = locate(usr.x+2,usr.y,usr.z)
			fim.total = 8
			fim.dir = usr.dir
			fim.owner = usr