mob/var
	aprendeuRyuusaBakuryuNoJutsu
	aprendeuDaisannoMe
	aprendeuSunaShurikenNoJutsu
	aprendeuSunaOtori
	aprendeuSunaNoMuya
	aprendeuSunaBunshin
	aprendeuSabakuKyuu
	aprendeuSabakuSousou
mob/NPCClan
	Gaara
		name = "Gaara"
		icon = 'Mestres.dmi'
		icon_state = "Areia"
		DblClick()
			set src in oview(2)
			if(usr.clans != "Sabaku")
				return
			var/Ninjustu = ((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos))
			if(usr.aprendeuSunaShurikenNoJutsu == 0)
				if(Ninjustu < 100)
					usr << "Você é fraco!"
					return
				usr.aprendeuSunaShurikenNoJutsu = 1
				usr.verbs += /mob/sbasicos/verb/SunaShurikenNoJutsu
				usr << "Você aprendeu Suna Shuriken!"
			if(usr.aprendeuDaisannoMe == 0)
				if(Ninjustu < 150)
					usr << "Você é fraco!"
					return
				usr.aprendeuDaisannoMe = 1
				usr.SunaBunshin = 0
				usr.verbs += /mob/areia/verb/DaisannoMe
				usr << "Você aprendeu Daisan no Me"
				return
			if(usr.aprendeuSunaNoMuya == 0)
				if(Ninjustu < 200)
					usr << "Você é fraco!"
					return
				usr.aprendeuSunaNoMuya = 1
				usr.verbs += /mob/sbasicos/verb/SunaNoMuya
				usr << "Você aprendeu Suna No Muya!"
			if(usr.aprendeuSunaOtori == 0)
				if(Ninjustu < 250)
					usr << "Você é fraco!"
					return
				usr.aprendeuSunaOtori = 1
				usr.verbs += /mob/sbasicos/verb/SunaOtori
				usr << "Você aprendeu Suna Otori!"
			if(!usr.aprendeuSunaBunshin)
				if(Ninjustu < 300)
					usr << "Você é fraco!"
					return
				usr.aprendeuSunaBunshin = 1
				usr.SunaBunshin = 0
				usr.verbs += /mob/SunaBunshin/verb/SunaBunshinnoJutsu
				usr.verbs += /mob/SunaBunshin/verb/Desfazer
				usr << "Você aprendeu Suna Bunshin!"
				return
			if(usr.aprendeuRyuusaBakuryuNoJutsu == 0)
				if(Ninjustu < 350)
					usr << "Você é fraco!"
					return
				usr.aprendeuRyuusaBakuryuNoJutsu = 1
				usr.verbs += /mob/areia/verb/RyuusaBakuryuNoJutsu
				usr << "Você aprendeu Ryuusa Bakuryu No Jutsu!"
				return
			if(usr.aprendeuSabakuKyuu == 0)
				if(Ninjustu < 1000)
					usr << "Você é fraco!"
					return
				usr.aprendeuSabakuKyuu = 1
				usr.verbs += /mob/Areia/verb/SabakuKyuu
				usr << "Você aprendeu Sabaku Kyuu!"
				return
			if(usr.aprendeuSabakuSousou == 0)
				if(Ninjustu < 1500)
					usr << "Você é fraco!"
					return
				usr.aprendeuSabakuSousou = 1
				usr.verbs += /mob/Areia/verb/SabakuSousou
				usr << "Você aprendeu Sabaku Sousou!"
				return
mob/var
	aprendeuFuusam
	aprendeufusajinNoJutsu
	aprendeufusajinNoJutsu2
	aprendeukirikiri
	clans
mob/NPCClan
	Lujin
		name = "Lujin"
		icon = 'Mestres.dmi'
		icon_state = "Vento"
		DblClick()
			set src in oview(2)
			if(usr.clans != "Vento")
				return
			var/Ninjustu = ((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos))
			if(usr.aprendeuFuusam == 0)
				if(Ninjustu < 150)
					usr << "Você é fraco!"
					return
				usr.aprendeuFuusam = 1
				usr.verbs += /mob/vento/verb/Fuusam
				usr << "Você aprendeu Fuusam!"
			if(usr.aprendeufusajinNoJutsu == 0)
				if(Ninjustu < 200)
					usr << "Você é fraco!"
					return
				usr.aprendeufusajinNoJutsu = 1
				usr.verbs += /mob/sbasicos/verb/fusajinNoJutsu
				usr << "Você aprendeu Fusajin No Jutsu !"
				return
			if(usr.aprendeufusajinNoJutsu2 == 0)
				if(Ninjustu < 250)
					usr << "Você é fraco!"
					return
				usr.aprendeufusajinNoJutsu2 = 1
				usr.verbs += /mob/sbasicos/verb/fusajinNoJutsu2
				usr << "Você aprendeu Fusajin No Jutsu Avançado!"
				return
			if(usr.aprendeukirikiri == 0)
				if(Ninjustu < 300)
					usr << "Você é fraco!"
					return
				usr.aprendeukirikiri = 1
				usr.verbs += /mob/sbasicos/verb/kirikiriNoJutsu
				usr << "Você aprendeu Kirikiri!"
				return
// VENTO START //
mob/Ryuusa
	c1
		icon = 'Ryuusa_Bakuryu.dmi'
		icon_state = "1"
		density = 0
		layer = MOB_LAYER + 1000
		dir = 4
	c2
		icon = 'Ryuusa_Bakuryu.dmi'
		icon_state = "2"
		density = 0
		layer = MOB_LAYER + 1000
		dir = 4
	c3
		icon = 'Ryuusa_Bakuryu.dmi'
		icon_state = "3"
		density = 0
		layer = MOB_LAYER + 1000
		dir = 4
	b1
		icon = 'Ryuusa_Bakuryu.dmi'
		icon_state = "4"
		density = 1
		layer = MOB_LAYER + 1000
		dir = 4
	b2 // esse
		icon = 'Ryuusa_Bakuryu.dmi'
		icon_state = "5"
		density = 0
		layer = MOB_LAYER + 1000
		dir = 4
	b3
		icon = 'Ryuusa_Bakuryu.dmi'
		icon_state = "6"
		density = 1
		layer = MOB_LAYER + 100
		dir = 4
	a1
		icon = 'Ryuusa_Bakuryu.dmi'
		icon_state = "7"
		density = 0
		layer = MOB_LAYER + 1000
		dir = 4
	a2
		icon = 'Ryuusa_Bakuryu.dmi'
		icon_state = "8"
		density = 0
		layer = MOB_LAYER + 1000
		dir = 4
	a3
		icon = 'Ryuusa_Bakuryu.dmi'
		icon_state = "9"
		density = 0
		layer = MOB_LAYER + 1000
		dir = 4
//	Move(I)
//		var/mob/Ryuusa/areialol = new /obj/suna/Areia1(locate(src.x,src.y,src.z))
//		src.loc = I
//		for(var/mob/personagens/M in oview(1,I)) // dano para quem estiver em 5 kadrados para baixo
//			var/dano1 = ((VelocidadePontos + ControlePontos + InteligenciaPontos)/100)
//			M.hp -= (10 * dano1)
//			M.KO()
obj/suna
	Areia1
		icon = 'suna.dmi'
		icon_state = "Areia1"
		density = 0
mob/areia/verb/RyuusaBakuryuNoJutsu() // verb
	set category = "Jutsus" // aba do jutsu
	set name="Ryuusa Bakuryu No Jutsu" // nome do jutsu
	if(usr.stamina <= 10)
		usr << "Você está sem energia!"
		return
	if(usr.chakra <= 100)
		usr << "Você está sem chakra!"
		return
	if(usr.ko == 1)
		usr << "Você está agonizado!"
		return
	if(usr.inagua == 1)
		usr << "Você não está perto de areia!"
		return
	if(usr.antiflood == 1)
		spawn(20)
			usr.antiflood = 0
		return
	usr.antiflood = 1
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
	view(10) << "[usr.name] falou:<font color=red><b>Ryuusa Bakuryu No Jutsu!"
	for(var/mob/personagens/S in oview(9))
		if(S.usandoSharingan3 == 1)
			S.verbs += /mob/areia/verb/RyuusaBakuryuNoJutsu
	sleep(10)
	usr.stamina -= 10

	usr.chakra -= 50

	if(((VelocidadePontos + ControlePontos + InteligenciaPontos)) < 10)
		return
	if(usr.dir == 2) // poem isso em todos
		var/mob/a1xx = new/mob/Ryuusa/a1(locate(usr.x-3,usr.y-3,usr.z))
		var/mob/a2xx = new/mob/Ryuusa/a2(locate(usr.x-2,usr.y-3,usr.z))
		var/mob/a3xx = new/mob/Ryuusa/a3(locate(usr.x-1,usr.y-3,usr.z))
		var/mob/b1xx = new/mob/Ryuusa/b1(locate(usr.x-3,usr.y-2,usr.z))
		var/mob/b2xx = new/mob/Ryuusa/b2(locate(usr.x-2,usr.y-2,usr.z))
		var/mob/b3xx = new/mob/Ryuusa/b3(locate(usr.x-1,usr.y-2,usr.z))
		var/mob/c1xx = new/mob/Ryuusa/c1(locate(usr.x-3,usr.y-1,usr.z))
		var/mob/c2xx = new/mob/Ryuusa/c2(locate(usr.x-2,usr.y-1,usr.z))
		var/mob/c3xx = new/mob/Ryuusa/c3(locate(usr.x-1,usr.y-1,usr.z))
		var/mob/a1x = new/mob/Ryuusa/a1(locate(usr.x-2,usr.y-3,usr.z))
		var/mob/a2x = new/mob/Ryuusa/a2(locate(usr.x-1,usr.y-3,usr.z))
		var/mob/a3x = new/mob/Ryuusa/a3(locate(usr.x,usr.y-3,usr.z))
		var/mob/b1x = new/mob/Ryuusa/b1(locate(usr.x-2,usr.y-2,usr.z))
		var/mob/b2x = new/mob/Ryuusa/b2(locate(usr.x-1,usr.y-2,usr.z))
		var/mob/b3x = new/mob/Ryuusa/b3(locate(usr.x,usr.y-2,usr.z))
		var/mob/c1x = new/mob/Ryuusa/c1(locate(usr.x-2,usr.y-1,usr.z))
		var/mob/c2x = new/mob/Ryuusa/c2(locate(usr.x-1,usr.y-1,usr.z))
		var/mob/c3x = new/mob/Ryuusa/c3(locate(usr.x,usr.y-1,usr.z))
		var/mob/a1 = new/mob/Ryuusa/a1(locate(usr.x-1,usr.y-3,usr.z))
		var/mob/a2 = new/mob/Ryuusa/a2(locate(usr.x,usr.y-3,usr.z))
		var/mob/a3 = new/mob/Ryuusa/a3(locate(usr.x+1,usr.y-3,usr.z))
		var/mob/b1 = new/mob/Ryuusa/b1(locate(usr.x-1,usr.y-2,usr.z))
		var/mob/b2 = new/mob/Ryuusa/b2(locate(usr.x,usr.y-2,usr.z))
		var/mob/b3 = new/mob/Ryuusa/b3(locate(usr.x+1,usr.y-2,usr.z))
		var/mob/c1 = new/mob/Ryuusa/c1(locate(usr.x-1,usr.y-1,usr.z))
		var/mob/c2 = new/mob/Ryuusa/c2(locate(usr.x,usr.y-1,usr.z))
		var/mob/c3 = new/mob/Ryuusa/c3(locate(usr.x+1,usr.y-1,usr.z))
		var/mob/a1xxx = new/mob/Ryuusa/a1(locate(usr.x,usr.y-3,usr.z))
		var/mob/a2xxx = new/mob/Ryuusa/a2(locate(usr.x+1,usr.y-3,usr.z))
		var/mob/a3xxx = new/mob/Ryuusa/a3(locate(usr.x+2,usr.y-3,usr.z))
		var/mob/b1xxx = new/mob/Ryuusa/b1(locate(usr.x,usr.y-2,usr.z))
		var/mob/b2xxx = new/mob/Ryuusa/b2(locate(usr.x+1,usr.y-2,usr.z))
		var/mob/b3xxx = new/mob/Ryuusa/b3(locate(usr.x+2,usr.y-2,usr.z))
		var/mob/c1xxx = new/mob/Ryuusa/c1(locate(usr.x,usr.y-1,usr.z))
		var/mob/c2xxx = new/mob/Ryuusa/c2(locate(usr.x+1,usr.y-1,usr.z))
		var/mob/c3xxx = new/mob/Ryuusa/c3(locate(usr.x+2,usr.y-1,usr.z))
		var/mob/a1xxxx = new/mob/Ryuusa/a1(locate(usr.x+1,usr.y-3,usr.z))
		var/mob/a2xxxx = new/mob/Ryuusa/a2(locate(usr.x+2,usr.y-3,usr.z))
		var/mob/a3xxxx = new/mob/Ryuusa/a3(locate(usr.x+3,usr.y-3,usr.z))
		var/mob/b1xxxx = new/mob/Ryuusa/b1(locate(usr.x+1,usr.y-2,usr.z))
		var/mob/b2xxxx = new/mob/Ryuusa/b2(locate(usr.x+2,usr.y-2,usr.z))
		var/mob/b3xxxx = new/mob/Ryuusa/b3(locate(usr.x+3,usr.y-2,usr.z))
		var/mob/c1xxxx = new/mob/Ryuusa/c1(locate(usr.x+1,usr.y-1,usr.z))
		var/mob/c2xxxx = new/mob/Ryuusa/c2(locate(usr.x+2,usr.y-1,usr.z))
		var/mob/c3xxxx = new/mob/Ryuusa/c3(locate(usr.x+3,usr.y-1,usr.z))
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

		sleep(20)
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
// VENTO END //
// AREIA START //
mob/aareia
	daisen
		icon = 'daisen.dmi'
		icon_state = ""
		density = 0
		layer = MOB_LAYER + 1001
mob/areia/verb/DaisannoMe()
	set category = "Jutsus"
	set name="Daisan no Me"
	if(usr.daisan == 1)
		usr.daisan = 0
		usr << "Você desativou o Daisan no Me!"
		for(var/mob/aareia/M in world)
			if(M.dono == usr)
				del(M)
				usr.client.eye = usr.loc
		return
	if(usr.stamina <=5)
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.chakra <= 5)
		usr << "Você está sem chakra"
		return
	if(usr.ko == 1)
		usr << "Você está agonizado!"
		return
	usr.stamina -= 5

	usr.chakra -= 5

	if(usr.daisan == 0)
		usr.daisan = 1
		view(9) << "[usr.name] falou:<font color=red><b>Daisan no Me!"
		for(var/mob/personagens/S in oview(9))
			if(S.usandoSharingan3 == 1)
				S.verbs += /mob/areia/verb/DaisannoMe
		var/mob/daisan = new /mob/aareia/daisen(locate(usr.x,usr.y+2,usr.z))
		usr.client.eye = daisan
		daisan.dono = usr
obj/Ryuusa
	c1
		icon = 'Ryuusa_Bakuryu.dmi'
		icon_state = "1"
		density = 1
		layer = MOB_LAYER + 1000
		dir = 4
	c2
		icon = 'Ryuusa_Bakuryu.dmi'
		icon_state = "2"
		density = 1
		layer = MOB_LAYER + 1000
		dir = 4
	c3
		icon = 'Ryuusa_Bakuryu.dmi'
		icon_state = "3"
		density = 1
		layer = MOB_LAYER + 1000
		dir = 4
	b1
		icon = 'Ryuusa_Bakuryu.dmi'
		icon_state = "4"
		density = 1
		layer = MOB_LAYER + 1000
		dir = 4
	b2
		icon = 'Ryuusa_Bakuryu.dmi'
		icon_state = "5"
		density = 1
		layer = MOB_LAYER + 1000
		dir = 4
	b3
		icon = 'Ryuusa_Bakuryu.dmi'
		icon_state = "6"
		density = 1
		layer = MOB_LAYER + 100
		dir = 4
	a1
		icon = 'Ryuusa_Bakuryu.dmi'
		icon_state = "7"
		density = 1
		layer = MOB_LAYER + 1000
		dir = 4
	a2
		icon = 'Ryuusa_Bakuryu.dmi'
		icon_state = "8"
		density = 1
		layer = MOB_LAYER + 1000
		dir = 4
	a3
		icon = 'Ryuusa_Bakuryu.dmi'
		icon_state = "9"
		density = 1
		layer = MOB_LAYER + 1000
		dir = 4
mob/tornado
	a1
		icon = 'tornado1.dmi'
		icon_state = "1"
		density = 1
		layer = MOB_LAYER + 1000
	a2
		icon = 'tornado1.dmi'
		icon_state = "2"
		density = 1
		layer = MOB_LAYER + 1000
	a3
		icon = 'tornado1.dmi'
		icon_state = "3"
		density = 1
		layer = MOB_LAYER + 1000
	b1
		icon = 'tornado1.dmi'
		icon_state = "4"
		density = 1
		layer = MOB_LAYER + 1000
	b2
		icon = 'tornado1.dmi'
		icon_state = "5"
		density = 1
		layer = MOB_LAYER + 1000
	b3
		icon = 'tornado1.dmi'
		icon_state = "6"
		density = 1
		layer = MOB_LAYER + 1000
	c1
		icon = 'tornado1.dmi'
		icon_state = "7"
		density = 1
		layer = MOB_LAYER + 1000
	c2
		icon = 'tornado1.dmi'
		icon_state = "8"
		density = 1
		layer = MOB_LAYER + 1000
	c3
		icon = 'tornado1.dmi'
		icon_state = "9"
		density = 1
		layer = MOB_LAYER + 1000
	Bump(var/mob/personagens/O)
		if(istype(O, /mob/personagens))
			var/dano1 = ((donoo.VelocidadePontos + donoo.ControlePontos + donoo.InteligenciaPontos))
			var/dano2 = round((src.donoo.VelocidadePontos / 20))
			var/dano = (dano1 * dano2)
			O.hp -= dano


			s_damage(O,dano,"black")
		for(var/mob/tornado/M in world)
			if(M.donoo == donoo)
				del(M)
		del(usr)
mob/vento/verb/Fuusam()
	set category = "Jutsus"
	set name="Fuusam"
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
	if(usr.antiflood == 1)
		spawn(20)
			usr.antiflood = 0
		return
	usr.antiflood = 1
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
	usr.icon_state = ""
	view(9) << "[usr.name] falou:<font color=red><b>Fuusam!"
	flick("leke",usr)
	if(usr.dir == 1)
		var/mob/a1 = new/mob/tornado/a1(locate(usr.x-1,usr.y+3,usr.z))
		var/mob/a2 = new/mob/tornado/a2(locate(usr.x,usr.y+3,usr.z))
		var/mob/a3 = new/mob/tornado/a3(locate(usr.x+1,usr.y+3,usr.z))
		var/mob/b1 = new/mob/tornado/b1(locate(usr.x-1,usr.y+2,usr.z))
		var/mob/b2 = new/mob/tornado/b2(locate(usr.x,usr.y+2,usr.z))
		var/mob/b3 = new/mob/tornado/b3(locate(usr.x+1,usr.y+2,usr.z))
		var/mob/c1 = new/mob/tornado/c1(locate(usr.x-1,usr.y+1,usr.z))
		var/mob/c2 = new/mob/tornado/c2(locate(usr.x,usr.y+1,usr.z))
		var/mob/c3 = new/mob/tornado/c3(locate(usr.x+1,usr.y+1,usr.z))
		a1.donoo = usr
		a2.donoo = usr
		a3.donoo = usr
		c1.donoo = usr
		c2.donoo = usr
		c3.donoo = usr
		b1.donoo = usr
		b2.donoo = usr
		b3.donoo = usr
		walk(a1,NORTH,1)
		walk(a2,NORTH,1)
		walk(a3,NORTH,1)
		walk(b1,NORTH,1)
		walk(b2,NORTH,1)
		walk(b3,NORTH,1)
		walk(c1,NORTH,1)
		walk(c2,NORTH,1)
		walk(c3,NORTH,1)
		sleep(50)
		usr.antiflood = 0
		del(a1)
		del(a2)
		del(a3)
		del(b1)
		del(b2)
		del(b3)
		del(c1)
		del(c2)
		del(c3)
	if(usr.dir == 2)
		var/a1 = new/mob/tornado/a1(locate(usr.x-1,usr.y-1,usr.z))
		var/a2 = new/mob/tornado/a2(locate(usr.x,usr.y-1,usr.z))
		var/a3 = new/mob/tornado/a3(locate(usr.x+1,usr.y-1,usr.z))
		var/b1 = new/mob/tornado/b1(locate(usr.x-1,usr.y-2,usr.z))
		var/b2 = new/mob/tornado/b2(locate(usr.x,usr.y-2,usr.z))
		var/b3 = new/mob/tornado/b3(locate(usr.x+1,usr.y-2,usr.z))
		var/c1 = new/mob/tornado/c1(locate(usr.x-1,usr.y-3,usr.z))
		var/c2 = new/mob/tornado/c2(locate(usr.x,usr.y-3,usr.z))
		var/c3 = new/mob/tornado/c3(locate(usr.x+1,usr.y-3,usr.z))
		walk(a1,SOUTH,2)
		walk(a2,SOUTH,2)
		walk(a3,SOUTH,2)
		walk(b1,SOUTH,2)
		walk(b2,SOUTH,2)
		walk(b3,SOUTH,2)
		walk(c1,SOUTH,2)
		walk(c2,SOUTH,2)
		walk(c3,SOUTH,2)
		sleep(50)
		usr.antiflood = 0
		del(a1)
		del(a2)
		del(a3)
		del(b1)
		del(b2)
		del(b3)
		del(c1)
		del(c2)
		del(c3)
	if(usr.dir == 8)
		var/a1 = new/mob/tornado/a1(locate(usr.x-3,usr.y+2,usr.z))
		var/a2 = new/mob/tornado/a2(locate(usr.x-2,usr.y+2,usr.z))
		var/a3 = new/mob/tornado/a3(locate(usr.x-1,usr.y+2,usr.z))
		var/b1 = new/mob/tornado/b1(locate(usr.x-3,usr.y+1,usr.z))
		var/b2 = new/mob/tornado/b2(locate(usr.x-2,usr.y+1,usr.z))
		var/b3 = new/mob/tornado/b3(locate(usr.x-1,usr.y+1,usr.z))
		var/c1 = new/mob/tornado/c1(locate(usr.x-3,usr.y,usr.z))
		var/c2 = new/mob/tornado/c2(locate(usr.x-2,usr.y,usr.z))
		var/c3 = new/mob/tornado/c3(locate(usr.x-1,usr.y,usr.z))
		walk(a1,WEST,2)
		walk(a2,WEST,2)
		walk(a3,WEST,2)
		walk(b1,WEST,2)
		walk(b2,WEST,2)
		walk(b3,WEST,2)
		walk(c1,WEST,2)
		walk(c2,WEST,2)
		walk(c3,WEST,1)
		sleep(50)
		usr.antiflood = 0
		del(a1)
		del(a2)
		del(a3)
		del(b1)
		del(b2)
		del(b3)
		del(c1)
		del(c2)
		del(c3)
	if(usr.dir == 4)
		var/a1 = new/mob/tornado/a1(locate(usr.x+1,usr.y+2,usr.z))
		var/a2 = new/mob/tornado/a2(locate(usr.x+2,usr.y+2,usr.z))
		var/a3 = new/mob/tornado/a3(locate(usr.x+3,usr.y+2,usr.z))
		var/b1 = new/mob/tornado/b1(locate(usr.x+1,usr.y+1,usr.z))
		var/b2 = new/mob/tornado/b2(locate(usr.x+2,usr.y+1,usr.z))
		var/b3 = new/mob/tornado/b3(locate(usr.x+3,usr.y+1,usr.z))
		var/c1 = new/mob/tornado/c1(locate(usr.x+1,usr.y,usr.z))
		var/c2 = new/mob/tornado/c2(locate(usr.x+2,usr.y,usr.z))
		var/c3 = new/mob/tornado/c3(locate(usr.x+3,usr.y,usr.z))
		walk(a1,EAST,2)
		walk(a2,EAST,2)
		walk(a3,EAST,2)
		walk(b1,EAST,2)
		walk(b2,EAST,2)
		walk(b3,EAST,2)
		walk(c1,EAST,2)
		walk(c2,EAST,2)
		walk(c3,EAST,2)
		sleep(50)
		usr.antiflood = 0
		del(a1)
		del(a2)
		del(a3)
		del(b1)
		del(b2)
		del(b3)
		del(c1)
		del(c2)
		del(c3)

mob/Suna
	Shuriken1
		icon = 'SunaShuriken.dmi'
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
							var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ForcaPontos + usr.dono.InteligenciaPontos)/100)
							var/dano2 = round((usr.dono.VelocidadePontos / 10))
							var/dano = (dano1 * dano2)
							O.hp -= dano


							s_damage(O,dano,"black")
							del(usr)
							KO(O)
					else
						var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ForcaPontos + usr.dono.InteligenciaPontos)/100)
						var/dano2 = round((usr.dono.VelocidadePontos / 10))
						var/dano = (dano1 * dano2)
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/Suna
	Shuriken2
		icon = 'SunaShuriken.dmi'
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
							var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ForcaPontos + usr.dono.InteligenciaPontos)/100)
							var/dano2 = round((usr.dono.VelocidadePontos / 10))
							var/dano = (dano1 * dano2)
							O.hp -= dano


							s_damage(O,dano,"black")
							del(usr)
							KO(O)
					else
						var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ForcaPontos + usr.dono.InteligenciaPontos)/100)
						var/dano2 = round((usr.dono.VelocidadePontos / 10))
						var/dano = (dano1 * dano2)
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/Suna
	Shuriken3
		icon = 'SunaShuriken.dmi'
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
							var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ForcaPontos + usr.dono.InteligenciaPontos)/100)
							var/dano2 = round((usr.dono.VelocidadePontos / 10))
							var/dano = (dano1 * dano2)
							O.hp -= dano


							s_damage(O,dano,"black")
							del(usr)
							KO(O)
					else
						var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ForcaPontos + usr.dono.InteligenciaPontos)/100)
						var/dano2 = round((usr.dono.VelocidadePontos / 10))
						var/dano = (dano1 * dano2)
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/Suna
	Shuriken4
		icon = 'SunaShuriken.dmi'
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
							var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ForcaPontos + usr.dono.InteligenciaPontos)/100)
							var/dano2 = round((usr.dono.VelocidadePontos / 10))
							var/dano = (dano1 * dano2)
							O.hp -= dano


							s_damage(O,dano,"black")
							del(usr)
							KO(O)
					else
						var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ForcaPontos + usr.dono.InteligenciaPontos)/100)
						var/dano2 = round((usr.dono.VelocidadePontos / 10))
						var/dano = (dano1 * dano2)
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/sbasicos/verb/SunaShurikenNoJutsu()
	set category = "Jutsus"
	set name="Suna Shuriken No Jutsu"
	if(usr.stamina <=5)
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
	usr.stamina -= 5

	usr.chakra -= 20

	view(10) << "[usr.name] falou:<font color=green><b> Suna Shuriken No Jutsu!"
	for(var/mob/personagens/S in oview(9))
		if(S.usandoSharingan3 == 1)
			S.verbs += /mob/sbasicos/verb/SunaShurikenNoJutsu
	if(((ControlePontos + InteligenciaPontos + FolegoPontos)) < 150)
		var/randomkh = rand(1,2)
		if(randomkh == 1)
			if(usr.dir == 1)
				var/mob/katon = new/mob/Suna/Shuriken1(locate(usr.x,usr.y,usr.z))
				katon.dono = usr
				if(usr.usandoSuimen == 1)
					katon.usandoSuimen = 1
				walk(katon,NORTH,1)
			if(usr.dir == 2)
				var/mob/katon = new/mob/Suna/Shuriken2(locate(usr.x,usr.y,usr.z))
				katon.dono = usr
				if(usr.usandoSuimen == 1)
					katon.usandoSuimen = 1
				walk(katon,SOUTH,1)
			if(usr.dir == 4)
				var/mob/katon = new/mob/Suna/Shuriken3(locate(usr.x,usr.y,usr.z))
				katon.dono = usr
				if(usr.usandoSuimen == 1)
					katon.usandoSuimen = 1
				walk(katon,EAST,1)
			if(usr.dir == 8)
				var/mob/katon = new/mob/Suna/Shuriken4(locate(usr.x,usr.y,usr.z))
				katon.dono = usr
				if(usr.usandoSuimen == 1)
					katon.usandoSuimen = 1
				walk(katon,WEST,1)
		else
			return
	else
		if(usr.dir == 1)
			var/mob/katon = new/mob/Suna/Shuriken1(locate(usr.x,usr.y,usr.z))
			katon.dono = usr
			if(usr.usandoSuimen == 1)
				katon.usandoSuimen = 1
			walk(katon,NORTH,1)
		if(usr.dir == 2)
			var/mob/katon = new/mob/Suna/Shuriken2(locate(usr.x,usr.y,usr.z))
			katon.dono = usr
			if(usr.usandoSuimen == 1)
				katon.usandoSuimen = 1
			walk(katon,SOUTH,1)
		if(usr.dir == 4)
			var/mob/katon = new/mob/Suna/Shuriken3(locate(usr.x,usr.y,usr.z))
			katon.dono = usr
			if(usr.usandoSuimen == 1)
				katon.usandoSuimen = 1
			walk(katon,EAST,1)
		if(usr.dir == 8)
			var/mob/katon = new/mob/Suna/Shuriken4(locate(usr.x,usr.y,usr.z))
			katon.dono = usr
			if(usr.usandoSuimen == 1)
				katon.usandoSuimen = 1
			walk(katon,WEST,1)

mob/sbasicos/verb/SunaOtori()
	set category = "Jutsus"
	set name="Suna Otori"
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
		view(10) << "[usr.name] falou:<font color=red><b>Suna Otori!"
		return
	else
		view(10) << "[usr.name] falou:<font color=red><b>Suna Otori!"
		for(var/mob/personagens/S in oview(9))
			if(S.usandoSharingan3 == 1)
				S.verbs += /mob/sbasicos/verb/SunaOtori
		var/mob/t = new/mob/kawamiri/madeira(locate(usr.x,usr.y,usr.z))
		t.dono = usr.name
		t.name = usr.name
		t.icon = usr.icon
		t.overlays = usr.overlays
		t.kawamirix = 1
		var/ticon = usr.icon
		usr.overlays -= usr.overlays
		usr.icon = 'xmale.dmi'
		usr.icon_state = ""
		usr.invisibility = 1
		usr.kawamiri = 1
		spawn(50)
			usr.invisibility = 0
			t.icon = 'suna.dmi'
			t.icon_state = "areia"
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
obj/xuva
	areia
		icon = 'xuva.dmi'
		icon_state = "areia"

mob/sbasicos/verb/SunaNoMuya()
	set category = "Jutsus"
	set name="Suna No Muya"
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
	if(usr.antiflood == 1)
		spawn(20)
			usr.antiflood = 0
		return
	usr.antiflood = 1
	usr.stamina -= 5

	usr.chakra -= 30

	if((usr.ControlePontos + usr.InteligenciaPontos + usr.FolegoPontos) < 200)
		view(10) << "[usr.name] falou:<font color=red><b>Suna No Muya!"
		return
	else
		view(10) << "[usr.name] falou:<font color=red><b>Suna No Muya!"
	/*for(var/mob/personagens/S in oview(9))
		if(S.usandoSharingan3 == 1)
			S.verbs += /mob/SunaBunshin/verb/SunaBunshinnoJutsu*/
		var/dano1 = ((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos) / 100)
		var/dano2 = round((usr.VelocidadePontos / 100))
		var/dano = (dano1 * dano2)
		for(var/mob/personagens/M in oview(3))
			var/x = new/obj/xuva/areia
			M.overlays += x
			M.hp -= dano

			s_damage(M,dano,"black")
			M.KO()
			spawn(30)
				M.overlays -= x
				usr.antiflood = 0




mob/Suna
	kirikiri1
		icon = 'kirikiri.dmi'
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


								s_damage(O,dano,"black")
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
mob/Suna
	kirikiri2
		icon = 'kirikiri.dmi'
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
mob/Suna
	kirikiri3
		icon = 'kirikiri.dmi'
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
mob/Suna
	kirikiri4
		icon = 'kirikiri.dmi'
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
mob/sbasicos/verb/kirikiriNoJutsu()
	set category = "Jutsus"
	set name="Kirikiri"
	if(usr.stamina <=20)
		usr << "Você está sem energia!"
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
	usr.antiflood = 1
	sleep(5)
	usr.antiflood = 0
	usr.stamina -= 20

	usr.chakra -= 60

	sleep(20)
	view(10) << "[usr.name] falou:<font color=green><b> Suna kirikiri No Jutsu!"
	if(((ControlePontos + InteligenciaPontos + FolegoPontos)) < 150)
		flick("leke",usr)
		var/randomkh = rand(1,2)
		if(randomkh == 1)
			if(usr.dir == 1)
				var/mob/katon = new/mob/Suna/kirikiri1(locate(usr.x,usr.y,usr.z))
				katon.dono = usr
				if(usr.usandoSuimen == 1)
					katon.usandoSuimen = 1
				walk(katon,NORTH,1)
			if(usr.dir == 2)
				var/mob/katon = new/mob/Suna/kirikiri2(locate(usr.x,usr.y,usr.z))
				katon.dono = usr
				if(usr.usandoSuimen == 1)
					katon.usandoSuimen = 1
				walk(katon,SOUTH,1)
			if(usr.dir == 4)
				var/mob/katon = new/mob/Suna/kirikiri3(locate(usr.x,usr.y,usr.z))
				katon.dono = usr
				if(usr.usandoSuimen == 1)
					katon.usandoSuimen = 1
				walk(katon,EAST,1)
			if(usr.dir == 8)
				var/mob/katon = new/mob/Suna/kirikiri4(locate(usr.x,usr.y,usr.z))
				katon.dono = usr
				if(usr.usandoSuimen == 1)
					katon.usandoSuimen = 1
				walk(katon,WEST,1)
		else
			return
	else
		flick("leke",usr)
		if(usr.dir == 1)
			var/mob/katon = new/mob/Suna/kirikiri1(locate(usr.x,usr.y,usr.z))
			katon.dono = usr
			if(usr.usandoSuimen == 1)
				katon.usandoSuimen = 1
			walk(katon,NORTH,1)
		if(usr.dir == 2)
			var/mob/katon = new/mob/Suna/kirikiri2(locate(usr.x,usr.y,usr.z))
			katon.dono = usr
			if(usr.usandoSuimen == 1)
				katon.usandoSuimen = 1
			walk(katon,SOUTH,1)
		if(usr.dir == 4)
			var/mob/katon = new/mob/Suna/kirikiri3(locate(usr.x+1,usr.y,usr.z))
			katon.dono = usr
			if(usr.usandoSuimen == 1)
				katon.usandoSuimen = 1
			walk(katon,EAST,1)
		if(usr.dir == 8)
			var/mob/katon = new/mob/Suna/kirikiri4(locate(usr.x-1,usr.y,usr.z))
			katon.dono = usr
			if(usr.usandoSuimen == 1)
				katon.usandoSuimen = 1
			walk(katon,WEST,1)

mob/Suna
	fusajin1
		icon = 'fusajin.dmi'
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
							if(dano > 400)
								O.hp -= 400


								s_damage(O,400,"black")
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
						if(dano > 400)
							O.hp -= 400


							s_damage(O,400,"black")
							del(usr)
							KO(O)
							return
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/Suna
	fusajin2
		icon = 'fusajin.dmi'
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
							if(dano > 400)
								O.hp -= 400


								s_damage(O,400,"black")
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
						if(dano > 400)
							O.hp -= 400


							s_damage(O,400,"black")
							del(usr)
							KO(O)
							return
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/Suna
	fusajin3
		icon = 'fusajin.dmi'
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
							if(dano > 400)
								O.hp -= 400


								s_damage(O,400,"black")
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
						if(dano > 400)
							O.hp -= 400


							s_damage(O,400,"black")
							del(usr)
							KO(O)
							return
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/Suna
	fusajin4
		icon = 'fusajin.dmi'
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
							if(dano > 400)
								O.hp -= 400


								s_damage(O,400,"black")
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
						if(dano > 400)
							O.hp -= 400


							s_damage(O,400,"black")
							del(usr)
							KO(O)
							return
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/sbasicos/verb/fusajinNoJutsu()
	set category = "Jutsus"
	set name="Fusajin No Jutsu"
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
	if(usr.antiflood == 1)
		spawn(20)
			usr.antiflood = 0
		return
	usr.antiflood = 1
	sleep(5)
	usr.antiflood = 0
	usr.stamina -= 5

	usr.chakra -= 30

	sleep(20)
	view(10) << "[usr.name] falou:<font color=green><b> Suna fusajin No Jutsu!"
	if(((ControlePontos + InteligenciaPontos + FolegoPontos)) < 150)
		flick("leke",usr)
		var/randomkh = rand(1,2)
		if(randomkh == 1)
			if(usr.dir == 1)
				var/mob/katon = new/mob/Suna/fusajin1(locate(usr.x,usr.y,usr.z))
				var/mob/katon2 = new/mob/Suna/fusajin1(locate(usr.x-1,usr.y,usr.z))
				var/mob/katon3 = new/mob/Suna/fusajin1(locate(usr.x+1,usr.y,usr.z))
				katon.dono = usr
				katon2.dono = usr
				katon3.dono = usr
				if(usr.usandoSuimen == 1)
					katon.usandoSuimen = 1
					katon2.usandoSuimen = 1
					katon3.usandoSuimen = 1
				walk(katon,NORTH,1)
				walk(katon2,NORTH,1)
				walk(katon3,NORTH,1)
			if(usr.dir == 2)
				var/mob/katon = new/mob/Suna/fusajin2(locate(usr.x,usr.y,usr.z))
				var/mob/katon2 = new/mob/Suna/fusajin2(locate(usr.x-1,usr.y,usr.z))
				var/mob/katon3 = new/mob/Suna/fusajin2(locate(usr.x+1,usr.y,usr.z))
				katon.dono = usr
				katon2.dono = usr
				katon3.dono = usr
				if(usr.usandoSuimen == 1)
					katon.usandoSuimen = 1
					katon2.usandoSuimen = 1
					katon3.usandoSuimen = 1
				walk(katon,SOUTH,1)
				walk(katon2,SOUTH,1)
				walk(katon3,SOUTH,1)
			if(usr.dir == 4)
				var/mob/katon = new/mob/Suna/fusajin3(locate(usr.x,usr.y,usr.z))
				var/mob/katon2 = new/mob/Suna/fusajin3(locate(usr.x-1,usr.y,usr.z))
				var/mob/katon3 = new/mob/Suna/fusajin3(locate(usr.x+1,usr.y,usr.z))
				katon.dono = usr
				katon2.dono = usr
				katon3.dono = usr
				if(usr.usandoSuimen == 1)
					katon.usandoSuimen = 1
					katon2.usandoSuimen = 1
					katon3.usandoSuimen = 1
				walk(katon,EAST,1)
				walk(katon2,EAST,1)
				walk(katon3,EAST,1)
			if(usr.dir == 8)
				var/mob/katon = new/mob/Suna/fusajin4(locate(usr.x,usr.y,usr.z))
				var/mob/katon2 = new/mob/Suna/fusajin4(locate(usr.x,usr.y+1,usr.z))
				var/mob/katon3 = new/mob/Suna/fusajin4(locate(usr.x,usr.y-1,usr.z))
				katon.dono = usr
				katon2.dono = usr
				katon3.dono = usr
				if(usr.usandoSuimen == 1)
					katon.usandoSuimen = 1
					katon2.usandoSuimen = 1
					katon3.usandoSuimen = 1
				walk(katon,WEST,1)
				walk(katon2,WEST,1)
				walk(katon3,WEST,1)
		else
			return
	else
		flick("leke",usr)
		if(usr.dir == 1)
			var/mob/katon = new/mob/Suna/fusajin1(locate(usr.x,usr.y,usr.z))
			var/mob/katon2 = new/mob/Suna/fusajin1(locate(usr.x-1,usr.y,usr.z))
			var/mob/katon3 = new/mob/Suna/fusajin1(locate(usr.x+1,usr.y,usr.z))
			katon.dono = usr
			katon2.dono = usr
			katon3.dono = usr
			if(usr.usandoSuimen == 1)
				katon.usandoSuimen = 1
				katon2.usandoSuimen = 1
				katon3.usandoSuimen = 1
			walk(katon,NORTH,1)
			walk(katon2,NORTH,1)
			walk(katon3,NORTH,1)
		if(usr.dir == 2)
			var/mob/katon = new/mob/Suna/fusajin2(locate(usr.x,usr.y,usr.z))
			var/mob/katon2 = new/mob/Suna/fusajin2(locate(usr.x-1,usr.y,usr.z))
			var/mob/katon3 = new/mob/Suna/fusajin2(locate(usr.x+1,usr.y,usr.z))
			katon.dono = usr
			katon2.dono = usr
			katon3.dono = usr
			if(usr.usandoSuimen == 1)
				katon.usandoSuimen = 1
				katon2.usandoSuimen = 1
				katon3.usandoSuimen = 1
			walk(katon,SOUTH,1)
			walk(katon2,SOUTH,1)
			walk(katon3,SOUTH,1)
		if(usr.dir == 4)
			var/mob/katon = new/mob/Suna/fusajin3(locate(usr.x,usr.y,usr.z))
			var/mob/katon2 = new/mob/Suna/fusajin3(locate(usr.x-1,usr.y,usr.z))
			var/mob/katon3 = new/mob/Suna/fusajin3(locate(usr.x+1,usr.y,usr.z))
			katon.dono = usr
			katon2.dono = usr
			katon3.dono = usr
			if(usr.usandoSuimen == 1)
				katon.usandoSuimen = 1
				katon2.usandoSuimen = 1
				katon3.usandoSuimen = 1
			walk(katon,EAST,1)
			walk(katon2,EAST,1)
			walk(katon3,EAST,1)
		if(usr.dir == 8)
			var/mob/katon = new/mob/Suna/fusajin4(locate(usr.x,usr.y,usr.z))
			var/mob/katon2 = new/mob/Suna/fusajin4(locate(usr.x,usr.y+1,usr.z))
			var/mob/katon3 = new/mob/Suna/fusajin4(locate(usr.x,usr.y-1,usr.z))
			katon.dono = usr
			katon2.dono = usr
			katon3.dono = usr
			if(usr.usandoSuimen == 1)
				katon.usandoSuimen = 1
				katon2.usandoSuimen = 1
				katon3.usandoSuimen = 1
			walk(katon,WEST,1)
			walk(katon2,WEST,1)
			walk(katon3,WEST,1)
mob/sbasicos/verb/fusajinNoJutsu2()
	set category = "Jutsus"
	set name="Fusajin No Jutsu 2"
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
	if(usr.antiflood == 1)
		spawn(20)
			usr.antiflood = 0
		return
	usr.antiflood = 1
	sleep(5)
	usr.antiflood = 0
	usr.stamina -= 5

	usr.chakra -= 30

	sleep(20)
	view(10) << "[usr.name] falou:<font color=green><b> Suna fusajin No Jutsu!"
	if(((ControlePontos + InteligenciaPontos + FolegoPontos)) < 150)
		flick("leke",usr)
		var/randomkh = rand(1,2)
		if(randomkh == 1)
			if(usr.dir == 1)
				var/mob/katon = new/mob/Suna/fusajin1(locate(usr.x,usr.y,usr.z))
				var/mob/katon2 = new/mob/Suna/fusajin1(locate(usr.x-1,usr.y,usr.z))
				var/mob/katon3 = new/mob/Suna/fusajin1(locate(usr.x+1,usr.y,usr.z))
				var/mob/katon4 = new/mob/Suna/fusajin1(locate(usr.x+2,usr.y,usr.z))
				var/mob/katon5= new/mob/Suna/fusajin1(locate(usr.x-2,usr.y,usr.z))
				katon.dono = usr
				katon2.dono = usr
				katon3.dono = usr
				katon4.dono = usr
				katon5.dono = usr
				if(usr.usandoSuimen == 1)
					katon.usandoSuimen = 1
					katon2.usandoSuimen = 1
					katon3.usandoSuimen = 1
					katon4.usandoSuimen = 1
					katon5.usandoSuimen = 1
				walk(katon,NORTH,1)
				walk(katon2,NORTH,1)
				walk(katon3,NORTH,1)
				walk(katon4,NORTH,1)
				walk(katon5,NORTH,1)
			if(usr.dir == 2)
				var/mob/katon = new/mob/Suna/fusajin2(locate(usr.x,usr.y,usr.z))
				var/mob/katon2 = new/mob/Suna/fusajin2(locate(usr.x-1,usr.y,usr.z))
				var/mob/katon3 = new/mob/Suna/fusajin2(locate(usr.x+1,usr.y,usr.z))
				var/mob/katon4 = new/mob/Suna/fusajin2(locate(usr.x-2,usr.y,usr.z))
				var/mob/katon5 = new/mob/Suna/fusajin2(locate(usr.x+2,usr.y,usr.z))
				katon.dono = usr
				katon2.dono = usr
				katon3.dono = usr
				katon4.dono = usr
				katon5.dono = usr
				if(usr.usandoSuimen == 1)
					katon.usandoSuimen = 1
					katon2.usandoSuimen = 1
					katon3.usandoSuimen = 1
					katon4.usandoSuimen = 1
					katon5.usandoSuimen = 1
				walk(katon,SOUTH,1)
				walk(katon2,SOUTH,1)
				walk(katon3,SOUTH,1)
				walk(katon4,SOUTH,1)
				walk(katon5,SOUTH,1)
			if(usr.dir == 4)
				var/mob/katon = new/mob/Suna/fusajin3(locate(usr.x,usr.y,usr.z))
				var/mob/katon2 = new/mob/Suna/fusajin3(locate(usr.x-1,usr.y,usr.z))
				var/mob/katon3 = new/mob/Suna/fusajin3(locate(usr.x+1,usr.y,usr.z))
				var/mob/katon4 = new/mob/Suna/fusajin3(locate(usr.x-2,usr.y,usr.z))
				var/mob/katon5 = new/mob/Suna/fusajin3(locate(usr.x+2,usr.y,usr.z))
				katon.dono = usr
				katon2.dono = usr
				katon3.dono = usr
				katon4.dono = usr
				katon5.dono = usr
				if(usr.usandoSuimen == 1)
					katon.usandoSuimen = 1
					katon2.usandoSuimen = 1
					katon3.usandoSuimen = 1
					katon4.usandoSuimen = 1
					katon5.usandoSuimen = 1
				walk(katon,EAST,1)
				walk(katon2,EAST,1)
				walk(katon3,EAST,1)
				walk(katon4,EAST,1)
				walk(katon5,EAST,1)
			if(usr.dir == 8)
				var/mob/katon = new/mob/Suna/fusajin4(locate(usr.x,usr.y,usr.z))
				var/mob/katon2 = new/mob/Suna/fusajin4(locate(usr.x,usr.y+1,usr.z))
				var/mob/katon3 = new/mob/Suna/fusajin4(locate(usr.x,usr.y-1,usr.z))
				var/mob/katon4 = new/mob/Suna/fusajin4(locate(usr.x,usr.y+2,usr.z))
				var/mob/katon5 = new/mob/Suna/fusajin4(locate(usr.x,usr.y-2,usr.z))
				katon.dono = usr
				katon2.dono = usr
				katon3.dono = usr
				katon4.dono = usr
				katon5.dono = usr
				if(usr.usandoSuimen == 1)
					katon.usandoSuimen = 1
					katon2.usandoSuimen = 1
					katon3.usandoSuimen = 1
					katon4.usandoSuimen = 1
					katon5.usandoSuimen = 1
				walk(katon,WEST,1)
				walk(katon2,WEST,1)
				walk(katon3,WEST,1)
				walk(katon4,WEST,1)
				walk(katon5,WEST,1)
		else
			return
	else
		flick("leke",usr)
		if(usr.dir == 1)
			var/mob/katon = new/mob/Suna/fusajin1(locate(usr.x,usr.y,usr.z))
			var/mob/katon2 = new/mob/Suna/fusajin1(locate(usr.x-1,usr.y,usr.z))
			var/mob/katon3 = new/mob/Suna/fusajin1(locate(usr.x+1,usr.y,usr.z))
			var/mob/katon4 = new/mob/Suna/fusajin1(locate(usr.x+2,usr.y,usr.z))
			var/mob/katon5= new/mob/Suna/fusajin1(locate(usr.x-2,usr.y,usr.z))
			katon.dono = usr
			katon2.dono = usr
			katon3.dono = usr
			katon4.dono = usr
			katon5.dono = usr
			if(usr.usandoSuimen == 1)
				katon.usandoSuimen = 1
				katon2.usandoSuimen = 1
				katon3.usandoSuimen = 1
				katon4.usandoSuimen = 1
				katon5.usandoSuimen = 1
			walk(katon,NORTH,1)
			walk(katon2,NORTH,1)
			walk(katon3,NORTH,1)
			walk(katon4,NORTH,1)
			walk(katon5,NORTH,1)
		if(usr.dir == 2)
			var/mob/katon = new/mob/Suna/fusajin2(locate(usr.x,usr.y,usr.z))
			var/mob/katon2 = new/mob/Suna/fusajin2(locate(usr.x-1,usr.y,usr.z))
			var/mob/katon3 = new/mob/Suna/fusajin2(locate(usr.x+1,usr.y,usr.z))
			var/mob/katon4 = new/mob/Suna/fusajin2(locate(usr.x-2,usr.y,usr.z))
			var/mob/katon5 = new/mob/Suna/fusajin2(locate(usr.x+2,usr.y,usr.z))
			katon.dono = usr
			katon2.dono = usr
			katon3.dono = usr
			katon4.dono = usr
			katon5.dono = usr
			if(usr.usandoSuimen == 1)
				katon.usandoSuimen = 1
				katon2.usandoSuimen = 1
				katon3.usandoSuimen = 1
				katon4.usandoSuimen = 1
				katon5.usandoSuimen = 1
			walk(katon,SOUTH,1)
			walk(katon2,SOUTH,1)
			walk(katon3,SOUTH,1)
			walk(katon4,SOUTH,1)
			walk(katon5,SOUTH,1)
		if(usr.dir == 4)
			var/mob/katon = new/mob/Suna/fusajin3(locate(usr.x,usr.y,usr.z))
			var/mob/katon2 = new/mob/Suna/fusajin3(locate(usr.x-1,usr.y,usr.z))
			var/mob/katon3 = new/mob/Suna/fusajin3(locate(usr.x+1,usr.y,usr.z))
			var/mob/katon4 = new/mob/Suna/fusajin3(locate(usr.x-2,usr.y,usr.z))
			var/mob/katon5 = new/mob/Suna/fusajin3(locate(usr.x+2,usr.y,usr.z))
			katon.dono = usr
			katon2.dono = usr
			katon3.dono = usr
			katon4.dono = usr
			katon5.dono = usr
			if(usr.usandoSuimen == 1)
				katon.usandoSuimen = 1
				katon2.usandoSuimen = 1
				katon3.usandoSuimen = 1
				katon4.usandoSuimen = 1
				katon5.usandoSuimen = 1
			walk(katon,EAST,1)
			walk(katon2,EAST,1)
			walk(katon3,EAST,1)
			walk(katon4,EAST,1)
			walk(katon5,EAST,1)
		if(usr.dir == 8)
			var/mob/katon = new/mob/Suna/fusajin4(locate(usr.x,usr.y,usr.z))
			var/mob/katon2 = new/mob/Suna/fusajin4(locate(usr.x,usr.y+1,usr.z))
			var/mob/katon3 = new/mob/Suna/fusajin4(locate(usr.x,usr.y-1,usr.z))
			var/mob/katon4 = new/mob/Suna/fusajin4(locate(usr.x,usr.y+2,usr.z))
			var/mob/katon5 = new/mob/Suna/fusajin4(locate(usr.x,usr.y-2,usr.z))
			katon.dono = usr
			katon2.dono = usr
			katon3.dono = usr
			katon4.dono = usr
			katon5.dono = usr
			if(usr.usandoSuimen == 1)
				katon.usandoSuimen = 1
				katon2.usandoSuimen = 1
				katon3.usandoSuimen = 1
				katon4.usandoSuimen = 1
				katon5.usandoSuimen = 1
			walk(katon,WEST,1)
			walk(katon2,WEST,1)
			walk(katon3,WEST,1)
			walk(katon4,WEST,1)
			walk(katon5,WEST,1)
mob/var
	Sunabunshin
obj/SunaBunshin
	SunaBunshin
		icon = 'sunabunshin.dmi'
		icon_state = ""
		density = 1
mob/SunaBunshin/verb/SunaBunshinnoJutsu()
	set category = "Jutsus"
	set name="Suna Bunshin no Jutsu"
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
	if(usr.SunaBunshin == 1)
		usr << "Você já está usando essa tecnica!"
		return
	usr.stamina -= 10

	usr.chakra -= 20

	usr.icon_state = "selo"
	usr.overlays += /obj/selos/concentrando
	sleep(3)
	usr.overlays -= /obj/selos/concentrando
	usr.overlays += /obj/fumaca/fumaca
	spawn(5)
	usr.overlays -= /obj/fumaca/fumaca
	usr.icon_state = ""
	usr.chakra -= 30

	view(10) << "[usr.name] falou:<font color=red><b>Suna Bunshin no Jutsu!"
	/*for(var/mob/personagens/S in oview(9))
		if(S.usandoSharingan3 == 1)
			S.verbs += /mob/SunaBunshin/verb/SunaBunshinnoJutsu*/
	if(((VelocidadePontos + ControlePontos + InteligenciaPontos)) < 200)
		return
	var/mob/t = new/mob/personagens/clone2(locate(usr.x-1,usr.y,usr.z))
	t.overlays += /obj/SunaBunshin/SunaBunshin
	usr.SunaBunshin = 1
	sleep(20)
	t.icon = usr.icon
	t.overlays = usr.overlays
	t.name = usr.name
	t.SunaBunshin = 1 // ONDE EO
	t.dono = usr
	usr.verbs += /mob/SunaBunshin/verb/Norte
	usr.verbs += /mob/SunaBunshin/verb/Sul
	usr.verbs += /mob/SunaBunshin/verb/Leste
	usr.verbs += /mob/SunaBunshin/verb/Oeste
	usr.verbs += /mob/SunaBunshin/verb/Desfazer
	usr.verbs += /mob/SunaBunshin/verb/Atacar

mob/SunaBunshin
	verb/Atacar()
		set category = "Sunabunshin"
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
mob/SunaBunshin/verb/Norte()
	set category = "Sunabunshin"
	set name="Norte"
	for(var/mob/personagens/clone2/M in world)
		if(M.SunaBunshin == 1)
			if(M.dono == usr)
				M.Move(locate(M.x,M.y+1,M.z))
mob/SunaBunshin/verb/Sul()
	set category = "Sunabunshin"
	set name="Sul"
	for(var/mob/personagens/clone2/M in world)
		if(M.SunaBunshin == 1)
			if(M.dono == usr)
				M.Move(locate(M.x,M.y-1,M.z))
mob/SunaBunshin/verb/Leste()
	set category = "Sunabunshin"
	set name="Leste"
	for(var/mob/personagens/clone2/M in world)
		if(M.SunaBunshin == 1)
			if(M.dono == usr)
				M.Move(locate(M.x+1,M.y,M.z))
mob/SunaBunshin/verb/Oeste()
	set category = "Sunabunshin"
	set name="Oeste"
	for(var/mob/personagens/clone2/M in world)
		if(M.SunaBunshin == 1)
			if(M.dono == usr)
				M.Move(locate(M.x-1,M.y,M.z))
mob/SunaBunshin/verb/Desfazer()
	set category = "Sunabunshin"
	set name="Desfazer"
	if(usr.SunaBunshin == 1)
		usr.verbs -= /mob/Aburame/verb/Norte
		usr.verbs -= /mob/Aburame/verb/Sul
		usr.verbs -= /mob/Aburame/verb/Leste
		usr.verbs -= /mob/Aburame/verb/Oeste
		usr.verbs -= /mob/Aburame/verb/Desfazer
		usr.verbs -= /mob/SunaBunshin/verb/Atacar
		usr.SunaBunshin = 0
	for(var/mob/personagens/clone2/M in world)
		if(M.SunaBunshin == 1)
			if(M.dono == usr)
				del(M)
				usr.SunaBunshin = 0
				usr.verbs -= /mob/Aburame/verb/Norte
				usr.verbs -= /mob/Aburame/verb/Sul
				usr.verbs -= /mob/Aburame/verb/Leste
				usr.verbs -= /mob/Aburame/verb/Oeste
				usr.verbs -= /mob/Aburame/verb/Desfazer
				usr.verbs -= /mob/SunaBunshin/verb/Atacar