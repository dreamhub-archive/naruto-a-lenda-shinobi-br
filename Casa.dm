area
	house
		Entered(var/mob/casa/telhadox/M in oview(110))
			M.see_invisible = 0
			M.invisibility = 0
		Exited(var/mob/casa/telhadox/M in oview(110))
			M.see_invisible = 1
			M.invisibility = 0
turf/casa/telhado
	telhado1
		icon = 'telhado.dmi'
		icon_state = "telhado1"
		density = 1
		//invisibility = 1
		layer = MOB_LAYER + 1000
	telhado2
		icon = 'telhado.dmi'
		icon_state = "telhado2"
		density = 0
		//invisibility = 1
		layer = MOB_LAYER + 1000
	telhado3
		icon = 'telhado.dmi'
		icon_state = "telhado3"
		density = 1
		//invisibility = 1
		layer = MOB_LAYER + 1000
	telhado4
		icon = 'telhado.dmi'
		icon_state = "telhado4"
		density = 1
		//invisibility = 1
		layer = MOB_LAYER + 1000
	telhado5
		icon = 'telhado.dmi'
		icon_state = "telhado5"
		density = 1
		//invisibility = 1
		layer = MOB_LAYER + 1000
	telhado6
		icon = 'telhado.dmi'
		icon_state = "telhado6"
		density = 1
		//invisibility = 1
		layer = MOB_LAYER + 1000
	telhado7
		icon = 'telhado.dmi'
		icon_state = "telhado7"
		density = 1
		//invisibility = 1
		layer = MOB_LAYER + 1000
	telhado8
		icon = 'telhado.dmi'
		icon_state = "telhado8"
		density = 1
		//invisibility = 1
		layer = MOB_LAYER + 1000
	telhado10
		icon = 'telhado.dmi'
		icon_state = "telhado10"
		density = 0
		//invisibility = 1
		layer = MOB_LAYER + 1000
	telhado11
		icon = 'telhado.dmi'
		icon_state = "telhado11"
		density = 0
		//invisibility = 1
		layer = MOB_LAYER + 1000
mob/casa/telhadox
	telhado9
		icon = 'telhado.dmi'
		icon_state = "telhado9"
		density = 0
		invisibility = 1
		layer = MOB_LAYER + 10000
turf/portas/HO
	PortaCima
		icon = 'casa.dmi'
		icon_state = "Aberta2"
		density = 0
	PortaCima2
		icon = 'casa.dmi'
		icon_state = "AbertaCima2"
		density = 0
	xao
		icon = 'academia_interna.dmi'
		icon_state = "casas"
		density = 0
	porta
		density = 1
		Enter()
			if(usr.dir == 2)
				usr.Move(locate(usr.x,usr.y-1,usr.z))
				return
			var/senha = input(usr, "Qual a senha?", "Casa De Naruto-KuN", "") as text
			if(senha == "affao")
				if(usr.dir == 1)
					usr.Move(locate(usr.x,usr.y-1,usr.z))
			else
				usr << "Erro Sua Casa A Senha Ta Errada!"
				usr.Move(locate(usr.x,usr.y-1,usr.z))
turf/portas/G_M
	PortaCima
		icon = 'casa.dmi'
		icon_state = "Aberta2"
		density = 0
	PortaCima2
		icon = 'casa.dmi'
		icon_state = "AbertaCima2"
		density = 0
	xao
		icon = 'academia_interna.dmi'
		icon_state = "casas"
		density = 0
	porta
		density = 1
		Enter()
			if(usr.dir == 2)
				usr.loc = locate(268,347,usr.z)
				return
			var/senha = input(usr, "Qual a senha?", "Going Merry", "") as text
			if(senha == "GOMU GOMU")
				if(usr.dir == 1)
					usr.loc = locate(268,347,usr.z)
			else
				usr << "Safadinho... Senha errada!"
				usr.Move(locate(usr.x,usr.y,usr.z))
turf/portas/Ibiki
	PortaCima
		icon = 'casa.dmi'
		icon_state = "Aberta2"
		density = 0
	PortaCima2
		icon = 'casa.dmi'
		icon_state = "AbertaCima2"
		density = 0
	xao
		icon = 'academia_interna.dmi'
		icon_state = "casas"
		density = 0
	porta
		density = 1
		Enter()
			if(density == 0)
				return
			var/senha = input(usr, "Qual a senha?", "CASA JOUNNIN Huina", "") as text
			if(senha == "eu amo o huina")
				if(density == 0)
					density = 1
					return
				density = 0
			else
				usr << "Safadinho... Senha errada!"
				usr.Move(locate(usr.x,usr.y-1,usr.z))
	portagoku
		density = 1
		Enter()
			if(density == 0)
				return
			var/senha = input(usr, "Qual a senha?", "CASA JOUNNIN Goku", "") as text
			if(senha == "abcdefghijklmnopqrstuvxz")
				if(density == 0)
					density = 1
					return
				density = 0
			else
				usr << "Safadinho... Senha errada!"
				usr.Move(locate(usr.x,usr.y-1,usr.z))
	portawarning
		density = 1
		Enter()
			if(density == 0)
				return
			var/senha = input(usr, "Qual a senha?", "CASA JOUNNIN Warning", "") as text
			if(senha == "wng")
				if(density == 0)
					density = 1
					return
				density = 0
			else
				usr << "Safadinho... Senha errada!"
				usr.Move(locate(usr.x,usr.y-1,usr.z))
	portaedd
		density = 1
		Enter()
			if(density == 0)
				return
			var/senha = input(usr, "Qual a senha?", "CASA JOUNNIN Eddyto", "") as text
			if(senha == "kingmanowar")
				if(density == 0)
					density = 1
					return
				density = 0
			else
				usr << "Safadinho... Senha errada!"
				usr.Move(locate(usr.x,usr.y-1,usr.z))
	portasca
		density = 1
		Enter()
			if(density == 0)
				return
			var/senha = input(usr, "Qual a senha?", "CASA JOUNNIN Scaminosflau", "") as text
			if(senha == "danizinha")
				if(density == 0)
					density = 1
					return
				density = 0
			else
				usr << "Safadinho... Senha errada!"
				usr.Move(locate(usr.x,usr.y-1,usr.z))
turf/casa
	CasaP1
		icon = 'Casa.dmi'
		icon_state = "CasaP1"
		density = 1
		layer = MOB_LAYER + 1000
	CasaP2
		icon = 'Casa.dmi'
		icon_state = "CasaP2"
		density = 1
		layer = MOB_LAYER + 1000
	CasaP3
		icon = 'Casa.dmi'
		icon_state = "CasaP3"
		density = 1
		layer = MOB_LAYER + 1000
	CasaP4
		icon = 'Casa.dmi'
		icon_state = "CasaP4"
		density = 1
		layer = MOB_LAYER + 1000
	CasaA1
		icon = 'Casa.dmi'
		icon_state = "CasaA1"
		density = 1
		layer = MOB_LAYER + 1000
	CasaA2
		icon = 'Casa.dmi'
		icon_state = "CasaA2"
		density = 1
		layer = MOB_LAYER + 1000
	LojaArma1
		icon = 'Casa.dmi'
		icon_state = "LojaArma1"
		density = 1
		layer = MOB_LAYER + 1000
	LojaArma2
		icon = 'Casa.dmi'
		icon_state = "LojaArma2"
		density = 1
		layer = MOB_LAYER + 1000
	LojaArma3
		icon = 'Casa.dmi'
		icon_state = "LojaArma3"
		density = 1
		layer = MOB_LAYER + 1000
	LojaArma4
		icon = 'Casa.dmi'
		icon_state = "LojaArma4"
		density = 1
		layer = MOB_LAYER + 1000
	LojaArma5
		icon = 'Casa.dmi'
		icon_state = "LojaArma5"
		density = 1
		layer = MOB_LAYER + 1000
	LojaRoupas1
		icon = 'Casa.dmi'
		icon_state = "LojaRoupas1"
		density = 1
		layer = MOB_LAYER + 1000
	LojaRoupas2
		icon = 'Casa.dmi'
		icon_state = "LojaRoupas2"
		density = 1
		layer = MOB_LAYER + 1000
	LojaRoupas3
		icon = 'Casa.dmi'
		icon_state = "LojaRoupas3"
		density = 1
		layer = MOB_LAYER + 1000
	LojaRoupas4
		icon = 'Casa.dmi'
		icon_state = "LojaRoupas4"
		density = 1
		layer = MOB_LAYER + 1000
	LojaRoupas5
		icon = 'Casa.dmi'
		icon_state = "LojaRoupas5"
		density = 1
		layer = MOB_LAYER + 1000
	LojaRoupas6
		icon = 'Casa.dmi'
		icon_state = "LojaRoupas6"
		density = 1
		layer = MOB_LAYER + 1000
	LojaRoupas7
		icon = 'Casa.dmi'
		icon_state = "LojaRoupas7"
		density = 1
		layer = MOB_LAYER + 1000
	LojaRoupas8
		icon = 'Casa.dmi'
		icon_state = "LojaRoupas8"
		density = 1
		layer = MOB_LAYER + 1000
	LojaRoupas9
		icon = 'Casa.dmi'
		icon_state = "LojaRoupas9"
		density = 1
		layer = MOB_LAYER + 1000
	LojaRoupas10
		icon = 'Casa.dmi'
		icon_state = "LojaRoupas10"
		density = 1
		layer = MOB_LAYER + 1000
	Hokage1
		icon = 'Casa.dmi'
		icon_state = "Hokage1"
		density = 1
		layer = MOB_LAYER + 1000
	Hokage2
		icon = 'Casa.dmi'
		icon_state = "Hokage2"
		density = 1
		layer = MOB_LAYER + 1000
	Hokage3
		icon = 'Casa.dmi'
		icon_state = "Hokage3"
		density = 1
		layer = MOB_LAYER + 1000
	Hokage4
		icon = 'Casa.dmi'
		icon_state = "Hokage4"
		density = 1
		layer = MOB_LAYER + 1000
	Hokage5
		icon = 'Casa.dmi'
		icon_state = "Hokage5"
		density = 1
		layer = MOB_LAYER + 1000
	Hokage6
		icon = 'Casa.dmi'
		icon_state = "Hokage6"
		density = 1
		layer = MOB_LAYER + 1000
	Hokage7
		icon = 'Casa.dmi'
		icon_state = "Hokage7"
		density = 1
		layer = MOB_LAYER + 1000
	Hokage8
		icon = 'Casa.dmi'
		icon_state = "Hokage8"
		density = 1
		layer = MOB_LAYER + 1000
	Hokage9
		icon = 'Casa.dmi'
		icon_state = "Hokage9"
		density = 1
		layer = MOB_LAYER + 1000
	Hokage10
		icon = 'Casa.dmi'
		icon_state = "Hokage10"
		density = 1
		layer = MOB_LAYER + 1000
	Hokage11
		icon = 'Casa.dmi'
		icon_state = "Hokage11"
		density = 1
		layer = MOB_LAYER + 1000
	Hokage12
		icon = 'Casa.dmi'
		icon_state = "Hokage12"
		density = 1
		layer = MOB_LAYER + 1000
	Hokage13
		icon = 'Casa.dmi'
		icon_state = "Hokage13"
		density = 1
		layer = MOB_LAYER + 1000
	Hokage14
		icon = 'Casa.dmi'
		icon_state = "Hokage14"
		density = 1
		layer = MOB_LAYER + 1000
	Hokage15
		icon = 'Casa.dmi'
		icon_state = "Hokage15"
		density = 1
		layer = MOB_LAYER + 1000
	Hokage16
		icon = 'Casa.dmi'
		icon_state = "Hokage16"
		density = 1
		layer = MOB_LAYER + 1000
	Hokage17
		icon = 'Casa.dmi'
		icon_state = "Hokage17"
		density = 1
		layer = MOB_LAYER + 1000
	Hokage18
		icon = 'Casa.dmi'
		icon_state = "Hokage18"
		density = 1
		layer = MOB_LAYER + 1000
	Hokage19
		icon = 'Casa.dmi'
		icon_state = "Hokage19"
		density = 1
		layer = MOB_LAYER + 1000
	Hokage20
		icon = 'Casa.dmi'
		icon_state = "Hokage20"
		density = 1
		layer = MOB_LAYER + 1000
	Hokage21
		icon = 'Casa.dmi'
		icon_state = "Hokage21"
		density = 1
		layer = MOB_LAYER + 1000
	Hokage22
		icon = 'Casa.dmi'
		icon_state = "Hokage22"
		density = 1
		layer = MOB_LAYER + 1000
	Hokage23
		icon = 'Casa.dmi'
		icon_state = "Hokage23"
		density = 1
		layer = MOB_LAYER + 1000
	Hokage24
		icon = 'Casa.dmi'
		icon_state = "Hokage24"
		density = 1
		layer = MOB_LAYER + 1000
	Hokage25
		icon = 'Casa.dmi'
		icon_state = "Hokage25"
		density = 1
		layer = MOB_LAYER + 1000
	Hokage26
		icon = 'Casa.dmi'
		icon_state = "Hokage26"
		density = 1
		layer = MOB_LAYER + 1000
	Hokage27
		icon = 'Casa.dmi'
		icon_state = "Hokage27"
		density = 1
		layer = MOB_LAYER + 1000
	Hokage28
		icon = 'Casa.dmi'
		icon_state = "Hokage28"
		density = 1
		layer = MOB_LAYER + 1000
	Hokage29
		icon = 'Casa.dmi'
		icon_state = "Hokage29"
		density = 1
		layer = MOB_LAYER + 1000
	Hokage30
		icon = 'Casa.dmi'
		icon_state = "Hokage30"
		density = 1
		layer = MOB_LAYER + 1000
	Hokage31
		icon = 'Casa.dmi'
		icon_state = "Hokage31"
		density = 1
		layer = MOB_LAYER + 1000
	Hokage32
		icon = 'Casa.dmi'
		icon_state = "Hokage32"
		density = 1
		layer = MOB_LAYER + 1000
	Hokage33
		icon = 'Casa.dmi'
		icon_state = "Hokage33"
		density = 1
		layer = MOB_LAYER + 1000
	Hokage34
		icon = 'Casa.dmi'
		icon_state = "Hokage34"
		density = 1
		layer = MOB_LAYER + 1000
	Hokage35
		icon = 'Casa.dmi'
		icon_state = "Hokage35"
		density = 1
		layer = MOB_LAYER + 1000
	Hokage36
		icon = 'Casa.dmi'
		icon_state = "Hokage36"
		density = 1
		layer = MOB_LAYER + 1000
	Hokage37
		icon = 'Casa.dmi'
		icon_state = "Hokage37"
		density = 1
		layer = MOB_LAYER + 1000
	Ramen1
		icon = 'Casa.dmi'
		icon_state = "Ramen1"
		density = 0
	Ramen2
		icon = 'Casa.dmi'
		icon_state = "Ramen2"
		density = 0
	Ramen3
		icon = 'Casa.dmi'
		icon_state = "Ramen3"
		density = 1
	Ramen4
		icon = 'Casa.dmi'
		icon_state = "Ramen4"
		density = 1
	Ramen5
		icon = 'Casa.dmi'
		icon_state = "Ramen5"
		density = 0
	Ramen6
		icon = 'Casa.dmi'
		icon_state = "Ramen6"
		density = 0
	Ramen7
		icon = 'Casa.dmi'
		icon_state = "Ramen7"
		density = 0
	Ramen8
		icon = 'Casa.dmi'
		icon_state = "Ramen8"
		density = 0
	Ramen9
		icon = 'Casa.dmi'
		icon_state = "Ramen9"
		density = 0
	Ramen10
		icon = 'Casa.dmi'
		icon_state = "Ramen10"
		density = 1
	Ramen11
		icon = 'Casa.dmi'
		icon_state = "Ramen11"
		density = 1
	Ramen12
		icon = 'Casa.dmi'
		icon_state = "Ramen13"
		density = 1
	Ramen13
		icon = 'Casa.dmi'
		icon_state = "Ramen13"
		density = 1
	Ramen14
		icon = 'Casa.dmi'
		icon_state = "Ramen14"
		density = 1
	Ramen15
		icon = 'Casa.dmi'
		icon_state = "Ramen15"
		density = 1
	Loja1
		icon = 'Casa.dmi'
		icon_state = "Loja1"
		density = 1
		layer = MOB_LAYER + 1000
	Loja2
		icon = 'Casa.dmi'
		icon_state = "Loja2"
		density = 1
		layer = MOB_LAYER + 1000
	Loja3
		icon = 'Casa.dmi'
		icon_state = "Loja3"
		density = 1
		layer = MOB_LAYER + 1000
	Loja4
		icon = 'Casa.dmi'
		icon_state = "Loja4"
		density = 1
		layer = MOB_LAYER + 1000
	Loja5
		icon = 'Casa.dmi'
		icon_state = "Loja5"
		density = 1
		layer = MOB_LAYER + 1000
	Loja6
		icon = 'Casa.dmi'
		icon_state = "Loja6"
		density = 1
		layer = MOB_LAYER + 1000
	Loja7
		icon = 'Casa.dmi'
		icon_state = "Loja7"
		density = 1
		layer = MOB_LAYER + 1000
	Loja8
		icon = 'Casa.dmi'
		icon_state = "Loja8"
		density = 1
		layer = MOB_LAYER + 1000
	Loja9
		icon = 'Casa.dmi'
		icon_state = "Loja9"
		density = 1
		layer = MOB_LAYER + 1000
	Loja10
		icon = 'Casa.dmi'
		icon_state = "Loja10"
		density = 1
		layer = MOB_LAYER + 1000
	Porta1
		icon = 'Casa.dmi'
		icon_state = "Porta1"
		density = 1
		layer = MOB_LAYER + 1000
	Porta2
		icon = 'Casa.dmi'
		icon_state = "Porta2"
		density = 1
		layer = MOB_LAYER + 1000
	Porta3
		icon = 'Casa.dmi'
		icon_state = "Porta3"
		density = 1
		layer = MOB_LAYER + 1000
	Porta4
		icon = 'Casa.dmi'
		icon_state = "Porta4"
		density = 1
		layer = MOB_LAYER + 1000
	Porta5
		icon = 'Casa.dmi'
		icon_state = "Porta5"
		density = 1
		layer = MOB_LAYER + 1000
	PortaCima1
		icon = 'Casa.dmi'
		icon_state = "PortaCima1"
		density = 1
		layer = MOB_LAYER + 1000
	PortaCima2
		icon = 'casa.dmi'
		icon_state = "PortaCima2"
		density = 1
		layer = MOB_LAYER + 1000
	PortaCima3
		icon = 'casa.dmi'
		icon_state = "PortaCima3"
		density = 1
		layer = MOB_LAYER + 1000
		density = 1
	Aberta1
		icon = 'casa.dmi'
		icon_state = "Aberta1"
		density = 0
		layer = MOB_LAYER + 1000
	Aberta2
		icon = 'casa.dmi'
		icon_state = "Aberta2"
		density = 0
	Aberta3
		icon = 'casa.dmi'
		icon_state = "Aberta3"
		density = 0
	Aberta4
		icon = 'casa.dmi'
		icon_state = "Aberta4"
		density = 0
	AbertaCima1
		icon = 'casa.dmi'
		icon_state = "AbertaCima1"
		density = 0
	AbertaCima2
		icon = 'casa.dmi'
		icon_state = "AbertaCima2"
		density = 0
	AbertaCima3
		icon = 'casa.dmi'
		icon_state = "AbertaCima3"
		density = 0
	Parede1
		icon = 'casa.dmi'
		icon_state = "Parede1"
		density = 1
		layer = MOB_LAYER + 1000
	Parede2
		icon = 'casa.dmi'
		icon_state = "Parede2"
		density = 1
		layer = MOB_LAYER + 1000
	Parede3
		icon = 'casa.dmi'
		icon_state = "Parede3"
		density = 1
		layer = MOB_LAYER + 1000
	Parede4
		icon = 'casa.dmi'
		icon_state = "Parede4"
		density = 1
		layer = MOB_LAYER + 1000
	Parede5
		icon = 'casa.dmi'
		icon_state = "Parede5"
		density = 1
		layer = MOB_LAYER + 1000
	Parede6
		icon = 'casa.dmi'
		icon_state = "Parede6"
		density = 1
		layer = MOB_LAYER + 1000
	Parede7
		icon = 'casa.dmi'
		icon_state = "Parede7"
		density = 1
		layer = MOB_LAYER + 1000
	Parede8
		icon = 'casa.dmi'
		icon_state = "Parede8"
		density = 1
		layer = MOB_LAYER + 1000
	Parede9
		icon = 'casa.dmi'
		icon_state = "Parede9"
		density = 1
		layer = MOB_LAYER + 1000
	ParedeCima1
		icon = 'casa.dmi'
		icon_state = "ParedeCima1"
		density = 1
		layer = MOB_LAYER + 1000
	ParedeCima2
		icon = 'casa.dmi'
		icon_state = "ParedeCima2"
		density = 1
		layer = MOB_LAYER + 1000
	ParedeCima3
		icon = 'casa.dmi'
		icon_state = "ParedeCima3"
		density = 1
		layer = MOB_LAYER + 1000
	ParedeCima4
		icon = 'casa.dmi'
		icon_state = "ParedeCima4"
		density = 1
		layer = MOB_LAYER + 1000
	ParedeCima5
		icon = 'casa.dmi'
		icon_state = "ParedeCima5"
		density = 1
		layer = MOB_LAYER + 1000
	ParedeCima6
		icon = 'casa.dmi'
		icon_state = "ParedeCima6"
		density = 1
		layer = MOB_LAYER + 1000
	ParedeCima7
		icon = 'casa.dmi'
		icon_state = "ParedeCima7"
		density = 1
		layer = MOB_LAYER + 1000
	ParedeCima8
		icon = 'casa.dmi'
		icon_state = "ParedeCima8"
		density = 1
		layer = MOB_LAYER + 1000
	ParedeCima9
		icon = 'casa.dmi'
		icon_state = "ParedeCima9"
		density = 1
		layer = MOB_LAYER + 1000
	Cerca1
		icon = 'casa.dmi'
		icon_state = "Cerca1"
		density = 1
		layer = MOB_LAYER + 1000
	Cerca2
		icon = 'casa.dmi'
		icon_state = "Cerca2"
		density = 1
		layer = MOB_LAYER + 1000
	Cerca3
		icon = 'casa.dmi'
		icon_state = "Cerca3"
		density = 1
		layer = MOB_LAYER + 1000
	Cerca4
		icon = 'casa.dmi'
		icon_state = "Cerca4"
		density = 1
		layer = MOB_LAYER + 1000
	Cerca5
		icon = 'casa.dmi'
		icon_state = "Cerca5"
		density = 1
		layer = MOB_LAYER + 1000
	Cerca6
		icon = 'casa.dmi'
		icon_state = "Cerca6"
		density = 1
		layer = MOB_LAYER + 1000
	Cerca7
		icon = 'casa.dmi'
		icon_state = "Cerca7"
		density = 1
		layer = MOB_LAYER + 1000
	Cerca8
		icon = 'casa.dmi'
		icon_state = "Cerca8"
		density = 1
		layer = MOB_LAYER + 1000
	Cerca9
		icon = 'casa.dmi'
		icon_state = "Cerca9"
		density = 1
		layer = MOB_LAYER + 1000
	Cerca10
		icon = 'casa.dmi'
		icon_state = "Cerca10"
		density = 1
		layer = MOB_LAYER + 1000
	Cerca11
		icon = 'casa.dmi'
		icon_state = "Cerca11"
		density = 1
		layer = MOB_LAYER + 1000
	Cerca12
		icon = 'casa.dmi'
		icon_state = "Cerca12"
		density = 1
		layer = MOB_LAYER + 1000
	Cerca13
		icon = 'casa.dmi'
		icon_state = "Cerca13"
		density = 1
		layer = MOB_LAYER + 1000
	Cerca14
		icon = 'casa.dmi'
		icon_state = "Cerca14"
		density = 1
		layer = MOB_LAYER + 1000
	Cerca15
		icon = 'casa.dmi'
		icon_state = "Cerca15"
		density = 1
		layer = MOB_LAYER + 1000
	Cerca16
		icon = 'casa.dmi'
		icon_state = "Cerca16"
		density = 1
		layer = MOB_LAYER + 1000
	Casa1
		icon = 'casa.dmi'
		icon_state = "Casa1"
		density = 1
	Casa2
		icon = 'casa.dmi'
		icon_state = "Casa2"
		density = 1
		layer = MOB_LAYER + 1000
	Casa3
		icon = 'casa.dmi'
		icon_state = "Casa3"
		density = 1
		layer = MOB_LAYER + 1000
	Casa4
		icon = 'casa.dmi'
		icon_state = "Casa4"
		density = 0
	Casa5
		icon = 'casa.dmi'
		icon_state = "Casa5"
		density = 1
		layer = MOB_LAYER + 1000
	Casa6
		icon = 'casa.dmi'
		icon_state = "Casa6"
		density = 1
		layer = MOB_LAYER + 1000
	Casa7
		icon = 'casa.dmi'
		icon_state = "Casa7"
		density = 1
		layer = MOB_LAYER + 1000
	Casa8
		icon = 'casa.dmi'
		icon_state = "Casa8"
		density = 1
		layer = MOB_LAYER + 1000
	Casa9
		icon = 'casa.dmi'
		icon_state = "Casa9"
		density = 1
		layer = MOB_LAYER + 1000
	Casa10
		icon = 'casa.dmi'
		icon_state = "Casa10"
		density = 1
		layer = MOB_LAYER + 1000
	Casa11
		icon = 'casa.dmi'
		icon_state = "Casa11"
		density = 1
		layer = MOB_LAYER + 1000
	Casa12
		icon = 'casa.dmi'
		icon_state = "Casa12"
		density = 1
		layer = MOB_LAYER + 1000
	Casa13
		icon = 'casa.dmi'
		icon_state = "Casa13"
		density = 0
	Casa14
		icon = 'casa.dmi'
		icon_state = "Casa14"
		density = 0
	Casa15
		icon = 'casa.dmi'
		icon_state = "Casa15"
		density = 1
		layer = MOB_LAYER + 1000
	Casa16
		icon = 'casa.dmi'
		icon_state = "Casa16"
		density = 0
	Casa17
		icon = 'casa.dmi'
		icon_state = "Casa17"
		density = 0
	Casa18
		icon = 'casa.dmi'
		icon_state = "Casa18"
		density = 1
	Bar1
		icon = 'casa.dmi'
		icon_state = "Bar1"
		density = 0
		layer = MOB_LAYER + 1000
	Bar2
		icon = 'casa.dmi'
		icon_state = "Bar2"
		density = 0
		layer = MOB_LAYER + 1000
	Bar3
		icon = 'casa.dmi'
		icon_state = "Bar3"
		density = 1
		layer = MOB_LAYER + 1000
	Bar4
		icon = 'casa.dmi'
		icon_state = "Bar4"
		density = 1
		layer = MOB_LAYER + 1000
	Bar5
		icon = 'casa.dmi'
		icon_state = "Bar5"
		density = 1
		layer = MOB_LAYER + 1000
	Bar6
		icon = 'casa.dmi'
		icon_state = "Bar6"
		density = 1
		layer = MOB_LAYER + 1000
	Bar7
		icon = 'casa.dmi'
		icon_state = "Bar7"
		density = 0
	Bar8
		icon = 'casa.dmi'
		icon_state = "Bar8"
		density = 0
	Poste1
		icon = 'casa.dmi'
		icon_state = "Poste1"
		density = 1
		layer = MOB_LAYER + 1000
	Poste2
		icon = 'casa.dmi'
		icon_state = "Poste2"
		density = 0
		layer = MOB_LAYER + 1000
	Poste3
		icon = 'casa.dmi'
		icon_state = "Poste3"
		density = 0
		layer = MOB_LAYER + 1000
	Aburame
		icon = 'casa.dmi'
		icon_state = "Aburame"
		density = 0
		layer = MOB_LAYER + 1000
	Nara
		icon = 'casa.dmi'
		icon_state = "Nara"
		density = 0
		layer = MOB_LAYER + 1000
	Akimichi
		icon = 'casa.dmi'
		icon_state = "Akimichi"
		density = 0
		layer = MOB_LAYER + 1000
	Hyuuga
		icon = 'casa.dmi'
		icon_state = "Hyuuga"
		density = 0
		layer = MOB_LAYER + 1000
	Uchiha
		icon = 'casa.dmi'
		icon_state = "Uchiha"
		density = 0
		layer = MOB_LAYER + 1000
	Inuzuka
		icon = 'casa.dmi'
		icon_state = "Inuzuka"
		density = 0
		layer = MOB_LAYER + 1000
	ParedeClan1
		icon = 'casa.dmi'
		icon_state = "ParedeClan1"
		density = 1
	ParedeClan2
		icon = 'casa.dmi'
		icon_state = "ParedeClan2"
		density = 1
	ParedeClan3
		icon = 'casa.dmi'
		icon_state = "ParedeClan3"
		density = 1
	ParedeClan4
		icon = 'casa.dmi'
		icon_state = "ParedeClan4"
		density = 1
	ParedeClan5
		icon = 'casa.dmi'
		icon_state = "ParedeClan5"
		density = 1
	ParedeClan6
		icon = 'casa.dmi'
		icon_state = "ParedeClan6"
		density = 1
	ParedeClan7
		icon = 'casa.dmi'
		icon_state = "ParedeClan7"
		density = 1
	ParedeClan8
		icon = 'casa.dmi'
		icon_state = "ParedeClan8"
		density = 1
	ParedeClan9
		icon = 'casa.dmi'
		icon_state = "ParedeClan9"
		density = 1
	ParedeClan10
		icon = 'casa.dmi'
		icon_state = "ParedeClan10"
		density = 1
	ParedeClan11
		icon = 'casa.dmi'
		icon_state = "ParedeClan11"
		density = 1
	ParedeClan12
		icon = 'casa.dmi'
		icon_state = "ParedeClan12"
		density = 1
	ParedeClan13
		icon = 'casa.dmi'
		icon_state = "ParedeClan13"
		density = 1
	ParedeClan14
		icon = 'casa.dmi'
		icon_state = "ParedeClan14"
		density = 0
		layer = MOB_LAYER + 1000
	ParedeClan15
		icon = 'casa.dmi'
		icon_state = "ParedeClan15"
		density = 0
		layer = MOB_LAYER + 1000
	ParedeClan16
		icon = 'casa.dmi'
		icon_state = "ParedeClan16"
		density = 1
	ParedeClan17
		icon = 'casa.dmi'
		icon_state = "ParedeClan17"
		density = 1
	ParedeClan18
		icon = 'casa.dmi'
		icon_state = "ParedeClan18"
		density = 1
	ParedeClan19
		icon = 'casa.dmi'
		icon_state = "ParedeClan19"
		density = 1
	ParedeClan20
		icon = 'casa.dmi'
		icon_state = "ParedeClan20"
		density = 1
	ParedeClan21
		icon = 'casa.dmi'
		icon_state = "ParedeClan21"
		density = 1
	ParedeClan22
		icon = 'casa.dmi'
		icon_state = "ParedeClan22"
		density = 1
	ParedeClan23
		icon = 'casa.dmi'
		icon_state = "ParedeClan23"
		density = 1
	ParedeClan24
		icon = 'casa.dmi'
		icon_state = "ParedeClan24"
		density = 1
	Arena1
		icon = 'casa.dmi'
		icon_state = "Arena1"
		density = 1
	Arena2
		icon = 'casa.dmi'
		icon_state = "Arena2"
		density = 1
	Arena3
		icon = 'casa.dmi'
		icon_state = "Arena3"
		density = 0
		layer = MOB_LAYER + 1000
	Arena4
		icon = 'casa.dmi'
		icon_state = "Arena4"
		density = 1
	Arena5
		icon = 'casa.dmi'
		icon_state = "Arena5"
		density = 1
	Arena6
		icon = 'casa.dmi'
		icon_state = "Arena6"
		density = 1
	Arena7
		icon = 'casa.dmi'
		icon_state = "Arena7"
		density = 1
	Arena8
		icon = 'casa.dmi'
		icon_state = "Arena8"
		density = 1
	Arena9
		icon = 'casa.dmi'
		icon_state = "Arena9"
		density = 1
	Arena10
		icon = 'casa.dmi'
		icon_state = "Arena10"
		density = 1
	Arena11
		icon = 'casa.dmi'
		icon_state = "Arena11"
		density = 1
	Arena12
		icon = 'casa.dmi'
		icon_state = "Arena12"
		density = 1
	Arena13
		icon = 'casa.dmi'
		icon_state = "Arena13"
		density = 1
	Arena14
		icon = 'casa.dmi'
		icon_state = "Arena14"
		density = 1
	Arena15
		icon = 'casa.dmi'
		icon_state = "Arena15"
		density = 1
	Arena16
		icon = 'casa.dmi'
		icon_state = "Arena16"
		density = 1
	Arena17
		icon = 'casa.dmi'
		icon_state = "Arena17"
		density = 0
		layer = MOB_LAYER + 1000
	Arena18
		icon = 'casa.dmi'
		icon_state = "Arena18"
		density = 1
	Arena19
		icon = 'casa.dmi'
		icon_state = "Arena19"
		density = 0
	Arena20
		icon = 'casa.dmi'
		icon_state = "Arena20"
		density = 0
	Arena21
		icon = 'casa.dmi'
		icon_state = "Arena21"
		density = 1
	Arena22
		icon = 'casa.dmi'
		icon_state = "Arena22"
		density = 1
	Arena23
		icon = 'casa.dmi'
		icon_state = "Arena23"
		density = 1
	Arena24
		icon = 'casa.dmi'
		icon_state = "Arena24"
		density = 1
	Arena25
		icon = 'casa.dmi'
		icon_state = "Arena25"
		density = 1
	Arena26
		icon = 'casa.dmi'
		icon_state = "Arena26"
		density = 1
	Arena27
		icon = 'casa.dmi'
		icon_state = "Arena27"
		density = 1
	Arena28
		icon = 'casa.dmi'
		icon_state = "Arena28"
		density = 1
	CasaClan1
		icon = 'casa.dmi'
		icon_state = "CasaClan1"
		density = 0
	CasaClan2
		icon = 'casa.dmi'
		icon_state = "CasaClan2"
		density = 0
	CasaClan3
		icon = 'casa.dmi'
		icon_state = "CasaClan3"
		density = 0
	CasaClan4
		icon = 'casa.dmi'
		icon_state = "CasaClan4"
		density = 0
	CasaClan5
		icon = 'casa.dmi'
		icon_state = "CasaClan5"
		density = 0
	CasaClan6
		icon = 'casa.dmi'
		icon_state = "CasaClan6"
		density = 0
	CasaClan7
		icon = 'casa.dmi'
		icon_state = "CasaClan7"
		density = 0
	CasaClan8
		icon = 'casa.dmi'
		icon_state = "CasaClan8"
		density = 1
	CasaClan9
		icon = 'casa.dmi'
		icon_state = "CasaClan9"
		density = 1
	CasaClan10
		icon = 'casa.dmi'
		icon_state = "CasaClan10"
		density = 1
	CasaClan11
		icon = 'casa.dmi'
		icon_state = "CasaClan11"
		density = 1
	CasaClan12
		icon = 'casa.dmi'
		icon_state = "CasaClan12"
		density = 0
	fire1
		icon = 'fire.dmi'
		icon_state = "fire1"
		density = 1
		layer = MOB_LAYER + 1000
	fire2
		icon = 'fire.dmi'
		icon_state = "fire2"
		density = 1
		layer = MOB_LAYER + 1000
	fire3
		icon = 'fire.dmi'
		icon_state = "fire3"
		density = 1
		layer = MOB_LAYER + 1000
	fire4
		icon = 'fire.dmi'
		icon_state = "fire4"
		density = 1
		layer = MOB_LAYER + 1000
turf/prisaosuna
	entrada
		Enter()
			if(usr.ninja != "Akatsuki")
			else
				return 1
				usr.loc = locate(2,874,2)
	saida
		Enter()
			if(usr.ninja != "Akatsuki")
			else
				return 1
				usr.loc = locate(232,230,3)









//----------------------------------------------------------------------------------

// Casa 6 ( Restaurante )

//-----------------------------------------------------------------------------------

turf/Casas/Casa6
	Parte1
		icon='Casa6.dmi'
		icon_state="1"
		density=1
	Parte2
		icon='Casa6.dmi'
		icon_state="2"
		density=1
	Parte3
		icon='Casa6.dmi'
		icon_state="3"
		density=1
	Parte4
		icon='Casa6.dmi'
		icon_state="4"
		density=1
	Parte5
		icon='Casa6.dmi'
		icon_state="5"
		density=1
	Parte6
		icon='Casa6.dmi'
		icon_state="6"
		density=1
	Parte7
		icon='Casa6.dmi'
		icon_state="7"
		density=1
	Parte8
		icon='Casa6.dmi'
		icon_state="8"
		density=1
	Parte9
		icon='Casa6.dmi'
		icon_state="9"
		density=1
	Parte10
		icon='Casa6.dmi'
		icon_state="10"
		density=1
	Parte11
		icon='Casa6.dmi'
		icon_state="11"
		density=1
	Parte12
		icon='Casa6.dmi'
		icon_state="12"
		density=1
	Parte13
		icon='Casa6.dmi'
		icon_state="13"
		density=1
	Parte14
		icon='Casa6.dmi'
		icon_state="14"
		density=1
	Parte15
		icon='Casa6.dmi'
		icon_state="15"
		density=1
	Parte16
		icon='Casa6.dmi'
		icon_state="16"
		density=1

//----------------------------------------------------------------------------------

// Casa 5

//-----------------------------------------------------------------------------------

turf/Casas/Casa5
	Parte1
		icon='Casa5.dmi'
		icon_state="1"
		density=1
	Parte2
		icon='Casa5.dmi'
		icon_state="2"
		density=1
	Parte3
		icon='Casa5.dmi'
		icon_state="3"
		density=1
	Parte4
		icon='Casa5.dmi'
		icon_state="4"
		density=1
	Parte5
		icon='Casa5.dmi'
		icon_state="5"
		density=1
	Parte6
		icon='Casa5.dmi'
		icon_state="6"
		density=1
	Parte7
		icon='Casa5.dmi'
		icon_state="7"
		density=1
	Parte8
		icon='Casa5.dmi'
		icon_state="8"
		density=1
	Parte9
		icon='Casa5.dmi'
		icon_state="9"
		density=1
	Parte10
		icon='Casa5.dmi'
		icon_state="10"
		density=1
	Parte11
		icon='Casa5.dmi'
		icon_state="11"
		density=1
	Parte12
		icon='Casa5.dmi'
		icon_state="12"
		density=1
	Parte13
		icon='Casa5.dmi'
		icon_state="13"
		density=1
	Parte14
		icon='Casa5.dmi'
		icon_state="14"
		density=1
	Parte15
		icon='Casa5.dmi'
		icon_state="15"
		density=1
	Parte16
		icon='Casa5.dmi'
		icon_state="16"
		density=1
//------------------------------------------------------------------------------------

//Casa 4

//------------------------------------------------------------------------------------
turf/Casas/Casa4
	Parte1
		icon='Casa4.dmi'
		icon_state="1"
		density=1
	Parte2
		icon='Casa4.dmi'
		icon_state="2"
		density=1
	Parte3
		icon='Casa4.dmi'
		icon_state="3"
		density=1
	Parte4
		icon='Casa4.dmi'
		icon_state="4"
		density=1
	Parte5
		icon='Casa4.dmi'
		icon_state="5"
		density=1
	Parte6
		icon='Casa4.dmi'
		icon_state="6"
		density=1
	Parte7
		icon='Casa4.dmi'
		icon_state="7"
		density=1
	Parte8
		icon='Casa4.dmi'
		icon_state="8"
		density=1
	Parte9
		icon='Casa4.dmi'
		icon_state="9"
		density=1
	Parte10
		icon='Casa4.dmi'
		icon_state="10"
		density=1
	Parte11
		icon='Casa4.dmi'
		icon_state="11"
		density=1
	Parte12
		icon='Casa4.dmi'
		icon_state="12"
		density=1
	Parte13
		icon='Casa4.dmi'
		icon_state="13"
		density=1
	Parte14
		icon='Casa4.dmi'
		icon_state="14"
		density=1
	Parte15
		icon='Casa4.dmi'
		icon_state="15"
		density=1
	Parte16
		icon='Casa4.dmi'
		icon_state="16"
		density=1
	Parte17
		icon='Casa4.dmi'
		icon_state="17"
		density=1
	Parte18
		icon='Casa4.dmi'
		icon_state="18"
		density=1
	Parte19
		icon='Casa4.dmi'
		icon_state="19"
		density=1
	Parte20
		icon='Casa4.dmi'
		icon_state="20"
		density=1
	Parte21
		icon='Casa4.dmi'
		icon_state="21"
		density=1
	Parte22
		icon='Casa4.dmi'
		icon_state="22"
		density=1
	Parte23
		icon='Casa4.dmi'
		icon_state="23"
		density=1
	Parte24
		icon='Casa4.dmi'
		icon_state="24"
		density=1
//-------------------------------------------------------------------------------------

// Casa 3

//------------------------------------------------------------------------------------

turf/Casas/Casa3
	Parte1
		icon='Casa3.dmi'
		icon_state="1"
		density=1
	Parte2
		icon='Casa3.dmi'
		icon_state="2"
		density=1
	Parte3
		icon='Casa3.dmi'
		icon_state="3"
		density=1
	Parte4
		icon='Casa3.dmi'
		icon_state="4"
		density=1
	Parte5
		icon='Casa3.dmi'
		icon_state="5"
		density=1
	Parte6
		icon='Casa3.dmi'
		icon_state="6"
		density=1
	Parte7
		icon='Casa3.dmi'
		icon_state="7"
		density=1
	Parte8
		icon='Casa3.dmi'
		icon_state="8"
		density=1
	Parte9
		icon='Casa3.dmi'
		icon_state="9"
		density=1
	Parte10
		icon='Casa3.dmi'
		icon_state="10"
		density=1
	Parte11
		icon='Casa3.dmi'
		icon_state="11"
		density=1
	Parte12
		icon='Casa3.dmi'
		icon_state="12"
		density=1
	Parte13
		icon='Casa3.dmi'
		icon_state="13"
		density=1
	Parte14
		icon='Casa3.dmi'
		icon_state="14"
		density=1
	Parte15
		icon='Casa3.dmi'
		icon_state="15"
		density=1
	Parte16
		icon='Casa3.dmi'
		icon_state="16"
		density=1
	Parte17
		icon='Casa3.dmi'
		icon_state="17"
		density=1
	Parte18
		icon='Casa3.dmi'
		icon_state="18"
		density=1
	Parte19
		icon='Casa3.dmi'
		icon_state="19"
		density=1
	Parte20
		icon='Casa3.dmi'
		icon_state="20"
		density=1
	Parte21
		icon='Casa3.dmi'
		icon_state="21"
		density=1



//---------------------------------------------------------------------------------------------

//caminho

//---------------------------------------------------------------------------------------------

turf/Caminhos/Caminho1
	Caminho1
		icon='caminho.dmi'
		icon_state="1"
turf/Caminhos/Caminho1
	Caminho2
		icon='caminho.dmi'
		icon_state="2"
turf/Caminhos/Caminho1
	Caminho3
		icon='caminho.dmi'
		icon_state="3"
turf/Caminhos/Caminho1
	Caminho4
		icon='caminho.dmi'
		icon_state="4"
turf/Caminhos/Caminho1
	Caminho5
		icon='caminho.dmi'
		icon_state="5"
turf/Caminhos/Caminho1
	Caminho6
		icon='caminho.dmi'
		icon_state="6"
turf/Caminhos/Caminho1
	Caminho7
		icon='caminho.dmi'
		icon_state="7"
turf/Caminhos/Caminho1
	Caminho8
		icon='caminho.dmi'
		icon_state="8"
turf/Caminhos/Caminho1
	Caminho9
		icon='caminho.dmi'
		icon_state="9"
turf/Caminhos/Caminho1
	Caminho10
		icon='caminho.dmi'
		icon_state="10"

//-------------------------------------------------------------------------------------------

// Montanha dos kages

//-------------------------------------------------------------------------------------------

obj/Estatuas/Kages
	Parte1
		icon='EstatuaKages.dmi'
		icon_state="1"
	Parte2
		icon='EstatuaKages.dmi'
		icon_state="2"
	Parte3
		icon='EstatuaKages.dmi'
		icon_state="3"
	Parte4
		icon='EstatuaKages.dmi'
		icon_state="4"
	Parte5
		icon='EstatuaKages.dmi'
		icon_state="5"
	Parte6
		icon='EstatuaKages.dmi'
		icon_state="6"
	Parte7
		icon='EstatuaKages.dmi'
		icon_state="7"
	Parte8
		icon='EstatuaKages.dmi'
		icon_state="8"
	Parte9
		icon='EstatuaKages.dmi'
		icon_state="9"
	Parte10
		icon='EstatuaKages.dmi'
		icon_state="10"
	Parte11
		icon='EstatuaKages.dmi'
		icon_state="11"
	Parte12
		icon='EstatuaKages.dmi'
		icon_state="12"
	Parte13
		icon='EstatuaKages.dmi'
		icon_state="13"
	Parte14
		icon='EstatuaKages.dmi'
		icon_state="14"
	Parte15
		icon='EstatuaKages.dmi'
		icon_state="15"
	Parte16
		icon='EstatuaKages.dmi'
		icon_state="16"
	Parte17
		icon='EstatuaKages.dmi'
		icon_state="17"
	Parte18
		icon='EstatuaKages.dmi'
		icon_state="18"
	Parte19
		icon='EstatuaKages.dmi'
		icon_state="19"
	Parte20
		icon='EstatuaKages.dmi'
		icon_state="20"
	Parte21
		icon='EstatuaKages.dmi'
		icon_state="21"
	Parte22
		icon='EstatuaKages.dmi'
		icon_state="22"
	Parte23
		icon='EstatuaKages.dmi'
		icon_state="23"
	Parte24
		icon='EstatuaKages.dmi'
		icon_state="24"
	Parte25
		icon='EstatuaKages.dmi'
		icon_state="25"
	Parte26
		icon='EstatuaKages.dmi'
		icon_state="26"
	Parte27
		icon='EstatuaKages.dmi'
		icon_state="27"
	Parte28
		icon='EstatuaKages.dmi'
		icon_state="28"
	Parte29
		icon='EstatuaKages.dmi'
		icon_state="29"
	planta8
		icon = 'arvoree.dmi'
		icon_state = "flor"
		density = 0

//----------------------------------------------------------------------------------------

// Shop

//----------------------------------------------------------------------------------------

turf/shop
	shop1
		icon = 'shops.dmi'
		icon_state = "1"
		density = 1
	shop2
		icon = 'shops.dmi'
		icon_state = "2"
		density = 1
	shop3
		icon = 'shops.dmi'
		icon_state = "3"
		density = 1
	shop4
		icon = 'shops.dmi'
		icon_state = "4"
		density = 1
	shop5
		icon = 'shops.dmi'
		icon_state = "5"
		density = 1
	shop6
		icon = 'shops.dmi'
		icon_state = "6"
		density = 1
	shop7
		icon = 'shops.dmi'
		icon_state = "7"
		density = 1
	shop8
		icon = 'shops.dmi'
		icon_state = "8"
		density = 1
	shop9
		icon = 'shops.dmi'
		icon_state = "9"
		density = 1
	shop10
		icon = 'shops.dmi'
		icon_state = "10"
		density = 1
	shop11
		icon = 'shops.dmi'
		icon_state = "11"
		density = 1
	shop12
		icon = 'shops.dmi'
		icon_state = "12"
		density = 1
	shop13
		icon = 'shops.dmi'
		icon_state = "13"
		density = 1
	shop14
		icon = 'shops.dmi'
		icon_state = "14"
		density = 1
	shop15
		icon = 'shops.dmi'
		icon_state = "15"
		density = 1
	shop16
		icon = 'shops.dmi'
		icon_state = "16"
		density = 1
	shop17
		icon = 'shops.dmi'
		icon_state = "17"
		density = 1
	shop18
		icon = 'shops.dmi'
		icon_state = "18"
		density = 1
	shop19
		icon = 'shops.dmi'
		icon_state = "19"
		density = 1
	shop20
		icon = 'shops.dmi'
		icon_state = "20"
		density = 1
	shop21
		icon = 'shops.dmi'
		icon_state = ""
		density = 1



//----------------------------------------------------------------------------------------

// Ramen

//----------------------------------------------------------------------------------------

turf/Ramen
	Parte1
		icon = 'ramenn.dmi'
		icon_state = "1"
		density = 1
	Parte2
		icon = 'ramenn.dmi'
		icon_state = "2"
		density = 1
	Parte3
		icon = 'ramenn.dmi'
		icon_state = "3"
		density = 1
	Parte4
		icon = 'ramenn.dmi'
		icon_state = "4"
		density = 1
	Parte5
		icon = 'ramenn.dmi'
		icon_state = "5"
		density = 1
	Parte6
		icon = 'ramenn.dmi'
		icon_state = "6"
		density = 1
	Parte7
		icon = 'ramenn.dmi'
		icon_state = "7"
		density = 1
	Parte8
		icon = 'ramenn.dmi'
		icon_state = "8"
		density = 1
	Parte9
		icon = 'ramenn.dmi'
		icon_state = "9"
		density = 1
	Parte10
		icon = 'ramenn.dmi'
		icon_state = "10"
		density = 1
	Parte11
		icon = 'ramenn.dmi'
		icon_state = "11"
		density = 1
	Parte12
		icon = 'ramenn.dmi'
		icon_state = "12"
		density = 1
	Parte13
		icon = 'ramenn.dmi'
		icon_state = "13"
		density = 1
	Parte14
		icon = 'ramenn.dmi'
		icon_state = "14"
		density = 1
	Parte15
		icon = 'ramenn.dmi'
		icon_state = "15"
		density = 1
	Parte16
		icon = 'ramenn.dmi'
		icon_state = "16"
		density = 1
	Parte17
		icon = 'ramenn.dmi'
		icon_state = "17"
		density = 1
	Parte18
		icon = 'ramenn.dmi'
		icon_state = "18"
		density = 1
	Parte19
		icon = 'ramenn.dmi'
		icon_state = "19"
		density = 1
	Parte20
		icon = 'ramenn.dmi'
		icon_state = "20"
		density = 1
	Parte21
		icon = 'ramenn.dmi'
		icon_state = "21"
		density = 1
	Parte22
		icon = 'ramenn.dmi'
		icon_state = "22"
		density = 1
	Parte23
		icon = 'ramenn.dmi'
		icon_state = "23"
		density = 1
	Parte24
		icon = 'ramenn.dmi'
		icon_state = "24"
		density = 1
	Parte25
		icon = 'ramenn.dmi'
		icon_state = "25"
		density = 1
	Parte26
		icon = 'ramenn.dmi'
		icon_state = "26"
		density = 1
	Parte27
		icon = 'ramenn.dmi'
		icon_state = "27"
		density = 1
	Parte28
		icon = 'ramenn.dmi'
		icon_state = "28"
		density = 1
	Parte29
		icon = 'ramenn.dmi'
		icon_state = "29"
		density = 1
	Parte30
		icon = 'ramenn.dmi'
		icon_state = "30"
		density = 1
	Parte31
		icon = 'ramenn.dmi'
		icon_state = "31"
		density = 1
	Parte32
		icon = 'ramenn.dmi'
		icon_state = "32"
		density = 1
	Parte33
		icon = 'ramenn.dmi'
		icon_state = "33"
		density = 1
	Parte34
		icon = 'ramenn.dmi'
		icon_state = "34"
		density = 1
	Parte35
		icon = 'ramenn.dmi'
		icon_state = "35"
		density = 1
	Parte36
		icon = 'ramenn.dmi'
		icon_state = "36"
		density = 1
	Parte37
		icon = 'ramenn.dmi'
		icon_state = "37"
		density = 1
	Parte38
		icon = 'ramenn.dmi'
		icon_state = "38"
		density = 1
	Parte39
		icon = 'ramenn.dmi'
		icon_state = "39"
		density = 1
	Parte40
		icon = 'ramenn.dmi'
		icon_state = "40"
		density = 1
	Parte41
		icon = 'ramenn.dmi'
		icon_state = "41"
		density = 1

//----------------------------------------------------------------------------------------

// Casa2

//----------------------------------------------------------------------------------------

turf/Casas/Casa2
	Parte1
		icon = 'casa2.dmi'
		icon_state = "1"
		density = 1
	Parte2
		icon = 'casa2.dmi'
		icon_state = "2"
		density = 1
	Parte3
		icon = 'casa2.dmi'
		icon_state = "3"
		density = 1
	Parte4
		icon = 'casa2.dmi'
		icon_state = "4"
		density = 1
	Parte5
		icon = 'casa2.dmi'
		icon_state = "5"
		density = 1
	Parte6
		icon = 'casa2.dmi'
		icon_state = "6"
		density = 1
	Parte7
		icon = 'casa2.dmi'
		icon_state = "7"
		density = 1
	Parte8
		icon = 'casa2.dmi'
		icon_state = "8"
		density = 1
	Parte9
		icon = 'casa2.dmi'
		icon_state = "9"
		density = 1
	Parte10
		icon = 'casa2.dmi'
		icon_state = "10"
		density = 1
	Parte11
		icon = 'casa2.dmi'
		icon_state = "11"
		density = 1
	Parte12
		icon = 'casa2.dmi'
		icon_state = "12"
		density = 1
	Parte13
		icon = 'casa2.dmi'
		icon_state = "13"
		density = 1
	Parte14
		icon = 'casa2.dmi'
		icon_state = "14"
		density = 1
	Parte15
		icon = 'casa2.dmi'
		icon_state = "15"
		density = 1
	Parte16
		icon = 'casa2.dmi'
		icon_state = "16"
		density = 1
	Parte17
		icon = 'casa2.dmi'
		icon_state = "17"
		density = 1
	Parte18
		icon = 'casa2.dmi'
		icon_state = "18"
		density = 1
	Parte19
		icon = 'casa2.dmi'
		icon_state = "19"
		density = 1
	Parte20
		icon = 'casa2.dmi'
		icon_state = "20"
		density = 1
	Parte21
		icon = 'casa2.dmi'
		icon_state = "21"
		density = 1
	Parte22
		icon = 'casa2.dmi'
		icon_state = "22"
		density = 1
	Parte23
		icon = 'casa2.dmi'
		icon_state = "23"
		density = 1
	Parte24
		icon = 'casa2.dmi'
		icon_state = "24"
		density = 1
	Parte25
		icon = 'casa2.dmi'
		icon_state = "25"
		density = 1
	Parte26
		icon = 'casa2.dmi'
		icon_state = "26"
		density = 1
	Parte27
		icon = 'casa2.dmi'
		icon_state = "27"
		density = 1
	Parte28
		icon = 'casa2.dmi'
		icon_state = "28"
		density = 1
	Parte29
		icon = 'casa2.dmi'
		icon_state = "29"
		density = 1
	Parte30
		icon = 'casa2.dmi'
		icon_state = "30"
		density = 1
	Parte31
		icon = 'casa2.dmi'
		icon_state = "31"
		density = 1
	Parte32
		icon = 'casa2.dmi'
		icon_state = "32"
		density = 1
	Parte33
		icon = 'casa2.dmi'
		icon_state = "33"
		density = 1
	Parte34
		icon = 'casa2.dmi'
		icon_state = "34"
		density = 1
	Parte35
		icon = 'casa2.dmi'
		icon_state = "35"
		density = 1
	Parte50
		icon = 'casa2.dmi'
		icon_state = "50"
		density = 1


//----------------------------------------------------------------------------------------

// Memorial

//----------------------------------------------------------------------------------------

turf/Memorial
	Parte1
		icon = 'memorial.dmi'
		icon_state = "1"
		density = 1
	Parte2
		icon = 'memorial.dmi'
		icon_state = "2"
		density = 1
	Parte3
		icon = 'memorial.dmi'
		icon_state = "3"
		density = 1
	Parte4
		icon = 'memorial.dmi'
		icon_state = "4"
		density = 1
	Parte5
		icon = 'memorial.dmi'
		icon_state = "5"
		density = 1
	Parte6
		icon = 'memorial.dmi'
		icon_state = "6"
		density = 1
	Parte7
		icon = 'memorial.dmi'
		icon_state = "7"
		density = 1
	Parte8
		icon = 'memorial.dmi'
		icon_state = "8"
		density = 1
	Parte9
		icon = 'memorial.dmi'
		icon_state = "9"
		density = 1
	Parte10
		icon = 'memorial.dmi'
		icon_state = "10"
		density = 1
	Parte11
		icon = 'memorial.dmi'
		icon_state = "11"
		density = 1










//----------------------------------------------------------------------------------------

// Hospital

//----------------------------------------------------------------------------------------

turf/hospital
	Parte1
		icon = 'hospital.dmi'
		icon_state = "1"
		density = 1
	Parte2
		icon = 'hospital.dmi'
		icon_state = "2"
		density = 1
	Parte3
		icon = 'hospital.dmi'
		icon_state = "3"
		density = 1
	Parte4
		icon = 'hospital.dmi'
		icon_state = "4"
		density = 1
	Parte5
		icon = 'hospital.dmi'
		icon_state = "5"
		density = 1
	Parte6
		icon = 'hospital.dmi'
		icon_state = "6"
		density = 1
	Parte7
		icon = 'hospital.dmi'
		icon_state = "7"
		density = 1
	Parte8
		icon = 'hospital.dmi'
		icon_state = "8"
		density = 1
	Parte9
		icon = 'hospital.dmi'
		icon_state = "9"
		density = 1
	Parte10
		icon = 'hospital.dmi'
		icon_state = "10"
		density = 1
	Parte11
		icon = 'hospital.dmi'
		icon_state = "11"
		density = 1
	Parte12
		icon = 'hospital.dmi'
		icon_state = "12"
		density = 1
	Parte13
		icon = 'hospital.dmi'
		icon_state = "13"
		density = 1
	Parte14
		icon = 'hospital.dmi'
		icon_state = "14"
		density = 1
	Parte15
		icon = 'hospital.dmi'
		icon_state = "15"
		density = 1
	Parte16
		icon = 'hospital.dmi'
		icon_state = "16"
		density = 1
	Parte17
		icon = 'hospital.dmi'
		icon_state = "17"
		density = 1
	Parte18
		icon = 'hospital.dmi'
		icon_state = "18"
		density = 1
	Parte19
		icon = 'hospital.dmi'
		icon_state = "19"
		density = 1
	Parte20
		icon = 'hospital.dmi'
		icon_state = "20"
		density = 1
	Parte21
		icon = 'hospital.dmi'
		icon_state = "21"
		density = 1
	Parte22
		icon = 'hospital.dmi'
		icon_state = "22"
		density = 1
	Parte23
		icon = 'hospital.dmi'
		icon_state = "23"
		density = 1
	Parte24
		icon = 'hospital.dmi'
		icon_state = "24"
		density = 1
	Parte25
		icon = 'hospital.dmi'
		icon_state = "25"
		density = 1
	Parte26
		icon = 'hospital.dmi'
		icon_state = "26"
		density = 1
	Parte27
		icon = 'hospital.dmi'
		icon_state = "27"
		density = 1
	Parte28
		icon = 'hospital.dmi'
		icon_state = "28"
		density = 1
	Parte29
		icon = 'hospital.dmi'
		icon_state = "29"
		density = 1
	Parte30
		icon = 'hospital.dmi'
		icon_state = "30"
		density = 1
	Parte31
		icon = 'hospital.dmi'
		icon_state = "31"
		density = 1
	Parte32
		icon = 'hospital.dmi'
		icon_state = "32"
		density = 1
	Parte33
		icon = 'hospital.dmi'
		icon_state = "33"
		density = 1
	Parte34
		icon = 'hospital.dmi'
		icon_state = "34"
		density = 1
	Parte35
		icon = 'hospital.dmi'
		icon_state = "35"
		density = 1
	Parte36
		icon = 'hospital.dmi'
		icon_state = "36"
		density = 1
	Parte37
		icon = 'hospital.dmi'
		icon_state = "37"
		density = 1
	Parte38
		icon = 'hospital.dmi'
		icon_state = "38"
		density = 1
	Parte39
		icon = 'hospital.dmi'
		icon_state = "39"
		density = 1
	Parte40
		icon = 'hospital.dmi'
		icon_state = "40"
		density = 1
	Parte41
		icon = 'hospital.dmi'
		icon_state = "41"
		density = 1
	Parte42
		icon = 'hospital.dmi'
		icon_state = "42"
		density = 1
	Parte43
		icon = 'hospital.dmi'
		icon_state = "43"
		density = 1
	Parte44
		icon = 'hospital.dmi'
		icon_state = "44"
		density = 1
	Parte45
		icon = 'hospital.dmi'
		icon_state = "45"
		density = 1
	Parte46
		icon = 'hospital.dmi'
		icon_state = "46"
		density = 1
	Parte47
		icon = 'hospital.dmi'
		icon_state = "47"
		density = 1
	Parte48
		icon = 'hospital.dmi'
		icon_state = "48"
		density = 1
	Parte49
		icon = 'hospital.dmi'
		icon_state = "49"
		density = 1
	Parte50
		icon = 'hospital.dmi'
		icon_state = "50"
		density = 1
	Parte51
		icon = 'hospital.dmi'
		icon_state = "51"
		density = 1
	Parte52
		icon = 'hospital.dmi'
		icon_state = "52"
		density = 1
	Parte53
		icon = 'hospital.dmi'
		icon_state = "53"
		density = 1
	Parte54
		icon = 'hospital.dmi'
		icon_state = "54"
		density = 1
	Parte55
		icon = 'hospital.dmi'
		icon_state = "55"
		density = 1
	Parte56
		icon = 'hospital.dmi'
		icon_state = "56"
		density = 1
	Parte57
		icon = 'hospital.dmi'
		icon_state = "57"
		density = 1
	Parte58
		icon = 'hospital.dmi'
		icon_state = "58"
		density = 1
	Parte59
		icon = 'hospital.dmi'
		icon_state = "59"
		density = 1
	Parte60
		icon = 'hospital.dmi'
		icon_state = "60"
		density = 1
	Parte61
		icon = 'hospital.dmi'
		icon_state = "61"
		density = 1
	Parte62
		icon = 'hospital.dmi'
		icon_state = "62"
		density = 1
	Parte63
		icon = 'hospital.dmi'
		icon_state = "63"
		density = 1
	Parte64
		icon = 'hospital.dmi'
		icon_state = "64"
		density = 1
	Parte65
		icon = 'hospital.dmi'
		icon_state = "65"
		density = 1
	Parte66
		icon = 'hospital.dmi'
		icon_state = "66"
		density = 1
	Parte67
		icon = 'hospital.dmi'
		icon_state = "67"
		density = 1
	Parte68
		icon = 'hospital.dmi'
		icon_state = "68"
		density = 1
	Parte69
		icon = 'hospital.dmi'
		icon_state = "69"
		density = 1
	Parte70
		icon = 'hospital.dmi'
		icon_state = "70"
		density = 1
	Parte71
		icon = 'hospital.dmi'
		icon_state = "71"
		density = 1
	Parte72
		icon = 'hospital.dmi'
		icon_state = "72"
		density = 1
	Parte73
		icon = 'hospital.dmi'
		icon_state = "73"
		density = 1
	Parte74
		icon = 'hospital.dmi'
		icon_state = "74"
		density = 1
	Parte75
		icon = 'hospital.dmi'
		icon_state = "75"
		density = 1
	Parte76
		icon = 'hospital.dmi'
		icon_state = "76"
		density = 1
	Parte77
		icon = 'hospital.dmi'
		icon_state = "77"
		density = 1
	Parte78
		icon = 'hospital.dmi'
		icon_state = "78"
		density = 1
	Parte79
		icon = 'hospital.dmi'
		icon_state = "79"
		density = 1
	Parte80
		icon = 'hospital.dmi'
		icon_state = "80"
		density = 1
	Parte81
		icon = 'hospital.dmi'
		icon_state = "81"
		density = 1
	Parte82
		icon = 'hospital.dmi'
		icon_state = "82"
		density = 1
	Parte83
		icon = 'hospital.dmi'
		icon_state = "83"
		density = 1
	Parte84
		icon = 'hospital.dmi'
		icon_state = "84"
		density = 1
	Parte85
		icon = 'hospital.dmi'
		icon_state = "85"
		density = 1
	Parte86
		icon = 'hospital.dmi'
		icon_state = "86"
		density = 1
	Parte87
		icon = 'hospital.dmi'
		icon_state = "87"
		density = 1
	Parte88
		icon = 'hospital.dmi'
		icon_state = "88"
		density = 1
	Parte89
		icon = 'hospital.dmi'
		icon_state = "89"
		density = 1
	Parte90
		icon = 'hospital.dmi'
		icon_state = "90"
		density = 1
	Parte91
		icon = 'hospital.dmi'
		icon_state = "91"
		density = 1
	Parte92
		icon = 'hospital.dmi'
		icon_state = "92"
		density = 1
	Parte93
		icon = 'hospital.dmi'
		icon_state = "93"
		density = 1
	Parte94
		icon = 'hospital.dmi'
		icon_state = "94"
		density = 1
	Parte95
		icon = 'hospital.dmi'
		icon_state = "95"
		density = 1
	Parte96
		icon = 'hospital.dmi'
		icon_state = "96"
		density = 1
	Parte97
		icon = 'hospital.dmi'
		icon_state = "97"
		density = 1
	Parte98
		icon = 'hospital.dmi'
		icon_state = "98"
		density = 1
	Parte99
		icon = 'hospital.dmi'
		icon_state = "99"
		density = 1
	Parte100
		icon = 'hospital.dmi'
		icon_state = "100"
		density = 1
	Parte101
		icon = 'hospital.dmi'
		icon_state = "101"
		density = 1
	Parte102
		icon = 'hospital.dmi'
		icon_state = "102"
		density = 1
	Parte103
		icon = 'hospital.dmi'
		icon_state = "103"
		density = 1
	Parte104
		icon = 'hospital.dmi'
		icon_state = "104"
		density = 1
	Parte105
		icon = 'hospital.dmi'
		icon_state = "105"
		density = 1
	Parte106
		icon = 'hospital.dmi'
		icon_state = "106"
		density = 1
	Parte107
		icon = 'hospital.dmi'
		icon_state = "107"
		density = 1
	Parte108
		icon = 'hospital.dmi'
		icon_state = "108"
		density = 1
















































































































