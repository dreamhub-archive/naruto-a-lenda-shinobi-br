mob/var
	usandorasengan
	usandochidori
	aprendeuRasengan
	aprendeuChidori
	aprendeudarkchidori
	usandodarkchidori
	aprendeurasenshuriken
	usandorasenshuriken
	aprendeuOodamarasengan
	usandoOodamarasengan
	aprendeusexynojutsu
	aprendeugurenrasengan
	usandogurenrasengan
	aprendeufuutonrasengan
	usandofuutonrasengan
mob/konoha/verb/Rasengan()
	set category = "Jutsus"
	if(usr.usandorasengan == 1)
		usr.overlays -= /mob/foda/Rasengan
		usr.usandorasengan = 0
		usr << "Você desativou o Rasengan!"
		spawn(50)
			usr.antiflood = 0
		return
	if(usr.usandorasenshuriken == 1)
		usr << "Você já está usando RasenShuriken!"
		return
	if(usr.usandorasengan == 1)
		usr << "Você já está usando Guren Rasengan!"
		return
	if(usr.usandoOodamarasengan == 1)
		usr << "Você já está usando Oodama Rasengan!"
		return
	if(usr.antiflood == 1)
		return
	if(usr.stamina <= (usr.maxstamina / 5))
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.chakra <= (usr.chakramax / 5))
		usr << "Você está sem chakra"
		return
	if(usr.ko == 1)
		usr << "Você está agonizado!"
		return
	else
		usr.antiflood = 1
		usr.stamina -= usr.maxstamina / 5
		usr.chakra -= usr.chakramax / 5
		usr.usandorasengan = 1
		view(10) << "[usr.name] falou:<font color=blue><b>Rasengan!"
		usr.overlays += /mob/foda/Rasengan
		tirarchakra
			if(usr.usandorasengan == 0)
				return
			if(usr.chakra < 20)
				usr << "Você não tem chakra suficiente para o Rasengan!"
				usr.overlays -= /mob/foda/Rasengan
				usr.usandorasengan = 0
				usr.antiflood = 0
				return
			else
				usr.chakra -= 20
				sleep(30)
				goto tirarchakra
		return
mob/konoha/verb/GurenRasengan()
	set name = "Guren Rasengan"
	set category = "Jutsus"
	if(usr.usandogurenrasengan == 1)
		usr.overlays -= /mob/foda/GurenRasengan
		usr.usandogurenrasengan = 0
		usr << "Você desativou o Guren Rasengan!"
		spawn(50)
			usr.antiflood = 0
		return
	if(usr.usandorasengan == 1)
		usr << "Você já está usando Rasengan!"
		return
	if(usr.usandorasenshuriken == 1)
		usr << "Você já está usando RasenShuriken!"
		return
	if(usr.usandoOodamarasengan == 1)
		usr << "Você já está usando Oodama Rasengan!"
		return
	if(usr.antiflood == 1)
		return
	if(usr.stamina <= (usr.maxstamina / 3.5))
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.chakra <= (usr.chakramax / 3.5))
		usr << "Você está sem chakra"
		return
	if(usr.ko == 1)
		usr << "Você está agonizado!"
		return
	else
		usr.antiflood = 1
		usr.stamina -= usr.maxstamina / 3.5
		usr.chakra -= usr.chakramax / 3.5
		usr.usandogurenrasengan = 1
		view(10) << "[usr.name] falou:<font color=red><b>Guren Rasengan!"
		usr.overlays += /mob/foda/GurenRasengan
		tirarchakra
			if(usr.usandogurenrasengan == 0)
				return
			if(usr.chakra < 35)
				usr << "Você não tem chakra suficiente para o Guren Rasengan!"
				usr.overlays -= /mob/foda/GurenRasengan
				usr.usandogurenrasengan = 0
				usr.antiflood = 0
				return
			else
				usr.chakra -= 35
				sleep(30)
				goto tirarchakra
		return
mob/konoha/verb/FuutonRasengan()
	set name = "Fuuton Rasengan"
	set category = "Jutsus"
	if(usr.usandofuutonrasengan == 1)
		usr.overlays -= /mob/foda/FuutonRasengan
		usr.usandofuutonrasengan = 0
		usr << "Você desativou o Fuuton Rasengan!"
		spawn(50)
			usr.antiflood = 0
		return
	if(usr.usandorasengan == 1)
		usr << "Você já está usando Rasengan!"
		return
	if(usr.usandorasenshuriken == 1)
		usr << "Você já está usando RasenShuriken!"
		return
	if(usr.usandoOodamarasengan == 1)
		usr << "Você já está usando Oodama Rasengan!"
		return
	if(usr.antiflood == 1)
		return
	if(usr.stamina <= (usr.maxstamina / 3.5))
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.chakra <= (usr.chakramax / 3.5))
		usr << "Você está sem chakra"
		return
	if(usr.ko == 1)
		usr << "Você está agonizado!"
		return
	else
		usr.antiflood = 1
		usr.stamina -= usr.maxstamina / 3.5
		usr.chakra -= usr.chakramax / 3.5
		usr.usandogurenrasengan = 1
		view(10) << "[usr.name] falou:<font color=blue><b>Fuuton Rasengan!"
		usr.overlays += /mob/foda/FuutonRasengan
		tirarchakra
			if(usr.usandogurenrasengan == 0)
				return
			if(usr.chakra < 35)
				usr << "Você não tem chakra suficiente para o Fuuton Rasengan!"
				usr.overlays -= /mob/foda/FuutonRasengan
				usr.usandogurenrasengan = 0
				usr.antiflood = 0
				return
			else
				usr.chakra -= 35
				sleep(30)
				goto tirarchakra
		return
mob/konoha/verb/RasenShuriken()
	set category = "Jutsus"
	set name = "Fuuton Rasenshuriken"
	if(usr.usandorasenshuriken == 1)
		usr.overlays -= /mob/foda/Rasenshuriken
		usr.usandorasenshuriken = 0
		usr << "Você desativou o RasenShuriken!"
		spawn(50)
			usr.antiflood = 0
		return
	if(usr.usandorasengan == 1)
		usr << "Você já está usando Rasengan!"
		return
	if(usr.usandorasengan == 1)
		usr << "Você já está usando Guren Rasengan!"
		return
	if(usr.usandoOodamarasengan == 1)
		usr << "Você já está usando Oodama Rasengan!"
		return
	if(usr.antiflood == 1)
		return
	if(usr.stamina <= (usr.maxstamina / 3))
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.chakra <= (usr.chakramax / 3))
		usr << "Você está sem chakra"
		return
	if(usr.ko == 1)
		usr << "Você está agonizado!"
		return
	else
		usr.antiflood = 1
		usr.usandorasenshuriken = 1
		usr.stamina -= usr.maxstamina / 3
		usr.chakra -= usr.chakramax / 3
		view(10) << "[usr.name] falou:<font color=white><b>Fuuton RasenShuriken!!!"
		usr.overlays += /mob/foda/Rasenshuriken
		tirarchakra
			if(usr.usandorasenshuriken == 0)
				return
			if(usr.chakra < 40)
				usr << "Você não tem chakra suficiente para o RasenShuriken!"
				usr.overlays -= /mob/foda/Rasenshuriken
				usr.usandorasenshuriken = 0
				usr.antiflood = 0
				return
			else
				usr.chakra -= 40
				sleep(30)
				goto tirarchakra
		return
mob/konoha/verb/OodamaRasengan()
	set name = "Oodama Rasengan"
	set category = "Jutsus"
	if(usr.usandoOodamarasengan == 1)
		usr.overlays -= /mob/foda/OodamaRasengan
		usr.usandoOodamarasengan = 0
		usr << "Você desativou o Oodama Rasengan!"
		spawn(50)
			usr.antiflood = 0
		return
	if(usr.usandorasengan == 1)
		usr << "Você já está usando Rasengan!"
		return
	if(usr.usandorasenshuriken == 1)
		usr << "Você já está usando RasenShuriken!"
		return
	if(usr.usandorasengan == 1)
		usr << "Você já está usando Guren Rasengan!"
		return
	if(usr.antiflood == 1)
		return
	if(usr.stamina <= (usr.maxstamina / 4))
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.chakra <= (usr.chakramax / 4))
		usr << "Você está sem chakra"
		return
	if(usr.ko == 1)
		usr << "Você está agonizado!"
		return
	else
		usr.antiflood = 1
		usr.stamina -= usr.maxstamina / 4
		usr.chakra -= usr.chakramax / 4
		usr.usandoOodamarasengan = 1
		view(10) << "[usr.name] falou:<font color=white><b>Oodama Rasengan!!!"
		usr.overlays += /mob/foda/OodamaRasengan
		tirarchakra
			if(usr.usandoOodamarasengan == 0)
				return
			if(usr.chakra < 30)
				usr << "Você não tem chakra suficiente para o Oodama Rasengan!"
				usr.overlays -= /mob/foda/OodamaRasengan
				usr.usandoOodamarasengan = 0
				usr.antiflood = 0
				return
			else
				usr.chakra -= 30
				sleep(30)
				goto tirarchakra
		return
mob/foda
	Rasengan
		icon = 'rasengan.dmi'
mob/foda
	OodamaRasengan
		icon = 'Oodama Rasengan.dmi'
mob/foda
	FuutonRasengan
		icon = 'fuutonrasengan.dmi'
mob/foda
	GurenRasengan
		icon = 'Rasengan Kyuuby.dmi'
mob/foda
	Rasenshuriken
		icon = 'rasenshuriken.dmi'
mob/konoha/verb/Chidori()
	set category = "Jutsus"
	if(usr.usandochidori == 1)
		usr.overlays -= /mob/foda/Chidori
		usr.usandochidori = 0
		usr << "Você desativou o Chidori!"
		spawn(50)
			usr.antiflood = 0
		return
	if(usr.usandodarkchidori == 1)
		usr << "Você já está usando Dark Chidori!"
		return
	if(usr.antiflood == 1)
		return
	if(usr.stamina <= (usr.maxstamina / 5))
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.chakra <= (usr.chakramax / 5))
		usr << "Você está sem chakra"
		return
	if(usr.ko == 1)
		usr << "Você está agonizado!"
		return
	else
		usr.antiflood = 1
		usr.stamina -= usr.maxstamina / 5
		usr.chakra -= usr.chakramax / 5
		usr.usandochidori = 1
		view(10) << "[usr.name] falou:<font color=blue><b>Chidori"
		usr.overlays += /mob/foda/Chidori
		tirarchakra
			if(usr.usandochidori == 0)
				return
			if(usr.chakra < 20)
				usr << "Você não tem chakra suficiente para o Chidori!"
				usr.overlays -= /mob/foda/Chidori
				usr.usandochidori = 0
				usr.antiflood = 0
				return
			else
				usr.chakra -= 20
				sleep(30)
				goto tirarchakra
		return
mob/foda
	Chidori
		icon = 'Raikiri.dmi'
		icon_state = "Raikiri"
mob/konoha/verb/DarkChidori()
	set category = "Jutsus"
	if(usr.usandodarkchidori == 1)
		usr.overlays -= /mob/foda2/Chidoridark
		usr.usandodarkchidori = 0
		usr << "Você desativou o Dark Chidori!"
		spawn(50)
			usr.antiflood = 0
		return
	if(usr.usandochidori == 1)
		usr << "Você já está usando Chidori!"
		return
	if(usr.antiflood == 1)
		return
	if(usr.stamina <= (usr.maxstamina / 3))
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.chakra <= (usr.chakramax / 3))
		usr << "Você está sem chakra"
		return
	if(usr.ko == 1)
		usr << "Você está agonizado!"
		return
	else
		usr.antiflood = 1
		usr.stamina -= usr.maxstamina / 3
		usr.chakra -= usr.chakramax / 3
		usr.usandodarkchidori = 1
		view(10) << "[usr.name] falou:<font color=silver><b>Dark Chidori!"
		usr.overlays += /mob/foda2/Chidoridark
		tirarchakra
			if(usr.usandodarkchidori == 0)
				return
			if(usr.chakra < 30)
				usr << "Você não tem chakra suficiente para o Dark Chidori!"
				usr.overlays -= /mob/foda2/Chidoridark
				usr.usandodarkchidori = 0
				usr.antiflood = 0
				return
			else
				usr.chakra -= 30
				sleep(30)
				goto tirarchakra
		return
mob/foda2
	Chidoridark
		icon = 'DarkChidori.dmi'
		icon_state = "DarkChidori"
mob/personagens/humano
	Bump(mob/personagens/M)
		..()
		if(istype(M,/mob/personagens))
			if(usr.usandorasengan == 1)
				usr.usandorasengan = 0
				usr.icon_state = "sparpunch"
				sleep(10)
				usr.overlays -= /mob/foda/Rasengan
				var/ataque = round((((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos) + (usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) / 6))
				var/dano1 = (ataque)
				var/defesa = ((M.VelocidadePontos + M.ControlePontos))
				var/dano2 = (defesa)
				var/dano3 = (dano1 - dano2)
				usr.icon_state = ""
				usr.antiflood = 0
				if(dano3 < 0)
					return
				if(dano3 > dano3)
					var/danoso = round(((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos) / 10))
					M.hp -= danoso
					s_damage(M,danoso,"black")
					M.KO()
					return
				else
					var/danoso = round(dano3 * 1.5)
					M.hp -= danoso
					s_damage(M,danoso,"black")
					M.KO()
					return
			if(usr.usandoOodamarasengan == 1)
				usr.usandoOodamarasengan = 0
				usr.icon_state = "sparpunch"
				sleep(10)
				usr.overlays -= /mob/foda/OodamaRasengan
				var/ataque = round((((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos) + (usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) / 5))
				var/dano1 = (ataque * 1.5)
				var/defesa = ((M.VelocidadePontos + M.ControlePontos))
				var/dano2 = (defesa)
				var/dano3 = (dano1 - dano2)
				usr.icon_state = ""
				usr.antiflood = 0
				if(dano3 < 0)
					return
				if(dano3 > dano3)
					var/danoso = round(((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos) / 13))
					M.hp -= danoso
					s_damage(M,danoso,"black")
					M.KO()
					return
				else
					var/danoso = round(dano3 * 2)
					M.hp -= danoso
					s_damage(M,danoso,"black")
					M.KO()
					return
			if(usr.usandogurenrasengan == 1)
				usr.usandogurenrasengan = 0
				usr.icon_state = "sparpunch"
				sleep(10)
				usr.overlays -= /mob/foda/GurenRasengan
				var/ataque = round((((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos) + (usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) / 4))
				var/dano1 = (ataque * 2)
				var/defesa = ((M.VelocidadePontos + M.ControlePontos))
				var/dano2 = (defesa)
				var/dano3 = (dano1 - dano2)
				usr.icon_state = ""
				usr.antiflood = 0
				if(dano3 < 0)
					return
				if(dano3 > dano3)
					var/danoso = round(((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos) / 10))
					M.hp -= danoso
					s_damage(M,danoso,"black")
					M.KO()
					return
				else
					var/danoso = round(dano3 * 2.5)
					M.hp -= danoso
					s_damage(M,danoso,"black")
					M.KO()
					return
			if(usr.usandofuutonrasengan == 1)
				usr.usandofuutonrasengan = 0
				usr.icon_state = "sparpunch"
				sleep(10)
				usr.overlays -= /mob/foda/FuutonRasengan
				var/ataque = round((((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos) + (usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) / 4))
				var/dano1 = (ataque * 2)
				var/defesa = ((M.VelocidadePontos + M.ControlePontos))
				var/dano2 = (defesa)
				var/dano3 = (dano1 - dano2)
				usr.icon_state = ""
				usr.antiflood = 0
				if(dano3 < 0)
					return
				if(dano3 > dano3)
					var/danoso = round(((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos) / 10))
					M.hp -= danoso
					s_damage(M,danoso,"black")
					M.KO()
					return
				else
					var/danoso = round(dano3 * 2.5)
					M.hp -= danoso
					s_damage(M,danoso,"black")
					M.KO()
					return
			if(usr.usandochidori == 1)
				usr.usandochidori = 0
				usr.icon_state = "sparpunch"
				sleep(10)
				usr.overlays -= /mob/foda/Chidori
				var/ataque = round((((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos) + (usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) / 5))
				var/dano1 = (ataque)
				var/defesa = ((M.VelocidadePontos + M.ControlePontos))
				var/dano2 = (defesa)
				var/dano3 = (dano1 - dano2)
				usr.icon_state = ""
				usr.antiflood = 0
				if(dano3 < 0)
					return
				if(dano3 > dano3)
					var/danoso = round(((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos) / 10))
					M.hp -= danoso
					s_damage(M,danoso,"black")
					M.KO()
				else
					var/danoso = round(dano3 * 1.5)
					M.hp -= danoso
					s_damage(M,danoso,"black")
					M.KO()
					return
			if(usr.usandorasenshuriken == 1)
				usr.usandorasenshuriken = 0
				usr.overlays -= /mob/foda/Rasenshuriken
				usr.icon_state = ""
				sleep(2)
				usr.usandorasenshuriken = 0
				usr.icon_state = "sparpunch"
				sleep(10)
				usr.antiflood = 1
				usr.move = 0
				M.move = 0
				var/mob/Kaiten1 = new/mob/Kaiten/Kaiten1(locate(M.x-1,M.y,M.z))
				var/mob/Kaiten2 = new/mob/Kaiten/Kaiten2(locate(M.x,M.y,M.z))
				var/mob/Kaiten3 = new/mob/Kaiten/Kaiten3(locate(M.x+1,M.y,M.z))
				var/mob/Kaiten4 = new/mob/Kaiten/Kaiten4(locate(M.x-1,M.y+1,M.z))
				var/mob/Kaiten5 = new/mob/Kaiten/Kaiten5(locate(M.x,M.y+1,M.z))
				var/mob/Kaiten6 = new/mob/Kaiten/Kaiten6(locate(M.x+1,M.y+1,M.z))
				new/obj/techs/Overlays/Crater_Center(M.loc)
				Kaiten1.dono = M
				Kaiten2.dono = M
				Kaiten3.dono = M
				Kaiten4.dono = M
				Kaiten5.dono = M
				Kaiten6.dono = M
				sleep(11)
				usr.move = 1
				M.move = 1
				del(Kaiten1)
				del(Kaiten2)
				del(Kaiten3)
				del(Kaiten4)
				del(Kaiten5)
				del(Kaiten6)
				var/ataque = round((((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos) + (usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) / 2))
				var/dano1 = (ataque * 2.5)
				var/defesa = ((M.VelocidadePontos + M.ControlePontos))
				var/dano2 = (defesa)
				var/dano3 = (dano1 - dano2)
				usr.icon_state = ""
				usr.antiflood = 0
				if(dano3 < 0)
					return
				if(dano3 > dano3)
					var/danoso = round(((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos) / 15))
					M.hp -= danoso
					s_damage(M,danoso,"black")
					M.KO()
					return
				else
					var/danoso = round(dano3 * 3.5)
					M.hp -= danoso
					s_damage(M,danoso,"black")
					M.KO()
					usr.icon_state = ""
					usr.antiflood = 0
					return
			if(usr.usandodarkchidori == 1)
				usr.usandodarkchidori = 0
				usr.icon_state = "sparpunch"
				sleep(10)
				usr.overlays -= /mob/foda2/Chidoridark
				var/ataque = round((((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos) + (usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) / 3))
				var/dano1 = (ataque * 2)
				var/defesa = ((M.VelocidadePontos + M.ControlePontos))
				var/dano2 = (defesa)
				var/dano3 = (dano1 - dano2)
				usr.icon_state = ""
				usr.antiflood = 0
				if(dano3 < 0)
					return
				if(dano3 > dano3)
					var/danoso = round(((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos) / 10))
					M.hp -= danoso
					s_damage(M,danoso,"black")
					M.KO()
					return
				else
					var/danoso = round(dano3 * 3)
					M.hp -= danoso
					s_damage(M,danoso,"black")
					M.KO()
					return
	Bump(mob/rounnin/M)
		..()
		if(istype(M,/mob/rounnin))
			if(usr.usandorasengan == 1)
				usr.usandorasengan = 0
				usr.icon_state = "sparpunch"
				sleep(10)
				usr.overlays -= /mob/foda/Rasengan
				var/ataque = round((((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos) + (usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) / 6))
				var/dano1 = (ataque)
				var/defesa = ((M.VelocidadePontos + M.ControlePontos))
				var/dano2 = (defesa)
				var/dano3 = (dano1 - dano2)
				usr.icon_state = ""
				usr.antiflood = 0
				if(dano3 < 0)
					return
				if(dano3 > dano3)
					var/danoso = round(((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos) / 10))
					M.hp -= danoso
					s_damage(M,danoso,"black")
					M.KO()
					return
				else
					var/danoso = round(dano3 * 1.5)
					M.hp -= danoso
					s_damage(M,danoso,"black")
					M.KO()
					return
			if(usr.usandoOodamarasengan == 1)
				usr.usandoOodamarasengan = 0
				usr.icon_state = "sparpunch"
				sleep(10)
				usr.overlays -= /mob/foda/OodamaRasengan
				var/ataque = round((((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos) + (usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) / 5))
				var/dano1 = (ataque * 1.5)
				var/defesa = ((M.VelocidadePontos + M.ControlePontos))
				var/dano2 = (defesa)
				var/dano3 = (dano1 - dano2)
				usr.icon_state = ""
				usr.antiflood = 0
				if(dano3 < 0)
					return
				if(dano3 > dano3)
					var/danoso = round(((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos) / 13))
					M.hp -= danoso
					s_damage(M,danoso,"black")
					M.KO()
					return
				else
					var/danoso = round(dano3 * 2)
					M.hp -= danoso
					s_damage(M,danoso,"black")
					M.KO()
					return
			if(usr.usandogurenrasengan == 1)
				usr.usandogurenrasengan = 0
				usr.icon_state = "sparpunch"
				sleep(10)
				usr.overlays -= /mob/foda/GurenRasengan
				var/ataque = round((((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos) + (usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) / 4))
				var/dano1 = (ataque * 2)
				var/defesa = ((M.VelocidadePontos + M.ControlePontos))
				var/dano2 = (defesa)
				var/dano3 = (dano1 - dano2)
				usr.icon_state = ""
				usr.antiflood = 0
				if(dano3 < 0)
					return
				if(dano3 > dano3)
					var/danoso = round(((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos) / 10))
					M.hp -= danoso
					s_damage(M,danoso,"black")
					M.KO()
					return
				else
					var/danoso = round(dano3 * 2.5)
					M.hp -= danoso
					s_damage(M,danoso,"black")
					M.KO()
					return
			if(usr.usandofuutonrasengan == 1)
				usr.usandofuutonrasengan = 0
				usr.icon_state = "sparpunch"
				sleep(10)
				usr.overlays -= /mob/foda/FuutonRasengan
				var/ataque = round((((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos) + (usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) / 4))
				var/dano1 = (ataque * 2)
				var/defesa = ((M.VelocidadePontos + M.ControlePontos))
				var/dano2 = (defesa)
				var/dano3 = (dano1 - dano2)
				usr.icon_state = ""
				usr.antiflood = 0
				if(dano3 < 0)
					return
				if(dano3 > dano3)
					var/danoso = round(((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos) / 10))
					M.hp -= danoso
					s_damage(M,danoso,"black")
					M.KO()
					return
				else
					var/danoso = round(dano3 * 2.5)
					M.hp -= danoso
					s_damage(M,danoso,"black")
					M.KO()
					return
			if(usr.usandochidori == 1)
				usr.usandochidori = 0
				usr.icon_state = "sparpunch"
				sleep(10)
				usr.overlays -= /mob/foda/Chidori
				var/ataque = round((((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos) + (usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) / 5))
				var/dano1 = (ataque)
				var/defesa = ((M.VelocidadePontos + M.ControlePontos))
				var/dano2 = (defesa)
				var/dano3 = (dano1 - dano2)
				usr.icon_state = ""
				usr.antiflood = 0
				if(dano3 < 0)
					return
				if(dano3 > dano3)
					var/danoso = round(((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos) / 10))
					M.hp -= danoso
					s_damage(M,danoso,"black")
					M.KO()
				else
					var/danoso = round(dano3 * 1.5)
					M.hp -= danoso
					s_damage(M,danoso,"black")
					M.KO()
					return
			if(usr.usandorasenshuriken == 1)
				usr.usandorasenshuriken = 0
				usr.overlays -= /mob/foda/Rasenshuriken
				usr.icon_state = ""
				sleep(2)
				usr.usandorasenshuriken = 0
				usr.icon_state = "sparpunch"
				sleep(10)
				usr.antiflood = 1
				usr.move = 0
				M.move = 0
				var/mob/Kaiten1 = new/mob/Kaiten/Kaiten1(locate(M.x-1,M.y,M.z))
				var/mob/Kaiten2 = new/mob/Kaiten/Kaiten2(locate(M.x,M.y,M.z))
				var/mob/Kaiten3 = new/mob/Kaiten/Kaiten3(locate(M.x+1,M.y,M.z))
				var/mob/Kaiten4 = new/mob/Kaiten/Kaiten4(locate(M.x-1,M.y+1,M.z))
				var/mob/Kaiten5 = new/mob/Kaiten/Kaiten5(locate(M.x,M.y+1,M.z))
				var/mob/Kaiten6 = new/mob/Kaiten/Kaiten6(locate(M.x+1,M.y+1,M.z))
				new/obj/techs/Overlays/Crater_Center(M.loc)
				Kaiten1.dono = M
				Kaiten2.dono = M
				Kaiten3.dono = M
				Kaiten4.dono = M
				Kaiten5.dono = M
				Kaiten6.dono = M
				sleep(11)
				usr.move = 1
				M.move = 1
				del(Kaiten1)
				del(Kaiten2)
				del(Kaiten3)
				del(Kaiten4)
				del(Kaiten5)
				del(Kaiten6)
				var/ataque = round((((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos) + (usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) / 2))
				var/dano1 = (ataque * 2.5)
				var/defesa = ((M.VelocidadePontos + M.ControlePontos))
				var/dano2 = (defesa)
				var/dano3 = (dano1 - dano2)
				usr.icon_state = ""
				usr.antiflood = 0
				if(dano3 < 0)
					return
				if(dano3 > dano3)
					var/danoso = round(((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos) / 15))
					M.hp -= danoso
					s_damage(M,danoso,"black")
					M.KO()
					return
				else
					var/danoso = round(dano3 * 3.5)
					M.hp -= danoso
					s_damage(M,danoso,"black")
					M.KO()
					usr.icon_state = ""
					usr.antiflood = 0
					return
			if(usr.usandodarkchidori == 1)
				usr.usandodarkchidori = 0
				usr.icon_state = "sparpunch"
				sleep(10)
				usr.overlays -= /mob/foda2/Chidoridark
				var/ataque = round((((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos) + (usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) / 3))
				var/dano1 = (ataque * 2)
				var/defesa = ((M.VelocidadePontos + M.ControlePontos))
				var/dano2 = (defesa)
				var/dano3 = (dano1 - dano2)
				usr.icon_state = ""
				usr.antiflood = 0
				if(dano3 < 0)
					return
				if(dano3 > dano3)
					var/danoso = round(((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos) / 10))
					M.hp -= danoso
					s_damage(M,danoso,"black")
					M.KO()
					return
				else
					var/danoso = round(dano3 * 3)
					M.hp -= danoso
					s_damage(M,danoso,"black")
					M.KO()
					return





/*mob/foda/verb/RASENGAN()
	set category = "Jutsus"
	set name="RASENGAN"
	if(usr.stamina <= 1000)
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.chakra <= 10000)
		usr << "Você está sem chakra"
		return
	if(usr.ko == 1)
		usr << "Você está agonizado!"
		return
	usr.icon_state = "selo"
	usr.overlays += /obj/selos/concentrando
	usr.overlays -= /obj/selos/concentrando
	usr.icon_state = ""
	view(10) << "[usr.name] falou:<font color=blue><b>RASENGAN!"
	usr.chakra -= 10000
	if(((VelocidadePontos + ControlePontos + InteligenciaPontos)) < 2000)
		return
	usr.overlays += /mob/foda/Rasengan
	if(usr.dir == 1)
		for(var/mob/personagens/M in oview(9))
			if(M.x == usr.x)
				if(M.y == usr.y+1)
					Rase()
					return
			usr.Move(locate(usr.x,usr.y+1,usr.z))
			if(M.x == usr.x)
				if(M.y == usr.y+1)
					Rase()
					return
			sleep(1)
			usr.Move(locate(usr.x,usr.y+1,usr.z))
			if(M.x == usr.x)
				if(M.y == usr.y+1)
					Rase()
					return
			sleep(1)
			usr.Move(locate(usr.x,usr.y+1,usr.z))
			if(M.x == usr.x)
				if(M.y == usr.y+1)
					Rase()
					return
			sleep(1)
			usr.Move(locate(usr.x,usr.y+1,usr.z))
			if(M.x == usr.x)
				if(M.y == usr.y+1)
					Rase()
					return
			sleep(1)
			usr.Move(locate(usr.x,usr.y+1,usr.z))
			if(M.x == usr.x)
				if(M.y == usr.y+1)
					Rase()
					return
			sleep(1)
			usr.Move(locate(usr.x,usr.y+1,usr.z))
			if(M.x == usr.x)
				if(M.y == usr.y+1)
					Rase()
					return
			usr.overlays -= /mob/foda/Rasengan
		usr.overlays -= /mob/foda/Rasengan

	if(usr.dir == 2)
		for(var/mob/personagens/M in oview(9))
			if(M.x == usr.x)
				if(M.y == usr.y-1)
					Rase()
					return
			usr.Move(locate(usr.x,usr.y-1,usr.z))
			if(M.x == usr.x)
				if(M.y == usr.y-1)
					Rase()
					return
			sleep(1)
			usr.Move(locate(usr.x,usr.y-1,usr.z))
			if(M.x == usr.x)
				if(M.y == usr.y-1)
					Rase()
					return
			sleep(1)
			usr.Move(locate(usr.x,usr.y-1,usr.z))
			if(M.x == usr.x)
				if(M.y == usr.y-1)
					Rase()
					return
			sleep(1)
			usr.Move(locate(usr.x,usr.y-1,usr.z))
			if(M.x == usr.x)
				if(M.y == usr.y-1)
					Rase()
					return
			sleep(1)
			usr.Move(locate(usr.x,usr.y-1,usr.z))
			if(M.x == usr.x)
				if(M.y == usr.y-1)
					Rase()
					return
			sleep(1)
			usr.Move(locate(usr.x,usr.y-1,usr.z))
			if(M.x == usr.x)
				if(M.y == usr.y-1)
					Rase()
					return
			usr.overlays -= /mob/foda/Rasengan
		usr.overlays -= /mob/foda/Rasengan
	if(usr.dir == 4)
		for(var/mob/personagens/M in oview(9))
			if(M.y == usr.y)
				if(M.x == usr.x+1)
					Rase()
					return
			usr.Move(locate(usr.x+1,usr.y,usr.z))
			if(M.y == usr.y)
				if(M.x == usr.x+1)
					Rase()
					return
			sleep(1)
			usr.Move(locate(usr.x+1,usr.y,usr.z))
			if(M.y == usr.y)
				if(M.x == usr.x+1)
					Rase()
					return
			sleep(1)
			usr.Move(locate(usr.x+1,usr.y,usr.z))
			if(M.y == usr.y)
				if(M.x == usr.x+1)
					Rase()
					return
			sleep(1)
			usr.Move(locate(usr.x+1,usr.y,usr.z))
			if(M.y == usr.y)
				if(M.x == usr.x+1)
					Rase()
					return
			sleep(1)
			usr.Move(locate(usr.x+1,usr.y,usr.z))
			if(M.y == usr.y)
				if(M.x == usr.x+1)
					Rase()
					return
			sleep(1)
			usr.Move(locate(usr.x+1,usr.y,usr.z))
			if(M.y == usr.y)
				if(M.x == usr.x+1)
					Rase()
					return
			usr.overlays -= /mob/foda/Rasengan
		usr.overlays -= /mob/foda/Rasengan
	if(usr.dir == 8)
		for(var/mob/personagens/M in oview(9))
			if(M.y == usr.y)
				if(M.x == usr.x-1)
					Rase()
					return
			usr.Move(locate(usr.x-1,usr.y,usr.z))
			if(M.y == usr.y)
				if(M.x == usr.x-1)
					Rase()
					return
			sleep(1)
			usr.Move(locate(usr.x-1,usr.y,usr.z))
			if(M.y == usr.y)
				if(M.x == usr.x-1)
					Rase()
					return
			sleep(1)
			usr.Move(locate(usr.x-1,usr.y,usr.z))
			if(M.y == usr.y)
				if(M.x == usr.x-1)
					Rase()
					return
			sleep(1)
			usr.Move(locate(usr.x-1,usr.y,usr.z))
			if(M.y == usr.y)
				if(M.x == usr.x-1)
					Rase()
					return
			sleep(1)
			usr.Move(locate(usr.x-1,usr.y,usr.z))
			if(M.y == usr.y)
				if(M.x == usr.x-1)
					Rase()
					return
			sleep(1)
			usr.Move(locate(usr.x-1,usr.y,usr.z))
			if(M.y == usr.y)
				if(M.x == usr.x-1)
					Rase()
					return
			usr.overlays -= /mob/foda/Rasengan
		usr.overlays -= /mob/foda/Rasengan



mob
	proc
		Rase()
			for(var/mob/personagens/M in oview(9))
				usr.icon_state = "sparpunch"
				spawn(10)
					usr.overlays -= /mob/foda/Rasengan
					usr.icon_state = ""
					usr.stamina -= 1000
					var/ataque = ((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos))
					var/dano1 = (ataque * 3)
					var/defesa = ((M.VelocidadePontos + M.ControlePontos))
					var/dano2 = (defesa)
					var/dano3 = (dano1 - dano2)
					if(dano3 < 0)
						return
					if(dano3 > 20000)
						M.hp -= 20000
						M.KO()
					M.hp -= round(dano3 * 2)
					M.KO()*/



mob/konoha/verb/SexyNoJutsu()
	set category = "Jutsus"
	set name="Sexy No Jutsu"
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
		spawn(100)
			if(usr.antiflood == 1)
				usr.antiflood = 0
			else
				return
		return
	else
		usr.antiflood = 1
		usr.icon_state = ""
		usr.stamina -= rand(5)
		usr.chakra -= rand(15)
		var/list/menux = new()
		for(var/mob/personagens/T in view(5))
			menux += T
		for(var/mob/rounnin/T in view(5))
			menux += T
		menux -= usr
		menux += "Nada"
		var/mob/M = input("SexyNoJutsu", "Jutsus") in menux
		if(M == "Nada")
			usr.antiflood = 0
			return
		else
			view(10) << "[usr.name] falou:<font color=#FF00FF><b>Sexy No Jutsu!</font></b>"
			usr.iconx = usr.icon
			usr.icon = 'sexy no jutsu.dmi'
			usr.overlays = null
			usr.x = M:x-1
			usr.y = M:y
			usr.z = M:z
			M.move = 0
			usr.move = 0
			sleep(30)
			usr.antiflood = 0
			usr.move = 1
			usr.icon = usr.iconx
			usr.over()
		for(var/obj/itens/T in usr.contents)
			if(T.vestida == 1)
				usr.overlays += T.icon
			if(ismob(M))
				var/dano1 = ((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos/100))
				var/danoso = round((dano1 - (M.VelocidadePontos + M.ForcaPontos)/0.5))
				if(danoso < 1) danoso = 1
				M.hp -= danoso
				s_damage(M,danoso,"black")
				M.KO()
				sleep(70)
				M.move = 1
				return


mob/NPCClan
	UzumakiNaruto
		name = "Naruto"
		icon = 'Mestres.dmi'
		icon_state = "Naruto"
		DblClick()
			set src in oview(2)
			if(usr.sclan == 0 && usr.sclan == 1)
				return
			if(usr.clan != "Uzumaki")
				return
			var/Ninjustu = ((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos))
			if(!usr.aprendeusexynojutsu)
				if(Ninjustu < 250)
					usr << "Você é fraco!"
					return
				usr.aprendeusexynojutsu = 1
				usr.verbs += /mob/konoha/verb/SexyNoJutsu
				usr << "Você aprendeu Sexy No Jutsu!"
				return
			if(!usr.aprendeuKage)
				if(Ninjustu < 600)
					usr << "Você é fraco!"
					return
				usr.aprendeuKage = 1
				usr.verbs += /mob/jutsus/verb/KageBunshin
				usr << "Você aprendeu Kage Bushin!"
				return
			if(!usr.aprendeuRasengan)
				if(Ninjustu < 1000)
					usr << "Você é fraco!"
					return
				usr.aprendeuRasengan = 1
				usr.verbs += /mob/konoha/verb/Rasengan
				usr << "Você aprendeu Rasengan!"
				return
			if(!usr.aprendeuOodamarasengan)
				if(Ninjustu < 1400)
					usr << "Você é fraco!"
					return
				usr.aprendeuOodamarasengan = 1
				usr.verbs += /mob/konoha/verb/OodamaRasengan
				usr << "Você aprendeu Oodama Rasengan!"
				return
			if(!usr.aprendeugurenrasengan)
				if(Ninjustu < 2000)
					usr << "Você é fraco!"
					return
				usr.aprendeugurenrasengan = 1
				usr.verbs += /mob/konoha/verb/GurenRasengan
				usr << "Você aprendeu Guren Rasengan!"
				return
			if(usr.aprendeufuutonrasengan == 0)
				if(Ninjustu < 3000)
					usr << "Você é fraco!"
					return
				usr.aprendeufuutonrasengan = 1
				usr.verbs += /mob/konoha/verb/FuutonRasengan
				usr << "Você aprendeu Fuuton Rasengan!"
				return
			if(!usr.aprendeurasenshuriken)
				if(Ninjustu < 4000)
					usr << "Você é fraco!"
					return
				usr.aprendeurasenshuriken = 1
				usr.verbs += /mob/konoha/verb/RasenShuriken
				usr << "Você aprendeu RasenShuriken!"
				return