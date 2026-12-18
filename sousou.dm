mob/Areia/verb/SabakuKyuu()
	set category = "Jutsus"
	set name="Sabaku Kyuu"
	if(usr.stamina <= 5)
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.chakra <= 15)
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
	usr.icon_state = "sparpunch"
	usr.stamina -= rand(5)

	usr.chakra -= rand(15)

	view(10) << "[usr.name] falou:<font color=red><b>Sabaku Kyuu!"
	var/list/menux = new()
	for(var/mob/personagens/T in view(10))
		menux += T
	menux -= usr
	menux += "Nada"
	var/mob/M = input("Areia", "Jutsus") in menux
	if(M == "Nada")
		usr.antiflood = 0
		return
	if(M.kyuu == 1)
		usr << "Você ja esta fazendo o Sabaku Kyuu"
		usr.antiflood = 0
		return
	else
		var/teste = rand(1,1)
		if(teste == 1)
			var/danoso = rand(50)
			M.hp -= danoso

			s_damage(M,danoso,"black")
			M.overlays += /obj/sousou/areia
			sleep(40)
			M.overlays -= /obj/sousou/areia
			M.overlays += /obj/sousou/areia2
		if(ismob(M))
			M.move = 0
			M.kyuu = 1
			usr.antiflood = 0
/*mob/Areia/verb/SouSou()
		set category = "SabakuSousou"
		set name="Sabaku Sousou"
	if(usr.stamina <= 5)
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.chakra <= 15)
		usr << "Você está sem chakra"
		return
	if(usr.ko == 1)
		usr << "Você está agonizado!"
		return
	if(usr.kyuu == 1)
		usr << "Você Não fez o Sabaku Kyuu antes!"
		return
	view(10) << "[usr.name] falou:<font color=red><b>Sabaku Sousou!"
	sleep(10)
	usr.stamina -= 10
	usr.chakra -= 50
	if(((VelocidadePontos + ControlePontos + InteligenciaPontos)) < 10)
		return
	else
		var/teste = rand(1)
		if(teste == 1)
			sleep(17)
			M.overlays -= /obj/sousou/areia2
			M.overlays += /obj/sousou/areia3
			sleep(13)
			M.chakra -= rand(0)
			M.hp -= (10)
			M.overlays -= /obj/sousou/areia3
		usr.kyuu = 0
		else
			usr << "Você errou!"*/
obj/sousou
	areia
		icon = 'Sabaku_Kyuu.dmi'
		icon_state = "Sabaku Kyuu Prendendo"
		density = 0
		layer = MOB_LAYER + 2000
obj/sousou
	areia2
		icon = 'Sabaku_Kyuu.dmi'
		icon_state = "Sabaku Kyuu"
		density = 0
		layer = MOB_LAYER + 2000
	areia15
		icon = 'orochimaru.dmi'
		icon_state = "zanzo"
		density = 0
		layer = MOB_LAYER + 2000
