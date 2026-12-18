mob/var
	LOL1

mob/foda/verb/LOL1()
	set category = "Jutsus"
	set name="FODA1"
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.ko == 1)
		usr << "Você está agonizado!"
		return
	if(usr.LOL1 == 1)
		usr << "VC ja TA seu burro"
		return
	view(10) << "[usr.name] falou:<font color=silver>AAAAAAAAAAAAAAAHHHHHHHHHHHHHHHHHHHHHHHHHHH<b>!"
	if(((VelocidadePontos + ControlePontos + InteligenciaPontos)) < 2000)
		return
	flick("ROX",usr)
	usr.icon_state = "LOL"
	usr.LOL1 = 1

mob/foda/verb/LOL3()
	set category = "Jutsus"
	set name="SOCO"
	usr.espada = 3
mob/foda/verb/LOL4()
	set category = "Jutsus"
	set name="Chute"
	usr.espada = 2


mob/foda/verb/LOL2()
	set category = "Jutsus"
	set name="FODA2"
	if(usr.stamina <= 1000)
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.stamina <= 5000)
		usr << "Você está sem stamina"
		return
	if(usr.chakra <= 10000)
		usr << "Você está sem chakra"
		return
	if(usr.ko == 1)
		usr << "Você está agonizado!"
		return
	if(usr.LOL1 == 0)
		usr << "Você eEH BURRO!"
		return
	usr.icon_state = "selo"
	usr.overlays += /obj/selos/concentrando
	usr.overlays -= /obj/selos/concentrando
	usr.icon_state = ""
	view(10) << "[usr.name] falou:<font color=silver>TOMA ESSA SEU FDP NO JUTSU<b>!<font color=black>Jutsu Biba²"
	usr.chakra -= 10000

	usr.stamina -= 5000

	if(((VelocidadePontos + ControlePontos + InteligenciaPontos)) < 2000)
		return
	usr.icon_state = "jutsu"
	if(usr.dir == 1)
		for(var/mob/personagens/M in oview(9))
			if(M.x == usr.x)
				if(M.y == usr.y+1)
					Rase(M)
					return
			usr.Move(locate(usr.x,usr.y+1,usr.z))
			if(M.x == usr.x)
				if(M.y == usr.y+1)
					Rase(M)
					return
			sleep(1)
			usr.Move(locate(usr.x,usr.y+1,usr.z))
			if(M.x == usr.x)
				if(M.y == usr.y+1)
					Rase(M)
					return
			sleep(1)
			usr.Move(locate(usr.x,usr.y+1,usr.z))
			if(M.x == usr.x)
				if(M.y == usr.y+1)
					Rase(M)
					return
			sleep(1)
			usr.Move(locate(usr.x,usr.y+1,usr.z))
			if(M.x == usr.x)
				if(M.y == usr.y+1)
					Rase(M)
					return
			sleep(1)
			usr.Move(locate(usr.x,usr.y+1,usr.z))
			if(M.x == usr.x)
				if(M.y == usr.y+1)
					Rase(M)
					return
			sleep(1)
			usr.Move(locate(usr.x,usr.y+1,usr.z))
			if(M.x == usr.x)
				if(M.y == usr.y+1)
					Rase(M)
					return
			usr.icon_state = ""
			spawn(15000)
				usr.LOL1 = 0
		usr.icon_state = ""
		spawn(15000)
			usr.LOL1 = 0

	if(usr.dir == 2)
		for(var/mob/personagens/M in oview(9))
			if(M.x == usr.x)
				if(M.y == usr.y-1)
					Rase(M)
					return
			usr.Move(locate(usr.x,usr.y-1,usr.z))
			if(M.x == usr.x)
				if(M.y == usr.y-1)
					Rase(M)
					return
			sleep(1)
			usr.Move(locate(usr.x,usr.y-1,usr.z))
			if(M.x == usr.x)
				if(M.y == usr.y-1)
					Rase(M)
					return
			sleep(1)
			usr.Move(locate(usr.x,usr.y-1,usr.z))
			if(M.x == usr.x)
				if(M.y == usr.y-1)
					Rase(M)
					return
			sleep(1)
			usr.Move(locate(usr.x,usr.y-1,usr.z))
			if(M.x == usr.x)
				if(M.y == usr.y-1)
					Rase(M)
					return
			sleep(1)
			usr.Move(locate(usr.x,usr.y-1,usr.z))
			if(M.x == usr.x)
				if(M.y == usr.y-1)
					Rase(M)
					return
			sleep(1)
			usr.Move(locate(usr.x,usr.y-1,usr.z))
			if(M.x == usr.x)
				if(M.y == usr.y-1)
					Rase(M)
					return
			usr.icon_state = ""
			spawn(15000)
				usr.LOL1 = 0
		usr.icon_state = ""
		spawn(15000)
			usr.LOL1 = 0
	if(usr.dir == 4)
		for(var/mob/personagens/M in oview(9))
			if(M.y == usr.y)
				if(M.x == usr.x+1)
					Rase(M)
					return
			usr.Move(locate(usr.x+1,usr.y,usr.z))
			if(M.y == usr.y)
				if(M.x == usr.x+1)
					Rase(M)
					return
			sleep(1)
			usr.Move(locate(usr.x+1,usr.y,usr.z))
			if(M.y == usr.y)
				if(M.x == usr.x+1)
					Rase(M)
					return
			sleep(1)
			usr.Move(locate(usr.x+1,usr.y,usr.z))
			if(M.y == usr.y)
				if(M.x == usr.x+1)
					Rase(M)
					return
			sleep(1)
			usr.Move(locate(usr.x+1,usr.y,usr.z))
			if(M.y == usr.y)
				if(M.x == usr.x+1)
					Rase(M)
					return
			sleep(1)
			usr.Move(locate(usr.x+1,usr.y,usr.z))
			if(M.y == usr.y)
				if(M.x == usr.x+1)
					Rase(M)
					return
			sleep(1)
			usr.Move(locate(usr.x+1,usr.y,usr.z))
			if(M.y == usr.y)
				if(M.x == usr.x+1)
					Rase(M)
					return
			usr.icon_state = ""
			spawn(15000)
				usr.LOL1 = 0
		usr.icon_state = ""
		spawn(15000)
			usr.LOL1 = 0
	if(usr.dir == 8)
		for(var/mob/personagens/M in oview(9))
			if(M.y == usr.y)
				if(M.x == usr.x-1)
					Rase(M)
					return
			usr.Move(locate(usr.x-1,usr.y,usr.z))
			if(M.y == usr.y)
				if(M.x == usr.x-1)
					Rase(M)
					return
			sleep(1)
			usr.Move(locate(usr.x-1,usr.y,usr.z))
			if(M.y == usr.y)
				if(M.x == usr.x-1)
					Rase(M)
					return
			sleep(1)
			usr.Move(locate(usr.x-1,usr.y,usr.z))
			if(M.y == usr.y)
				if(M.x == usr.x-1)
					Rase(M)
					return
			sleep(1)
			usr.Move(locate(usr.x-1,usr.y,usr.z))
			if(M.y == usr.y)
				if(M.x == usr.x-1)
					Rase(M)
					return
			sleep(1)
			usr.Move(locate(usr.x-1,usr.y,usr.z))
			if(M.y == usr.y)
				if(M.x == usr.x-1)
					Rase(M)
					return
			sleep(1)
			usr.Move(locate(usr.x-1,usr.y,usr.z))
			if(M.y == usr.y)
				if(M.x == usr.x-1)
					Rase(M)
					return
			usr.icon_state = ""
			spawn(15000)
				usr.LOL1 = 0
		usr.icon_state = ""
		spawn(15000)
			usr.LOL1 = 0



mob
	proc
		Rase(var/mob/personagens/M)
			spawn(20)
				var/random = rand(1,5)
				if(random == 5)
					var/ataque = round((((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos) + (usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) / 2))
					var/dano1 = (ataque * 3)
					usr.hp -= dano1

					s_damage(M,dano1,"black")
					return
				usr.icon_state = ""
				usr.LOL1 = 0
				usr.stamina -= 1000

				var/ataque = round((((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos) + (usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) / 2))
				var/dano1 = (ataque * 3)
				var/defesa = ((M.VelocidadePontos + M.ControlePontos))
				var/dano2 = (defesa)
				var/dano3 = (dano1 - dano2)
				if(dano3 < 0)
					return
				if(dano3 > dano3)
					var/danoso = round(((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos) / 5))
					M.hp -= danoso

					s_damage(M,danoso,"black")
					M.KO()
					var/danoso2 = round(((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos) / 10))
					usr.hp -= danoso2

					s_damage(usr,danoso2,"black")
					usr.KO()
				var/danoso = round(dano3 * 3)
				M.hp -= danoso

				s_damage(M,danoso,"black")
				M.KO()
				var/danoso2 = round(dano3 * 1.5)
				usr.hp -= danoso2

				s_damage(usr,danoso2,"black")
				usr.KO()
				usr.icon_state = ""
				spawn(15000)
					usr.LOL1 = 0
