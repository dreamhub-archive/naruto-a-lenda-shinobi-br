mob/var
	aprendeuHakkeshouKaiten
	aprendeuJyuuken
	aprendeuByakugan
	aprendeuHakkeRokujuuyonshou
	aprendeuHakkeHyakunijuuhasshou
	aprendeuHakkeKuushou
	aprendeuHakkeSanbyakurokujyuuisshisa
mob/NPCClan
	Takashi
		name = "Takashi"
		icon = 'Mestres.dmi'
		icon_state = "Hyuuga"
		DblClick()
			set src in oview(2)
			if(usr.sclan == 0 && usr.sclan == 1)
				return
			if(usr.clan != "Hyuuga")
				return
			var/Ninjustu = ((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos))
			if(usr.aprendeuJyuuken == 0)
				if(Ninjustu < 150)
					usr << "Você é fraco!"
					return
				usr.aprendeuJyuuken = 1
				usr.verbs += /mob/Hyuuga/verb/Jyuuken
				usr << "Você aprendeu Jyuuken!"
				return
			if(usr.aprendeuByakugan == 0)
				if(Ninjustu < 200)
					usr << "Você é fraco!"
					return
				usr.aprendeuByakugan = 1
				usr.verbs += /mob/Hyuuga/verb/Byakugan
				usr << "Você aprendeu Byakugan!"
				return
			if(usr.aprendeuHakkeshouKaiten == 0)
				if(Ninjustu < 300)
					usr << "Você é fraco!"
					return
				usr.aprendeuHakkeshouKaiten = 1
				usr.verbs += /mob/Hyuuga/verb/HakkeshouKaiten
				usr << "Você aprendeu Hakkeshou Kaiten!"
				return
			if(usr.aprendeuHakkeRokujuuyonshou == 0)
				if(Ninjustu < 400)
					usr << "Você é fraco!"
					return
				usr.aprendeuHakkeRokujuuyonshou = 1
				usr.verbs += /mob/Hyuuga/verb/HakkeRokujuuyonshou
				usr << "Você aprendeu Hakke Rokujuuyonshou!"
				return
			if(usr.aprendeuHakkeHyakunijuuhasshou == 0)
				if(Ninjustu < 450)
					usr << "Você é fraco!"
					return
				usr.aprendeuHakkeHyakunijuuhasshou = 1
				usr.verbs += /mob/Hyuuga/verb/HakkeHyakunijuuhasshou
				usr << "Você aprendeu Hakke Hyakunijuuhasshou!"
				return
			if(usr.aprendeuHakkeKuushou == 0)
				if(Ninjustu < 1000)
					usr << "Você é fraco!"
					return
				usr.aprendeuHakkeKuushou = 1
				usr.verbs += /mob/Hyuuga/verb/HakkeKuushou
				usr << "Você aprendeu Hakke Kuushou!"
				return
			if(usr.aprendeuHakkeSanbyakurokujyuuisshisa == 0)
				if(Ninjustu < 2000)
					usr << "Você é fraco!"
					return
				usr.aprendeuHakkeSanbyakurokujyuuisshisa = 1
				usr.verbs += /mob/Hyuuga/verb/HakkeSanbyakurokujyuuisshisa
				usr << "Você aprendeu Hakke Sanbyakurokujyuuisshisa!"
				return
mob/Kaiten
	Kaiten1
		icon = 'Kaiten2.dmi'
		icon_state = "1"
		density = 1
	Kaiten2
		icon = 'Kaiten2.dmi'
		icon_state = "2"
		density = 1
	Kaiten3
		icon = 'Kaiten2.dmi'
		icon_state = "3"
		density = 1
	Kaiten4
		icon = 'Kaiten2.dmi'
		icon_state = "4"
		density = 1
	Kaiten5
		icon = 'Kaiten2.dmi'
		icon_state = "5"
		density = 1
	Kaiten6
		icon = 'Kaiten2.dmi'
		icon_state = "6"
		density = 1
mob/Hyuuga/verb/HakkeshouKaiten()
	set category = "Jutsus"
	set name="Hakkeshou Kaiten"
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
	if(((VelocidadePontos + ControlePontos + InteligenciaPontos)) < 200)
		return
	if(usr.move==2)
		usr << "Você está travado por um GM!"
		return
	usr.antiflood = 1
	usr.move = 0
	usr.HakkeshouKaiten = 1
	usr.chakra -= 40

	usr.icon_state = "selo"
	usr.overlays += /obj/selos/concentrando
	sleep(3)
	usr.overlays -= /obj/selos/concentrando
	usr.overlays += /obj/fumaca/fumaca
	spawn(5)
	usr.overlays -= /obj/fumaca/fumaca
	usr.icon_state = ""
	view(10) << "[usr.name] falou:<font color=red><b>Hakkeshou Kaiten!"
	var/mob/Kaiten1 = new/mob/Kaiten/Kaiten1(locate(usr.x-1,usr.y,usr.z))
	var/mob/Kaiten2 = new/mob/Kaiten/Kaiten2(locate(usr.x,usr.y,usr.z))
	var/mob/Kaiten3 = new/mob/Kaiten/Kaiten3(locate(usr.x+1,usr.y,usr.z))
	var/mob/Kaiten4 = new/mob/Kaiten/Kaiten4(locate(usr.x-1,usr.y+1,usr.z))
	var/mob/Kaiten5 = new/mob/Kaiten/Kaiten5(locate(usr.x,usr.y+1,usr.z))
	var/mob/Kaiten6 = new/mob/Kaiten/Kaiten6(locate(usr.x+1,usr.y+1,usr.z))
	Kaiten1.dono = usr
	Kaiten2.dono = usr
	Kaiten3.dono = usr
	Kaiten4.dono = usr
	Kaiten5.dono = usr
	Kaiten6.dono = usr
	spawn(50)
		usr.HakkeshouKaiten = 0
		usr.move = 1
		del(Kaiten1)
		del(Kaiten2)
		del(Kaiten3)
		del(Kaiten4)
		del(Kaiten5)
		del(Kaiten6)
		usr.antiflood = 0

mob/Hyuuga/verb/Jyuuken()
	set category = "Jutsus"
	set name="Jyuuken"
	if(usr.stamina <= 5)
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
	usr.icon_state = "selo"
	usr.overlays += /obj/selos/concentrando
	sleep(3)
	usr.overlays -= /obj/selos/concentrando
	usr.overlays += /obj/fumaca/fumaca
	spawn(5)
	usr.overlays -= /obj/fumaca/fumaca
	usr.icon_state = ""
	if(((usr.ControlePontos + usr.InteligenciaPontos + usr.FolegoPontos)) < 150)
		return
	view(10) << "[usr.name] falou:<font color=red><b>Jyuuken!"
	usr.Jyuuken = 1
	usr.overlays += 'jyuuken.dmi'
	spawn(180)
		usr.Jyuuken = 0
		usr.chakra -= 20

		usr.overlays -= 'jyuuken.dmi'
		usr << "Seu Jyuuken foi desativado!"
mob/Hyuuga/verb/Byakugan()
	set category = "Jutsus"
	set name="Byakugan"
	if(usr.stamina <= 5)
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
	if(((VelocidadePontos + ControlePontos + InteligenciaPontos)) < 150)
		return
	if(usr.Byakugan == 0)
		usr.icon_state = "selo"
		usr.overlays += /obj/selos/concentrando
		sleep(3)
		usr.overlays -= /obj/selos/concentrando
		usr.overlays += /obj/fumaca/fumaca
		spawn(5)
		usr.overlays -= /obj/fumaca/fumaca
		usr.icon_state = ""
		view(10) << "[usr.name] falou:<font color=red><b>Byakugan!"
		usr.HakkeshouKaiten = 1
		usr.Byakugan = 1
		usr.overlays += 'byakugan.dmi'
		var/obj/O = new   // This code creates the radar object and places it on the client's screen. Note how the object 'follows' the mob around as he moves. This is because the object is 'attached' to the client screen.
		O.icon = icon('Radar.dmi',"Radar")
		O.screen_loc = "NORTH,EAST"  // Place the radar at the top-right corner of the screen
		O.layer = 9999  // Set it to a high layer so nothing appears over it
		O.radar = 1
		usr.client.screen += O
		usr.client.radar = O
		Update_Radar()
	else
		usr.HakkeshouKaiten = 0
		usr.Byakugan = 0
		usr.overlays -= 'byakugan.dmi'
		usr << "Byakugan desativado!"
		for(var/obj/O in usr.client.screen)
			if(O.radar == 1)
				del O
client
	var
		obj/radar
mob/personagens/humano/New()
	..()
	Update_Radar() // Initate the radar loop

/*client/New()
	if(usr.Byakugan == 1)
		var/obj/O = new   // This code creates the radar object and places it on the client's screen. Note how the object 'follows' the mob around as he moves. This is because the object is 'attached' to the client screen.
		O.icon = icon('Radar.dmi',"Radar")
		O.screen_loc = "NORTH,EAST"  // Place the radar at the top-right corner of the screen
		O.layer = 9999  // Set it to a high layer so nothing appears over it
		src.screen += O
		src.radar = O
	..()*/

proc/Update_Radar()
	for(var/client/C)  // Loop through all non-npc players...
		if(C.radar)
			var/icon/R = icon('Radar.dmi',"Radar")  // Create an icon to draw on
			R.DrawBox(rgb(0,0,0),0,0,32,32)  // Clear the radar icon with a dark-ish green
			R.DrawBox(rgb(255,255,255), 17, 17-3, 17, 17+3)
			R.DrawBox(rgb(255,255,255), 17-3, 17, 17+3, 17)
			for(var/mob/M in oview(50))  // Search through all of the mobs...
				if(get_dist(C.mob,M) < 50 && C.mob.z == M.z && C.mob != M)  // If the mob is within 10 squares of the player, is on the same z level, and isn't itself (don't want to place yourself on it, do you?)
					var/savefile/x = 16-(C.mob.x - M.x)+1
					var/y = 16-(C.mob.y - M.y)+1
					R.DrawBox(M.team, x-1, y-1, x+1, y+1)  // Draw the blip at the proper x/y coordinates
			C.radar.icon = R  // Set the new icon onto the radar
	spawn(5)
		Update_Radar()  // Refresh the radar every 1/2 second  (feel free to play with the update speed!)


mob/proc/WalkAround()  // Simple AI for moving the mob to make things more interesting!
	step(src, pick(NORTH,SOUTH,EAST,WEST))
	spawn(rand(5,15))
		WalkAround()
obj/x64
	a1
		icon = '64.dmi'
		icon_state = "1"
		density = 0
		layer = MOB_LAYER - 1
	a2
		icon = '64.dmi'
		icon_state = "2"
		density = 0
		layer = MOB_LAYER - 1
	a3
		icon = '64.dmi'
		icon_state = "3"
		density = 0
		layer = MOB_LAYER - 1
	a4
		icon = '64.dmi'
		icon_state = "4"
		density = 0
		layer = MOB_LAYER - 1
	a5
		icon = '64.dmi'
		icon_state = "5"
		density = 0
		layer = MOB_LAYER - 1
	b1
		icon = '64.dmi'
		icon_state = "6"
		density = 0
		layer = MOB_LAYER - 1
	b2
		icon = '64.dmi'
		icon_state = "7"
		density = 0
		layer = MOB_LAYER - 1
	b3
		icon = '64.dmi'
		icon_state = "8"
		density = 0
		layer = MOB_LAYER - 1
	b4
		icon = '64.dmi'
		icon_state = "9"
		density = 0
		layer = MOB_LAYER - 1
	b5
		icon = '64.dmi'
		icon_state = "10"
		density = 0
		layer = MOB_LAYER - 1
	c1
		icon = '64.dmi'
		icon_state = "11"
		density = 0
		layer = MOB_LAYER - 1
	c2
		icon = '64.dmi'
		icon_state = "12"
		density = 0
		layer = MOB_LAYER - 1
	c3
		icon = '64.dmi'
		icon_state = "13"
		density = 0
		layer = MOB_LAYER - 1
	c4
		icon = '64.dmi'
		icon_state = "14"
		density = 0
		layer = MOB_LAYER - 1
	c5
		icon = '64.dmi'
		icon_state = "15"
		density = 0
		layer = MOB_LAYER - 1
	d1
		icon = '64.dmi'
		icon_state = "16"
		density = 0
		layer = MOB_LAYER - 1
	d2
		icon = '64.dmi'
		icon_state = "17"
		density = 0
		layer = MOB_LAYER - 1
	d3
		icon = '64.dmi'
		icon_state = "18"
		density = 0
		layer = MOB_LAYER - 1
	d4
		icon = '64.dmi'
		icon_state = "19"
		density = 0
		layer = MOB_LAYER - 1
	d5
		icon = '64.dmi'
		icon_state = "20"
		density = 0
		layer = MOB_LAYER - 1
	e1
		icon = '64.dmi'
		icon_state = "21"
		density = 0
		layer = MOB_LAYER - 1
	e2
		icon = '64.dmi'
		icon_state = "22"
		density = 0
		layer = MOB_LAYER - 1
	e3
		icon = '64.dmi'
		icon_state = "23"
		density = 0
		layer = MOB_LAYER - 1
	e4
		icon = '64.dmi'
		icon_state = "24"
		density = 0
		layer = MOB_LAYER - 1
	e5
		icon = '64.dmi'
		icon_state = "25"
		density = 0
		layer = MOB_LAYER - 1
mob/Hyuuga/verb/HakkeRokujuuyonshou()
	set category = "Jutsus"
	set name="HakkeRokujuuyonshou"
	if(usr.stamina <= 10)
		usr << "Você está sem energia!"
		return
	if(usr.chakra <= 50)
		usr << "Você está sem chakra!"
		return
	if(usr.ko == 1)
		usr << "Você está agonizado!"
		return
	if(usr.antiflood == 1)
		spawn(20)
			usr.antiflood = 0
		return
	if(usr.move==2)
		usr << "Você está travado por um GM!"
		return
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
	view(10) << "[usr.name] falou:<font color=red><b>64 Hits!"
	sleep(30)
	usr.stamina -= 10

	usr.chakra -= 50

	if(((VelocidadePontos + ControlePontos + InteligenciaPontos)) < 150)
		return
	usr.antiflood = 1
	usr.overlays += 'jyuuken.dmi'
	var/taijutsu = (usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)
	usr.Jyuuken = 1
	var/list/menu = new()
	var/list/niguem = "Niguem"
	for(var/mob/personagens/T in oview(5))
		menu += T
	for(var/mob/rounnin/T in view(5))
		menu += T
	menu += niguem
	var/A = input("Quem você deseja atacar?", "64 hits") in menu
	var/mob/ataque = A
	if(ataque == niguem)
		usr.antiflood = 0
		..()
	else
		usr.icon_state = "zan"
		sleep(10)
		usr.Move(locate(ataque.x-1,ataque.y,ataque.z))
		sleep(3)
		usr.icon_state = "sparfury"
		var/danot = round(taijutsu / rand(5,10))
		ataque.hp -= danot

		s_damage(ataque,danot,"black")

		sleep(5)
		view(2) << "<b>2 HITS!!! HAA!!!!"
		ataque.chakra -= 2


		sleep(5)
		view(2) << "<b>4 HITS!!! HAA!!!!"
		ataque.chakra -= 4


		sleep(5)
		view(2) << "<b>8 HITS!!! HAA!!!!"
		ataque.chakra -= 8


		sleep(5)
		view(2) << "<b>16 HITS!!! HAA!!!!"
		ataque.chakra -= 16


		sleep(5)
		view(2) << "<b>32 HITS!!! HAA!!!!"
		ataque.chakra -= 32


		sleep(5)
		view(2) << "<b>64 HITS!!! HAA!!!!"
		ataque.chakra -= 64

		sleep(3)
		usr.icon_state = ""
		usr.antiflood = 0
		ataque.KO()

	for(var/mob/personagens/M in oview(2))
		if((M.VelocidadePontos + M.ForcaPontos + M.InteligenciaPontos) < taijutsu)
			M.move = 0
			spawn(150)
				M.move = 1
				usr.Jyuuken = 0
				usr.overlays -= 'jyuuken.dmi'



obj/x128
	a1
		icon = '128.dmi'
		icon_state = "1"
		density = 0
		layer = MOB_LAYER - 1
	a2
		icon = '128.dmi'
		icon_state = "2"
		density = 0
		layer = MOB_LAYER - 1
	a3
		icon = '128.dmi'
		icon_state = "3"
		density = 0
		layer = MOB_LAYER - 1
	a4
		icon = '128.dmi'
		icon_state = "4"
		density = 0
		layer = MOB_LAYER - 1
	a5
		icon = '128.dmi'
		icon_state = "5"
		density = 0
		layer = MOB_LAYER - 1
	a6
		icon = '128.dmi'
		icon_state = "6"
		density = 0
		layer = MOB_LAYER - 1
	a7
		icon = '128.dmi'
		icon_state = "7"
		density = 0
		layer = MOB_LAYER - 1
	b1
		icon = '128.dmi'
		icon_state = "8"
		density = 0
		layer = MOB_LAYER - 1
	b2
		icon = '128.dmi'
		icon_state = "9"
		density = 0
		layer = MOB_LAYER - 1
	b3
		icon = '128.dmi'
		icon_state = "10"
		density = 0
		layer = MOB_LAYER - 1
	b4
		icon = '128.dmi'
		icon_state = "11"
		density = 0
		layer = MOB_LAYER - 1
	b5
		icon = '128.dmi'
		icon_state = "12"
		density = 0
		layer = MOB_LAYER - 1
	b6
		icon = '128.dmi'
		icon_state = "13"
		density = 0
		layer = MOB_LAYER - 1
	b7
		icon = '128.dmi'
		icon_state = "14"
		density = 0
		layer = MOB_LAYER - 1
	c1
		icon = '128.dmi'
		icon_state = "15"
		density = 0
		layer = MOB_LAYER - 1
	c2
		icon = '128.dmi'
		icon_state = "16"
		density = 0
		layer = MOB_LAYER - 1
	c3
		icon = '128.dmi'
		icon_state = "17"
		density = 0
		layer = MOB_LAYER - 1
	c4
		icon = '128.dmi'
		icon_state = "18"
		density = 0
		layer = MOB_LAYER - 1
	c5
		icon = '128.dmi'
		icon_state = "19"
		density = 0
		layer = MOB_LAYER - 1
	c6
		icon = '128.dmi'
		icon_state = "20"
		density = 0
		layer = MOB_LAYER - 1
	c7
		icon = '128.dmi'
		icon_state = "21"
		density = 0
		layer = MOB_LAYER - 1
	d1
		icon = '128.dmi'
		icon_state = "22"
		density = 0
		layer = MOB_LAYER - 1
	d2
		icon = '128.dmi'
		icon_state = "23"
		density = 0
		layer = MOB_LAYER - 1
	d3
		icon = '128.dmi'
		icon_state = "24"
		density = 0
		layer = MOB_LAYER - 1
	d4
		icon = '128.dmi'
		icon_state = "25"
		density = 0
		layer = MOB_LAYER - 1
	d5
		icon = '128.dmi'
		icon_state = "26"
		density = 0
		layer = MOB_LAYER - 1
	d6
		icon = '128.dmi'
		icon_state = "27"
		density = 0
		layer = MOB_LAYER - 1
	d7
		icon = '128.dmi'
		icon_state = "28"
		density = 0
		layer = MOB_LAYER - 1
	e1
		icon = '128.dmi'
		icon_state = "29"
		density = 0
		layer = MOB_LAYER - 1
	e2
		icon = '128.dmi'
		icon_state = "30"
		density = 0
		layer = MOB_LAYER - 1
	e3
		icon = '128.dmi'
		icon_state = "31"
		density = 0
		layer = MOB_LAYER - 1
	e4
		icon = '128.dmi'
		icon_state = "32"
		density = 0
		layer = MOB_LAYER - 1
	e5
		icon = '128.dmi'
		icon_state = "33"
		density = 0
		layer = MOB_LAYER - 1
	e6
		icon = '128.dmi'
		icon_state = "34"
		density = 0
		layer = MOB_LAYER - 1
	e7
		icon = '128.dmi'
		icon_state = "35"
		density = 0
		layer = MOB_LAYER - 1
	f1
		icon = '128.dmi'
		icon_state = "36"
		density = 0
		layer = MOB_LAYER - 1
	f2
		icon = '128.dmi'
		icon_state = "37"
		density = 0
		layer = MOB_LAYER - 1
	f3
		icon = '128.dmi'
		icon_state = "38"
		density = 0
		layer = MOB_LAYER - 1
	f4
		icon = '128.dmi'
		icon_state = "39"
		density = 0
		layer = MOB_LAYER - 1
	f5
		icon = '128.dmi'
		icon_state = "40"
		density = 0
		layer = MOB_LAYER - 1
	f6
		icon = '128.dmi'
		icon_state = "41"
		density = 0
		layer = MOB_LAYER - 1
	f7
		icon = '128.dmi'
		icon_state = "42"
		density = 0
		layer = MOB_LAYER - 1
	g1
		icon = '128.dmi'
		icon_state = "43"
		density = 0
		layer = MOB_LAYER - 1
	g2
		icon = '128.dmi'
		icon_state = "44"
		density = 0
		layer = MOB_LAYER - 1
	g3
		icon = '128.dmi'
		icon_state = "45"
		density = 0
		layer = MOB_LAYER - 1
	g4
		icon = '128.dmi'
		icon_state = "46"
		density = 0
		layer = MOB_LAYER - 1
	g5
		icon = '128.dmi'
		icon_state = "47"
		density = 0
		layer = MOB_LAYER - 1
	g6
		icon = '128.dmi'
		icon_state = "48"
		density = 0
		layer = MOB_LAYER - 1
	g7
		icon = '128.dmi'
		icon_state = "49"
		density = 0
		layer = MOB_LAYER - 1
mob/Hyuuga/verb/HakkeHyakunijuuhasshou()
	set category = "Jutsus"
	set name="Hakke Hyakunijuuhasshou"
	if(usr.stamina <= 20)
		usr << "Você está sem energia!"
		return
	if(usr.chakra <= 70)
		usr << "Você está sem chakra!"
		return
	if(usr.ko == 1)
		usr << "Você está agonizado!"
		return
	if(usr.antiflood == 1)
		spawn(20)
			usr.antiflood = 0
		return
	if((VelocidadePontos + ControlePontos + InteligenciaPontos) < 250)
		return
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
	usr.antiflood = 1
	var/list/menu = new()
	var/list/niguem = "Niguem"
	for(var/mob/personagens/T in oview(6))
		menu += T
	for(var/mob/rounnin/T in view(6))
		menu += T
	menu += niguem
	var/A = input("Quem você deseja atacar?", "128 hits") in menu
	var/mob/ataque = A
	if(ataque == niguem)
		usr.antiflood = 0
		return
	else
		view(10) << "[usr.name] falou:<font color=red><b>128 Hits!"
		usr.overlays += 'jyuuken.dmi'
		sleep(10)
		usr.stamina -= 20

		usr.chakra -= 70

	/*var/a1 = new/obj/x128/a1(locate(usr.x-3,usr.y+3,usr.z))
	var/a2 = new/obj/x128/a2(locate(usr.x-2,usr.y+3,usr.z))
	var/a3 = new/obj/x128/a3(locate(usr.x-1,usr.y+3,usr.z))
	var/a4 = new/obj/x128/a4(locate(usr.x,usr.y+3,usr.z))
	var/a5 = new/obj/x128/a5(locate(usr.x+1,usr.y+3,usr.z))
	var/a6 = new/obj/x128/a6(locate(usr.x+2,usr.y+3,usr.z))
	var/a7 = new/obj/x128/a7(locate(usr.x+3,usr.y+3,usr.z))

	var/b1 = new/obj/x128/b1(locate(usr.x-3,usr.y+2,usr.z))
	var/b2 = new/obj/x128/b2(locate(usr.x-2,usr.y+2,usr.z))
	var/b3 = new/obj/x128/b3(locate(usr.x-1,usr.y+2,usr.z))
	var/b4 = new/obj/x128/b4(locate(usr.x,usr.y+2,usr.z))
	var/b5 = new/obj/x128/b5(locate(usr.x+1,usr.y+2,usr.z))
	var/b6 = new/obj/x128/b6(locate(usr.x+2,usr.y+2,usr.z))
	var/b7 = new/obj/x128/b7(locate(usr.x+3,usr.y+2,usr.z))

	var/c1 = new/obj/x128/c1(locate(usr.x-3,usr.y+1,usr.z))
	var/c2 = new/obj/x128/c2(locate(usr.x-2,usr.y+1,usr.z))
	var/c3 = new/obj/x128/c3(locate(usr.x-1,usr.y+1,usr.z))
	var/c4 = new/obj/x128/c4(locate(usr.x,usr.y+1,usr.z))
	var/c5 = new/obj/x128/c5(locate(usr.x+1,usr.y+1,usr.z))
	var/c6 = new/obj/x128/c6(locate(usr.x+2,usr.y+1,usr.z))
	var/c7 = new/obj/x128/c7(locate(usr.x+3,usr.y+1,usr.z))

	var/d1 = new/obj/x128/d1(locate(usr.x-3,usr.y,usr.z))
	var/d2 = new/obj/x128/d2(locate(usr.x-2,usr.y,usr.z))
	var/d3 = new/obj/x128/d3(locate(usr.x-1,usr.y,usr.z))
	var/d4 = new/obj/x128/d4(locate(usr.x,usr.y,usr.z))
	var/d5 = new/obj/x128/d5(locate(usr.x+1,usr.y,usr.z))
	var/d6 = new/obj/x128/d6(locate(usr.x+2,usr.y,usr.z))
	var/d7 = new/obj/x128/d7(locate(usr.x+3,usr.y,usr.z))

	var/e1 = new/obj/x128/e1(locate(usr.x-3,usr.y-1,usr.z))
	var/e2 = new/obj/x128/e2(locate(usr.x-2,usr.y-1,usr.z))
	var/e3 = new/obj/x128/e3(locate(usr.x-1,usr.y-1,usr.z))
	var/e4 = new/obj/x128/e4(locate(usr.x,usr.y-1,usr.z))
	var/e5 = new/obj/x128/e5(locate(usr.x+1,usr.y-1,usr.z))
	var/e6 = new/obj/x128/e6(locate(usr.x+2,usr.y-1,usr.z))
	var/e7 = new/obj/x128/e7(locate(usr.x+3,usr.y-1,usr.z))

	var/f1 = new/obj/x128/f1(locate(usr.x-3,usr.y-2,usr.z))
	var/f2 = new/obj/x128/f2(locate(usr.x-2,usr.y-2,usr.z))
	var/f3 = new/obj/x128/f3(locate(usr.x-1,usr.y-2,usr.z))
	var/f4 = new/obj/x128/f4(locate(usr.x,usr.y-2,usr.z))
	var/f5 = new/obj/x128/f5(locate(usr.x+1,usr.y-2,usr.z))
	var/f6 = new/obj/x128/f6(locate(usr.x+2,usr.y-2,usr.z))
	var/f7 = new/obj/x128/f7(locate(usr.x+3,usr.y-2,usr.z))

	var/g1 = new/obj/x128/g1(locate(usr.x-3,usr.y-3,usr.z))
	var/g2 = new/obj/x128/g2(locate(usr.x-2,usr.y-3,usr.z))
	var/g3 = new/obj/x128/g3(locate(usr.x-1,usr.y-3,usr.z))
	var/g4 = new/obj/x128/g4(locate(usr.x,usr.y-3,usr.z))
	var/g5 = new/obj/x128/g5(locate(usr.x+1,usr.y-3,usr.z))
	var/g6 = new/obj/x128/g6(locate(usr.x+2,usr.y-3,usr.z))
	var/g7 = new/obj/x128/g7(locate(usr.x+3,usr.y-3,usr.z))*/

		var/a1 = new/obj/x64/a1(locate(usr.x-2,usr.y+2,usr.z))
		var/a2 = new/obj/x64/a2(locate(usr.x-1,usr.y+2,usr.z))
		var/a3 = new/obj/x64/a3(locate(usr.x,usr.y+2,usr.z))
		var/a4 = new/obj/x64/a4(locate(usr.x+1,usr.y+2,usr.z))
		var/a5 = new/obj/x64/a5(locate(usr.x+2,usr.y+2,usr.z))
		var/b1 = new/obj/x64/b1(locate(usr.x-2,usr.y+1,usr.z))
		var/b2 = new/obj/x64/b2(locate(usr.x-1,usr.y+1,usr.z))
		var/b3 = new/obj/x64/b3(locate(usr.x,usr.y+1,usr.z))
		var/b4 = new/obj/x64/b4(locate(usr.x+1,usr.y+1,usr.z))
		var/b5 = new/obj/x64/b5(locate(usr.x+2,usr.y+1,usr.z))
		var/c1 = new/obj/x64/c1(locate(usr.x-2,usr.y,usr.z))
		var/c2 = new/obj/x64/c2(locate(usr.x-1,usr.y,usr.z))
		var/c3 = new/obj/x64/c3(locate(usr.x,usr.y,usr.z))
		var/c4 = new/obj/x64/c4(locate(usr.x+1,usr.y,usr.z))
		var/c5 = new/obj/x64/c5(locate(usr.x+2,usr.y,usr.z))
		var/d1 = new/obj/x64/d1(locate(usr.x-2,usr.y-1,usr.z))
		var/d2 = new/obj/x64/d2(locate(usr.x-1,usr.y-1,usr.z))
		var/d3 = new/obj/x64/d3(locate(usr.x,usr.y-1,usr.z))
		var/d4 = new/obj/x64/d4(locate(usr.x+1,usr.y-1,usr.z))
		var/d5 = new/obj/x64/d5(locate(usr.x+2,usr.y-1,usr.z))
		var/e1 = new/obj/x64/e1(locate(usr.x-2,usr.y-2,usr.z))
		var/e2 = new/obj/x64/e2(locate(usr.x-1,usr.y-2,usr.z))
		var/e3 = new/obj/x64/e3(locate(usr.x,usr.y-2,usr.z))
		var/e4 = new/obj/x64/e4(locate(usr.x+1,usr.y-2,usr.z))
		var/e5 = new/obj/x64/e5(locate(usr.x+2,usr.y-2,usr.z))
		var/taijutsu = (usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)
		usr.Jyuuken = 1
		usr.icon_state = "zan"
		sleep(10)
		usr.Move(locate(ataque.x-1,ataque.y,ataque.z))
		sleep(3)
		usr.icon_state = "sparfury"
		var/danot = round(taijutsu / rand(1,5))
		ataque.hp -= danot

		s_damage(ataque,danot,"black")

		sleep(5)
		view(2) << "<b>2 HITS!!! HAA!!!!"
		ataque.chakra -= 2


		sleep(5)
		view(2) << "<b>4 HITS!!! HAA!!!!"
		ataque.chakra -= 4


		sleep(5)
		view(2) << "<b>8 HITS!!! HAA!!!!"
		ataque.chakra -= 8


		sleep(5)
		view(2) << "<b>16 HITS!!! HAA!!!!"
		ataque.chakra -= 16


		sleep(5)
		view(2) << "<b>32 HITS!!! HAA!!!!"
		ataque.chakra -= 32


		sleep(5)
		view(2) << "<b>64 HITS!!! HAA!!!!"
		ataque.chakra -= 64


		sleep(5)
		view(2) << "<b>128 HITS!!! HAA!!!!"
		ataque.chakra -= 128

		sleep(3)
		usr.icon_state = ""
		usr.antiflood = 0
		ataque.KO()

		for(var/mob/personagens/M in oview(3))
			if((M.VelocidadePontos + M.ForcaPontos + M.InteligenciaPontos) < taijutsu)
				M.move = 0
				spawn(150)
					M.move = 1
					usr.Jyuuken = 0
					usr.overlays -= 'jyuuken.dmi'
		spawn(50)
			del(a1)
			del(a2)
			del(a3)
			del(a4)
			del(a5)
			del(b1)
			del(b2)
			del(b3)
			del(b4)
			del(b5)
			del(c1)
			del(c2)
			del(c3)
			del(c4)
			del(c5)
			del(d1)
			del(d2)
			del(d3)
			del(d4)
			del(d5)
			del(e1)
			del(e2)
			del(e3)
			del(e4)
			del(e5)
	/*sleep(400)
	del(a1)
	del(a2)
	del(a3)
	del(a4)
	del(a5)
	del(a6)
	del(a7)
	del(b1)
	del(b2)
	del(b3)
	del(b4)
	del(b5)
	del(b6)
	del(b7)
	del(c1)
	del(c2)
	del(c3)
	del(c4)
	del(c5)
	del(c6)
	del(c7)
	del(d1)
	del(d2)
	del(d3)
	del(d4)
	del(d5)
	del(d6)
	del(d7)
	del(e1)
	del(e2)
	del(e3)
	del(e4)
	del(e5)
	del(e6)
	del(e7)
	del(f1)
	del(f2)
	del(f3)
	del(f4)
	del(f5)
	del(f6)
	del(f7)
	del(g1)
	del(g2)
	del(g3)
	del(g4)
	del(g5)
	del(g6)
	del(g7)*/

mob/Hyuuga/verb/HakkeKuushou()
	set category = "Jutsus"
	set name="Hakke Kuushou"
	if(usr.stamina <= 80)
		usr << "Você está sem energia!"
		return
	if(usr.chakra <= 120)
		usr << "Você está sem chakra!"
		return
	if(usr.ko == 1)
		usr << "Você está agonizado!"
		return
	if(usr.antiflood == 1)
		spawn(20)
			usr.antiflood = 0
		return
	if((VelocidadePontos + ControlePontos + InteligenciaPontos) < 400)
		return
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
	usr.antiflood = 1
	var/list/menux = new()
	for(var/mob/personagens/T in view(10))
		menux += T
	menux -= usr
	menux += "Nada"
	var/mob/M = input("Quem Deseja Atacar?", "Hakke Kuushou") in menux
	if(M == "Nada")
		usr.antiflood = 0
		return
	else
		usr.stamina -= rand(5)

		usr.chakra -= rand(15)

		view(10) << "[usr.name] falou:<font color=blue><b>Hakke Kuushou!"
		var/a1 = new/obj/x64/a1(locate(usr.x-2,usr.y+2,usr.z))
		var/a2 = new/obj/x64/a2(locate(usr.x-1,usr.y+2,usr.z))
		var/a3 = new/obj/x64/a3(locate(usr.x,usr.y+2,usr.z))
		var/a4 = new/obj/x64/a4(locate(usr.x+1,usr.y+2,usr.z))
		var/a5 = new/obj/x64/a5(locate(usr.x+2,usr.y+2,usr.z))
		var/b1 = new/obj/x64/b1(locate(usr.x-2,usr.y+1,usr.z))
		var/b2 = new/obj/x64/b2(locate(usr.x-1,usr.y+1,usr.z))
		var/b3 = new/obj/x64/b3(locate(usr.x,usr.y+1,usr.z))
		var/b4 = new/obj/x64/b4(locate(usr.x+1,usr.y+1,usr.z))
		var/b5 = new/obj/x64/b5(locate(usr.x+2,usr.y+1,usr.z))
		var/c1 = new/obj/x64/c1(locate(usr.x-2,usr.y,usr.z))
		var/c2 = new/obj/x64/c2(locate(usr.x-1,usr.y,usr.z))
		var/c3 = new/obj/x64/c3(locate(usr.x,usr.y,usr.z))
		var/c4 = new/obj/x64/c4(locate(usr.x+1,usr.y,usr.z))
		var/c5 = new/obj/x64/c5(locate(usr.x+2,usr.y,usr.z))
		var/d1 = new/obj/x64/d1(locate(usr.x-2,usr.y-1,usr.z))
		var/d2 = new/obj/x64/d2(locate(usr.x-1,usr.y-1,usr.z))
		var/d3 = new/obj/x64/d3(locate(usr.x,usr.y-1,usr.z))
		var/d4 = new/obj/x64/d4(locate(usr.x+1,usr.y-1,usr.z))
		var/d5 = new/obj/x64/d5(locate(usr.x+2,usr.y-1,usr.z))
		var/e1 = new/obj/x64/e1(locate(usr.x-2,usr.y-2,usr.z))
		var/e2 = new/obj/x64/e2(locate(usr.x-1,usr.y-2,usr.z))
		var/e3 = new/obj/x64/e3(locate(usr.x,usr.y-2,usr.z))
		var/e4 = new/obj/x64/e4(locate(usr.x+1,usr.y-2,usr.z))
		var/e5 = new/obj/x64/e5(locate(usr.x+2,usr.y-2,usr.z))
		var/teste = rand(1,1)
		if(teste == 1)
			usr.move = 0
			M.move = 0
			usr.icon_state = "zan"
			sleep(1)
			usr.x = M:x-1
			usr.y = M:y
			usr.z = M:z
			sleep(3)
			usr.icon_state = "sparpunch"
			usr.overlays += /mob/foda2/Kuushou
			sleep(20)
			usr.overlays -= /mob/foda2/Kuushou
			M.Move(locate(M.x+5,M.y,M.z))
			usr.icon_state = ""
			usr.move = 1
			M.move = 1
			usr.antiflood = 0
		if(ismob(M))
			var/dano1 = ((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos))
			var/danoso = round((dano1 - (M.VelocidadePontos + M.ForcaPontos)/5.0))
			M.hp -= danoso

			s_damage(M,danoso,"black")
			M.KO()
		spawn(50)
			del(a1)
			del(a2)
			del(a3)
			del(a4)
			del(a5)
			del(b1)
			del(b2)
			del(b3)
			del(b4)
			del(b5)
			del(c1)
			del(c2)
			del(c3)
			del(c4)
			del(c5)
			del(d1)
			del(d2)
			del(d3)
			del(d4)
			del(d5)
			del(e1)
			del(e2)
			del(e3)
			del(e4)
			del(e5)
mob/foda2
	Kuushou
		icon = 'kuushou.dmi'
		icon_state = "sparpunch"


mob/Hyuuga/verb/HakkeSanbyakurokujyuuisshisa()
	set category = "Jutsus"
	set name="Hakke Sanbyakurokujyuuisshisa"
	if(usr.stamina <= 35)
		usr << "Você está sem energia!"
		return
	if(usr.chakra <= 90)
		usr << "Você está sem chakra!"
		return
	if(usr.ko == 1)
		usr << "Você está agonizado!"
		return
	if(usr.antiflood == 1)
		spawn(20)
			usr.antiflood = 0
		return
	if((VelocidadePontos + ControlePontos + InteligenciaPontos) < 350)
		return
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
	var/list/menu = new()
	var/list/niguem = "Niguem"
	for(var/mob/personagens/T in oview(6))
		menu += T
	for(var/mob/rounnin/T in view(6))
		menu += T
	menu += niguem
	var/A = input("Quem você deseja atacar?", "361 hits") in menu
	var/mob/ataque = A
	if(ataque == niguem)
		usr.antiflood = 0
		return
	else
		view(10) << "[usr.name] falou:<font color=blue><b>361 Hits!"
		usr.overlays += 'jyuuken.dmi'
		sleep(10)
		usr.stamina -= 35

		usr.chakra -= 90

		usr.antiflood = 1
		var/a1 = new/obj/x64/a1(locate(usr.x-2,usr.y+2,usr.z))
		var/a2 = new/obj/x64/a2(locate(usr.x-1,usr.y+2,usr.z))
		var/a3 = new/obj/x64/a3(locate(usr.x,usr.y+2,usr.z))
		var/a4 = new/obj/x64/a4(locate(usr.x+1,usr.y+2,usr.z))
		var/a5 = new/obj/x64/a5(locate(usr.x+2,usr.y+2,usr.z))
		var/b1 = new/obj/x64/b1(locate(usr.x-2,usr.y+1,usr.z))
		var/b2 = new/obj/x64/b2(locate(usr.x-1,usr.y+1,usr.z))
		var/b3 = new/obj/x64/b3(locate(usr.x,usr.y+1,usr.z))
		var/b4 = new/obj/x64/b4(locate(usr.x+1,usr.y+1,usr.z))
		var/b5 = new/obj/x64/b5(locate(usr.x+2,usr.y+1,usr.z))
		var/c1 = new/obj/x64/c1(locate(usr.x-2,usr.y,usr.z))
		var/c2 = new/obj/x64/c2(locate(usr.x-1,usr.y,usr.z))
		var/c3 = new/obj/x64/c3(locate(usr.x,usr.y,usr.z))
		var/c4 = new/obj/x64/c4(locate(usr.x+1,usr.y,usr.z))
		var/c5 = new/obj/x64/c5(locate(usr.x+2,usr.y,usr.z))
		var/d1 = new/obj/x64/d1(locate(usr.x-2,usr.y-1,usr.z))
		var/d2 = new/obj/x64/d2(locate(usr.x-1,usr.y-1,usr.z))
		var/d3 = new/obj/x64/d3(locate(usr.x,usr.y-1,usr.z))
		var/d4 = new/obj/x64/d4(locate(usr.x+1,usr.y-1,usr.z))
		var/d5 = new/obj/x64/d5(locate(usr.x+2,usr.y-1,usr.z))
		var/e1 = new/obj/x64/e1(locate(usr.x-2,usr.y-2,usr.z))
		var/e2 = new/obj/x64/e2(locate(usr.x-1,usr.y-2,usr.z))
		var/e3 = new/obj/x64/e3(locate(usr.x,usr.y-2,usr.z))
		var/e4 = new/obj/x64/e4(locate(usr.x+1,usr.y-2,usr.z))
		var/e5 = new/obj/x64/e5(locate(usr.x+2,usr.y-2,usr.z))
		var/taijutsu = (usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)
		usr.Jyuuken = 1
		usr.icon_state = "zan"
		sleep(10)
		usr.Move(locate(ataque.x-1,ataque.y,ataque.z))
		sleep(3)
		usr.icon_state = "sparfury"
		var/danot = round(taijutsu / rand(6,5))
		ataque.hp -= danot

		s_damage(ataque,danot,"black")

		sleep(5)
		view(2) << "<b>2 HITS!!! HAA!!!!"
		ataque.chakra -= 200


		sleep(5)
		view(2) << "<b>4 HITS!!! HAA!!!!"
		ataque.chakra -= 300


		sleep(5)
		view(2) << "<b>8 HITS!!! HAA!!!!"
		ataque.chakra -= 500


		sleep(5)
		view(2) << "<b>16 HITS!!! HAA!!!!"
		ataque.chakra -= 1000


		sleep(5)
		view(2) << "<b>32 HITS!!! HAA!!!!"
		ataque.hp -= 550

		s_damage(ataque,550,"black")

		sleep(5)
		view(2) << "<b>64 HITS!!! HAA!!!!"
		ataque.hp -= 720

		s_damage(ataque,720,"black")

		sleep(5)
		view(2) << "<b>128 HITS!!! HAA!!!!"
		ataque.hp -= 800

		s_damage(ataque,800,"black")

		sleep(5)
		view(2) << "<b>256 HITS!!! HAAA!!!!"
		ataque.hp -= 1200

		s_damage(ataque,1200,"black")

		sleep(8)
		view(2) << "<b>361 HITS!!! HAAAAA!!!!!"
		ataque.hp -= 2200

		s_damage(ataque,2200,"black")
		sleep(3)
		usr.icon_state = ""
		usr.antiflood = 0
		ataque.KO()
		for(var/mob/personagens/M in oview(3))
			if((M.VelocidadePontos + M.ForcaPontos + M.InteligenciaPontos) < taijutsu)
				M.move = 0
				spawn(150)
					M.move = 1
					usr.Jyuuken = 0
					usr.overlays -= 'jyuuken.dmi'
		spawn(50)
			del(a1)
			del(a2)
			del(a3)
			del(a4)
			del(a5)
			del(b1)
			del(b2)
			del(b3)
			del(b4)
			del(b5)
			del(c1)
			del(c2)
			del(c3)
			del(c4)
			del(c5)
			del(d1)
			del(d2)
			del(d3)
			del(d4)
			del(d5)
			del(e1)
			del(e2)
			del(e3)
			del(e4)
			del(e5)