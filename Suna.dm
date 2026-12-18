mob/var
	inareia = 0
turf/suna
	Areiamv1
		icon = 'suna.dmi'
		icon_state = "areiamv"
		density = 0
		layer = MOB_LAYER + 1001
	Areiamv
		icon = 'suna.dmi'
		icon_state = "Areia1"
		density = 0
		Enter()
			return 1
		Entered()
			if(istype(usr,/mob/personagens/humano))
				var/mob/T = new/turf/suna/Areiamv1(locate(60,1,2))
				usr.overlays += T
				spawn(1)
					usr.inareia = 1
				spawn(2)
					usr.inareia = 2
				spawn(3)
					usr.inareia = 3
				spawn(4)
					usr.inareia = 4
				spawn(5)
					usr.inareia = 5
				spawn(6)
					usr.inareia = 6
				sleep(65)
				usr.overlays -= T
				del(T)
				usr.hp = 0

				usr.chakra = 0

				if(usr.inareia != 8)
					usr.overlays -= usr.overlays
					for(var/obj/itens/I in usr.contents)
						if(I.vestida == 1)
							usr.overlays += I.icon
					usr.overlays -= T
					usr.KO()
					usr.inareia = 0
				else
					return
		Exit()
			if(istype(usr,/mob/personagens/humano))
				if(usr.inareia == 0)
					return 1
				if(usr.inareia == 1)
					var/rand1 = rand(1,10)
					if(rand1 == 1)
						return 1
					else
						return
				if(usr.inareia == 2)
					var/rand1 = rand(1,20)
					if(rand1 == 1)
						return 1
					else
						return
				if(usr.inareia == 3)
					var/rand1 = rand(1,30)
					if(rand1 == 1)
						return 1
					else
						return
				if(usr.inareia == 4)
					var/rand1 = rand(1,40)
					if(rand1 == 1)
						return 1
					else
						return
				if(usr.inareia == 5)
					var/rand1 = rand(1,50)
					if(rand1 == 1)
						return 1
					else
						return
				if(usr.inareia == 6)
					var/rand1 = rand(1,60)
					if(rand1 == 1)
						return 1
					else
						return
		Exited()
			usr.overlays -= usr.overlays
			for(var/obj/itens/T in usr.contents)
				if(T.vestida == 1)
					usr.overlays += T.icon
			usr.inareia = 8
	Areia1
		icon = 'suna.dmi'
		icon_state = "Areia1"
		density = 0
	Areia2
		icon = 'suna.dmi'
		icon_state = "Areia2"
		density = 1
	Areia3
		icon = 'suna.dmi'
		icon_state = "Areia3"
		density = 0
	Areia4
		icon = 'suna.dmi'
		icon_state = "Areia4"
		density = 0
	Areia5
		icon = 'suna.dmi'
		icon_state = "Areia5"
		density = 0
	Areia6
		icon = 'suna.dmi'
		icon_state = "Areia6"
		density = 0
	Areia7
		icon = 'suna.dmi'
		icon_state = "Areia7"
		density = 0
	Areia8
		icon = 'suna.dmi'
		icon_state = "Areia8"
		density = 0
	Areia9
		icon = 'suna.dmi'
		icon_state = "Areia9"
		density = 0
	Areia10
		icon = 'suna.dmi'
		icon_state = "Areia10"
		density = 0
	Areia11
		icon = 'suna.dmi'
		icon_state = "Areia11"
		density = 1
	Areia12
		icon = 'suna.dmi'
		icon_state = "Areia12"
		density = 0
	Areia13
		icon = 'suna.dmi'
		icon_state = "Areia13"
		density = 0
	Areia14
		icon = 'suna.dmi'
		icon_state = "Areia14"
		density = 0
	Areia15
		icon = 'suna.dmi'
		icon_state = "Areia15"
		density = 0
	Areia16
		icon = 'suna.dmi'
		icon_state = "Areia16"
		density = 1
	Areia17
		icon = 'suna.dmi'
		icon_state = "Areia17"
		density = 1
	Areia18
		icon = 'suna.dmi'
		icon_state = "Areia18"
		density = 1
	Areia19
		icon = 'suna.dmi'
		icon_state = "Areia19"
		density = 1
	Areia20
		icon = 'suna.dmi'
		icon_state = "Areia20"
		density = 1
	Areia21
		icon = 'suna.dmi'
		icon_state = "Areia21"
		density = 0
	Areia22
		icon = 'suna.dmi'
		icon_state = "Areia22"
		density = 1
	Arvore1
		icon = 'Suna.dmi'
		icon_state = "Arvore1"
		density = 1
	Arvore2
		icon = 'Suna.dmi'
		icon_state = "Arvore2"
		density = 1
	Arvore3
		icon = 'Suna.dmi'
		icon_state = "Arvore3"
		density = 0
		layer = MOB_LAYER + 1000
	Arvore4
		icon = 'Suna.dmi'
		icon_state = "Arvore4"
		density = 0
		layer = MOB_LAYER + 1000
	Arvore5
		icon = 'Suna.dmi'
		icon_state = "Arvore5"
		density = 0
		layer = MOB_LAYER + 1000
	Arvore6
		icon = 'Suna.dmi'
		icon_state = "Arvore6"
		density = 0
		layer = MOB_LAYER + 1000
	Arvore7
		icon = 'Suna.dmi'
		icon_state = "Arvore7"
		density = 0
		layer = MOB_LAYER + 1000
	Arvore8
		icon = 'Suna.dmi'
		icon_state = "Arvore8"
		density = 0
		layer = MOB_LAYER + 1000
	Arvore9
		icon = 'Suna.dmi'
		icon_state = "Arvore9"
		density = 0
		layer = MOB_LAYER + 1000
	Arvore10
		icon = 'Suna.dmi'
		icon_state = "Arvore10"
		density = 0
		layer = MOB_LAYER + 1000
	Arvore11
		icon = 'Suna.dmi'
		icon_state = "Arvore11"
		density = 0
		layer = MOB_LAYER + 1000
	Arvore12
		icon = 'Suna.dmi'
		icon_state = "Arvore12"
		density = 0
		layer = MOB_LAYER + 1000
	Arvore13
		icon = 'Suna.dmi'
		icon_state = "Arvore13"
		density = 0
		layer = MOB_LAYER + 1000
	Arvore14
		icon = 'Suna.dmi'
		icon_state = "Arvore14"
		density = 0
		layer = MOB_LAYER + 1000
	Arvore15
		icon = 'Suna.dmi'
		icon_state = "Arvore15"
		density = 0
		layer = MOB_LAYER + 1000
	Arvore16
		icon = 'Suna.dmi'
		icon_state = "Arvore16"
		density = 0
		layer = MOB_LAYER + 1000
	Poco1
		icon = 'Suna.dmi'
		icon_state = "Poco1"
		density = 1
	Poco2
		icon = 'Suna.dmi'
		icon_state = "Poco2"
		density = 1
	Poco3
		icon = 'Suna.dmi'
		icon_state = "Poco3"
		density = 1
	Poco4
		icon = 'Suna.dmi'
		icon_state = "Poco4"
		density = 1
	Cerca1
		icon = 'Suna.dmi'
		icon_state = "Cerca1"
		density = 1
	Cerca2
		icon = 'Suna.dmi'
		icon_state = "Cerca2"
		density = 1
	Cerca3
		icon = 'Suna.dmi'
		icon_state = "Cerca3"
		density = 1
	Cerca4
		icon = 'Suna.dmi'
		icon_state = "Cerca4"
		density = 1
	Cerca5
		icon = 'Suna.dmi'
		icon_state = "Cerca5"
		density = 1
	Cerca6
		icon = 'Suna.dmi'
		icon_state = "Cerca6"
		density = 1
	Cerca7
		icon = 'Suna.dmi'
		icon_state = "Cerca7"
		density = 1
	Cerca8
		icon = 'Suna.dmi'
		icon_state = "Cerca8"
		density = 1
	Cerca9
		icon = 'Suna.dmi'
		icon_state = "Cerca9"
		density = 1
	Cerca10
		icon = 'Suna.dmi'
		icon_state = "Cerca10"
		density = 1
	Cerca11
		icon = 'Suna.dmi'
		icon_state = "Cerca11"
		density = 1
	Cerca12
		icon = 'Suna.dmi'
		icon_state = "Cerca12"
		density = 1
	Cerca13
		icon = 'Suna.dmi'
		icon_state = "Cerca13"
		density = 1
	Cerca14
		icon = 'Suna.dmi'
		icon_state = "Cerca14"
		density = 0
	Cerca15
		icon = 'Suna.dmi'
		icon_state = "Cerca15"
		density = 1
	Cerca16
		icon = 'Suna.dmi'
		icon_state = "Cerca16"
		density = 1
	Cerca17
		icon = 'Suna.dmi'
		icon_state = "Cerca17"
		density = 1
	Cerca18
		icon = 'Suna.dmi'
		icon_state = "Cerca18"
		density = 1
	Cerca19
		icon = 'Suna.dmi'
		icon_state = "Cerca19"
		density = 1
	Cerca20
		icon = 'Suna.dmi'
		icon_state = "Cerca20"
		density = 1
	Cerca21
		icon = 'Suna.dmi'
		icon_state = "Cerca21"
		density = 1
	Cerca22
		icon = 'Suna.dmi'
		icon_state = "Cerca22"
		density = 1


