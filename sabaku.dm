mob/Areia/verb/SabakuSousou()
	set category = "Jutsus"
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
	if(usr.antiflood == 1)
		spawn(20)
			usr.antiflood = 0
		return
	usr.antiflood = 1
	usr.icon_state = ""
	usr.stamina -= rand(5)

	usr.chakra -= rand(15)

	view(10) << "[usr.name] falou:<font color=red><b>Sabaku Sousou!"
	var/list/menux = new()
	for(var/mob/personagens/T in view(5))
		menux += T
	for(var/mob/rounnin/T in view(5))
		menux += T
	menux -= usr
	menux += "Nada"
	var/mob/M = input("Areia", "Jutsus") in menux
	if(M == "Nada")
		usr.antiflood = 0
		return
	if(M.kyuu == 0)
		usr << "Você deve está fazendo o Sabaku Kyuu antes!"
		usr.antiflood = 0
		return
	else
		var/teste = rand(1,1)
		if(teste == 1)
			M.overlays -= /obj/sousou/areia2
			M.overlays += /obj/sousou/areia3
			sleep(40)
			M.overlays -= /obj/sousou/areia3
			usr.antiflood = 0
		if(ismob(M))
			M.move = 1
			M.kyuu = 0
			var/dano1 = ((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos))
			var/danoso = round((dano1 - (M.VelocidadePontos + M.ForcaPontos)/1.5))
			M.hp -= danoso

			s_damage(M,danoso,"black")
			M.KO()

obj/sousou
	areia3
		icon = 'Sabaku_Sousou.dmi'
		icon_state = "Sabaku Sousou"
		density = 0
		layer = MOB_LAYER + 1000
obj/sousou
	ama
		icon = 'Mangekyou_Amaterasu.dmi'
		icon_state = ""
		density = 0
		layer = MOB_LAYER + 1000
obj/sousou
	punchnagashi
		icon = 'ChidoriNagashi.dmi'
		icon_state = "sparpunch"
		density = 0
		layer = MOB_LAYER + 1000
obj/sousou
	tsu
		icon = 'Mangekyou_Tsukyomi.dmi'
		icon_state = ""
		density = 0
		layer = MOB_LAYER + 1000
obj/sousou
	nagashi
		icon = 'ChidoriNagashi.dmi'
		icon_state = ""
		density = 0
		layer = MOB_LAYER + 1000
obj/sousou
	bolatai
		icon = 'Itens.dmi'
		icon_state = "Tai"
		density = 0
		layer = MOB_LAYER + 1000
obj/sousou
	bolanin
		icon = 'Itens.dmi'
		icon_state = "Nin"
		density = 0
		layer = MOB_LAYER + 1000
obj/sousou
	bolagen
		icon = 'Itens.dmi'
		icon_state = "Gen"
		density = 0
		layer = MOB_LAYER + 1000