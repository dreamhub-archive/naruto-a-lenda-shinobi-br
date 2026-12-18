mob/var
	imune = 0
	aprendeuKai
	aprendeuKasumi
	aprendeuNehan
	aprendeuKori
mob/verb/Kai()
	set category = "Jutsus"
	set name="Kai"
	view(10) << "[usr.name] falou:<font color=red><b>Kai!"
	usr.imune = 1
	spawn(50)
		usr.imune = 0
mob/genjutsus/verb/KasumiJuuhanoJutsu()
	set category = "Jutsus"
	set name="Kasumi Juuha no Jutsu"
	if(usr.stamina <= 100)
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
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
	usr.stamina -= 100

	usr.chakra -= 200

	if((usr.ControlePontos + usr.InteligenciaPontos + usr.FolegoPontos) > 351)
		view(10) << "[usr.name] falou:<font color=red><b> Kasumi Juuha no Jutsu!"
		var/b = 0
		loop
		if(b < 25)
			b += 1
			var/xa = rand(-9,9)
			var/ya = rand(-9,9)
			var/mob/c = new/mob/personagens/clone(locate(usr.x+xa,usr.y+ya,usr.z))
			c.icon = usr.icon
			c.overlays = usr.overlays
			c.name = usr.name
			spawn(600)
				del(c)
			goto loop
mob/genjutsus/verb/NehanShoujanoJutsu()
	set category = "Jutsus"
	set name="Nehan Shouja no Jutsu"
	if(usr.stamina <= 100)
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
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
	usr.stamina -= 100

	usr.chakra -= 150

	if((usr.ControlePontos + usr.InteligenciaPontos + usr.FolegoPontos) > 251)
		view(10) << "[usr.name] falou:<font color=red><b>Nehan Shouja no Jutsu!"
		for(var/mob/personagens/T in oview(9))
			spawn(40)
				if(T.imune == 1)
					return
				else
					usr.move = 0
					T.client.eye = locate(600,600,2)
					spawn(300)
						T.client.eye = usr.loc
						usr.move = 1
mob/genjutsus/verb/KoriShinchuunoJutsu()
	set category = "Jutsus"
	set name="Kori Shinchuu no Jutsu"
	if(usr.stamina <= 40)
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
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
	if(usr.fazendo1 == 1)
		return
	usr.stamina -= 150

	usr.chakra -= 40

	view(10) << "[usr.name] falou:<font color=red><b>Kori Shinchuu no Jutsu!"
	var/list/menux = new()
	for(var/mob/personagens/T in oview(9))
		menux += T
	menux += "Nada"
	var/mob/M = input("Kori Shinchuu", "Jutsus") in menux
	if(M == "Nada")
		return
	else
		spawn(30)
			if(M.imune == 1)
				return
			usr.NoKori = 1
			if((usr.ControlePontos + usr.InteligenciaPontos + usr.FolegoPontos) <= 151)
				spawn(100)
					usr.NoKori = 0
					return
			if((usr.ControlePontos + usr.InteligenciaPontos + usr.FolegoPontos) <= 251)
				spawn(200)
					usr.NoKori = 0
					return
			if((usr.ControlePontos + usr.InteligenciaPontos + usr.FolegoPontos) <= 351)
				spawn(300)
					usr.NoKori = 0
					return
			if((usr.ControlePontos + usr.InteligenciaPontos + usr.FolegoPontos) <= 451)
				spawn(400)
					usr.NoKori = 0
					return
			else
				spawn(500)
					usr.NoKori = 0
					return
mob/var
	NoKori = 0