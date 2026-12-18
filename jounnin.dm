obj/dragaoagua
	c1
		icon = 'dragao.dmi'
		icon_state = "c1"
		density = 1
		layer = MOB_LAYER + 100
	c2
		icon = 'dragao.dmi'
		icon_state = "c2"
		density = 1
		layer = MOB_LAYER + 100
	c3
		icon = 'dragao.dmi'
		icon_state = "c3"
		density = 1
		layer = MOB_LAYER + 100
	c4
		icon = 'dragao.dmi'
		icon_state = "c4"
		density = 1
		layer = MOB_LAYER + 100
	b1
		icon = 'dragao.dmi'
		icon_state = "b1"
		density = 1
		layer = MOB_LAYER + 100
	b2
		icon = 'dragao.dmi'
		icon_state = "b2"
		density = 1
		layer = MOB_LAYER + 100
	b3
		icon = 'dragao.dmi'
		icon_state = "b3"
		density = 1
		layer = MOB_LAYER + 100
	b4
		icon = 'dragao.dmi'
		icon_state = "b4"
		density = 1
		layer = MOB_LAYER + 100
	a1
		icon = 'dragao.dmi'
		icon_state = "a1"
		density = 1
		layer = MOB_LAYER + 100
	a2
		icon = 'dragao.dmi'
		icon_state = "a2"
		density = 1
		layer = MOB_LAYER + 100
	a3
		icon = 'dragao.dmi'
		icon_state = "a3"
		density = 1
		layer = MOB_LAYER + 100
	a4
		icon = 'dragao.dmi'
		icon_state = "a4"
		density = 1
		layer = MOB_LAYER + 100
mob/jounnin/verb/SuitonSuiryuudanNoJutsu()
	set category = "Jutsus"
	set name="Suiton Suiryuudan No Jutsu"
	if(usr.stamina <= 10)
		usr << "Você está sem energia!"
		return
	if(usr.chakra <= 50)
		usr << "Você está sem chakra!"
		return
	if(usr.ko == 1)
		usr << "Você está agonizado!"
		return
	if(usr.inagua == 0)
		return
	else
		usr.stamina -= 10

		usr.chakra -= 50

		var/a1 = new/obj/dragaoagua/a1(locate(usr.x+1,usr.y-1,usr.z))
		var/a2 = new/obj/dragaoagua/a2(locate(usr.x+2,usr.y-1,usr.z))
		var/a3 = new/obj/dragaoagua/a3(locate(usr.x+3,usr.y-1,usr.z))
		var/a4 = new/obj/dragaoagua/a4(locate(usr.x+4,usr.y-1,usr.z))
		var/b1 = new/obj/dragaoagua/b1(locate(usr.x+1,usr.y,usr.z))
		var/b2 = new/obj/dragaoagua/b2(locate(usr.x+2,usr.y,usr.z))
		var/b3 = new/obj/dragaoagua/b3(locate(usr.x+3,usr.y,usr.z))
		var/b4 = new/obj/dragaoagua/b4(locate(usr.x+4,usr.y,usr.z))
		var/c1 = new/obj/dragaoagua/c1(locate(usr.x+1,usr.y+1,usr.z))
		var/c2 = new/obj/dragaoagua/c2(locate(usr.x+2,usr.y+1,usr.z))
		var/c3 = new/obj/dragaoagua/c3(locate(usr.x+3,usr.y+1,usr.z))
		var/c4 = new/obj/dragaoagua/c4(locate(usr.x+4,usr.y+1,usr.z))
		sleep(13)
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
		for(var/mob/personagens/M in oview(6))
			if(M.x > usr.x)
				var/dano1 = ((VelocidadePontos + ControlePontos + InteligenciaPontos)/100)
				var/danoso = (dano1 * 100)
				M.hp -= danoso

				s_damage(M,danoso,"black")
mob/jounnin/verb/Zanzoken()
	set category = "Jutsus"
	set name="Teleporte Instantaneo"
	if(usr.zanzoken == 1)
		usr.zanzoken = 0
	else
		usr.zanzoken= 1