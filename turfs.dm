area
	agua
		Entered(var/mob/casa/telhado/M)
			usr.inagua = 1
		Exited(var/mob/casa/telhado/M)
			usr.inagua = 0


turf
	DblClick(var/turf/O)
		if(usr.descansando == 1)
			usr << "Você está descasando!"
			return
		if(usr.ko == 1)
			usr << "Você está agonizado!"
			return
		if(usr.move == 0)
			return
		if(usr.zanzoken == 1)
			if(O.density == 0)
				spawn(5)
					flick("areia15",usr)
					usr.x = O.x
					usr.y = O.y
					usr.z = O.z
					usr.client.eye = usr.loc
mob/var
	perga1 = 0
	perga2 = 0
turf/Vilas
	KonohaSuna
		Enter()
			usr.loc = locate(999,usr.y,3)
	SunaKonoha
		Enter()
			usr.loc = locate(1,usr.y,1)
turf/akatsuki
	entrada
		Enter()
			if(usr.ninja != "Akatsuki")
				return
			else
				usr.loc = locate(23,535,2)
	saida
		Enter()
			if(usr.ninja != "Akatsuki")
				return
			else
				usr.loc = locate(3,912,1)
	CSSaida
		Enter()
			if(usr.vila == "Suna")
				usr.loc = locate(90,158,1)
				usr.client.eye = usr.loc
			if(usr.vila == "Nevoa")
				usr.loc = locate(844,68,1)
				usr.client.eye = usr.loc
			else
				usr.loc = locate(455,625,1)
				usr.client.eye = usr.loc
	CSentrada
		Enter()
			if(usr.ninja == "Gennin" && comecouCS)
				usr << "Ache um lugar vazio, aguarde o começo do Chunnin Shiken e faça a prova."
				usr.loc = locate(9,419,2)
				usr.client.eye = usr.loc
				return
			else
				usr << "Você não é um Gennin ou o Chunnin Shiken não está ocorrendo!"
				return
	entradaHokage
		Enter()
			if(usr.ninja == "Estudante"||usr.ninja=="Gennin"||usr.ninja=="Chunnin"||usr.ninja=="Jounnin"||usr.ninja=="Akatsuki"||usr.ninja=="Anbu-Ne"||usr.ninja=="S.O")
				usr<<"Aqui So Entra O Hokage Os 3 Sannins e Os Anbus!!!"
				return
			else
				usr.loc = locate(465,664,2)

	saidaHokage
		Enter()
			if(usr.ninja == "Estudante"||usr.ninja=="Gennin"||usr.ninja=="Chunnin"||usr.ninja=="Jounnin"||usr.ninja=="Akatsuki"||usr.ninja=="Anbu-Ne"||usr.ninja=="S.O")
				usr<<"Aqui So Entra O Hokage Os 3 Sannins e Os Anbus!!!"
				return
			else
				usr.loc = locate(605,602,1)
	entradaS.O
		Enter()
			if(usr.ninja != "S.O")
				usr<<"Aqui So Entra O Pessoal Da Sound Organization!!!"
				return
			else
				usr.loc = locate(604,587,2)

	saidaS.O
		Enter()
			if(usr.ninja != "S.O")
				usr<<"Aqui So Entra O Pessoal Da Sound Organization!!!"
				return
			else
				usr.loc = locate(973,274,1)
	entradaanbune
		Enter()
			if(usr.ninja != "Anbu-Ne")
				usr<<"Aqui So Entra Os Anbu-Ne!!!"
				return
			else
				usr.loc = locate(450,616,2)

	saidaanbune
		Enter()
			if(usr.ninja != "Anbu-Ne")
				usr<<"Aqui So Entra Os Anbu-Ne!!!"
				return
			else
				usr.loc = locate(603,592,1)
	entradafalca
		Enter()
			usr.loc = locate(468,9,2)
	entradaAburame
		Enter()
			usr.loc = locate(938,75,2)
	saidaAburame
		Enter()
			usr.loc = locate(710,670,1)
	entradaprisao
		Enter()
			usr.loc = locate(2,998,2)
	saidaprisao
		Enter()
			usr.loc = locate(545,446,1)
	entradaacademia
		Enter()
			usr.loc = locate(950,902,2)
	saidaacademia
		Enter()
			usr.loc = locate(455,662,1)
	entradafd
		Enter()
			usr.loc = locate(357,987,2)
	saidaafd
		Enter()
			usr.loc = locate(561,602,1)
	entradachunnin
		Enter()
			for(var/obj/chunnin/PergaminhodoCeu/O in usr.contents)
				usr.perga1 = 1
			for(var/obj/chunnin/PergaminhodaTerra/J in usr.contents)
				usr.perga2 = 1
			if(usr.perga2 && usr.perga1)
				usr.loc = locate(764,725,2)
				for(var/obj/chunnin/PergaminhodoCeu/O in usr.contents)
					del(O)
				for(var/obj/chunnin/PergaminhodaTerra/J in usr.contents)
					del(J)
				return
			if(usr.perga1 && !usr.perga2)
				usr.perga1 = 1
				usr.perga2 = 0
				usr << "Você só poderá entrar aqui com os dois pergaminhos!"
				return
			if(!usr.perga1 && usr.perga2)
				usr.perga1 = 0
				usr.perga2 = 1
				usr << "Você só poderá entrar aqui com os dois pergaminhos!"
				return
			else
				usr.perga1 = 0
				usr.perga2 = 0
				usr << "Você só poderá entrar aqui com os dois pergaminhos!"
				return
	saidachunnin
		Enter()
			if(usr.ninja == "Akatsuki")
				usr.loc = locate(23,535,2)
				usr.client.eye = usr.loc
			if(usr.vila == "Suna")
				usr.loc = locate(112,189,1)
				usr.client.eye = usr.loc
			if(usr.vila == "Nevoa")
				usr.loc = locate(868,83,1)
				usr.client.eye = usr.loc
			else
				usr.loc = locate(455,661,1)
				usr.client.eye = usr.loc
	entradasom
		Enter()
			usr.loc = locate(962,348,2)
	saidasom
		Enter()
			usr.loc = locate(184,915,5)
	entradacachoeira
		Enter()
			usr.loc = locate(50,238,2)
	saidacachoeira
		Enter()
			usr.loc = locate(871,579,1)
	entradanevoa
		Enter()
			usr.loc = locate(675,201,2)
	saidanevoa
		Enter()
			usr.loc = locate(81,1000,1)
turf/images
	sexo
		icon = 'sexo.png'
	cabelo
		icon = 'cabelo.png'
	vila
		icon = 'vila.png'
	entrada
		icon = 'entrada.png'
turf/density
	density1
		density = 1
	density0
		density = 0

turf/turfchao
	chao
		icon = 'turfs.dmi'
		icon_state = "chaovila"
		density = 0

mob/casa/telhado
	Telhado1
		icon = 'Telhado.dmi'
		icon_state = "Telhado1"
		density = 0
		invisibility = 1
		layer = MOB_LAYER + 1000
	Telhado2
		icon = 'Telhado.dmi'
		icon_state = "Telhado2"
		density = 0
		invisibility = 1
		layer = MOB_LAYER + 1000
	Telhado3
		icon = 'Telhado.dmi'
		icon_state = "Telhado3"
		density = 0
		invisibility = 1
		layer = MOB_LAYER + 1000
	Telhado4
		icon = 'Telhado.dmi'
		icon_state = "Telhado4"
		density = 0
		invisibility = 1
		layer = MOB_LAYER + 1000
	Telhado5
		icon = 'Telhado.dmi'
		icon_state = "Telhado5"
		density = 0
		invisibility = 1
		layer = MOB_LAYER + 1000
	Telhado6
		icon = 'telhado.dmi'
		icon_state = "telhado6"
		density = 0
		invisibility = 1
		layer = MOB_LAYER + 1000
	Telhado7
		icon = 'Telhado.dmi'
		icon_state = "Telhado7"
		density = 0
		invisibility = 1
		layer = MOB_LAYER + 1000
	Telhado8
		icon = 'Telhado.dmi'
		icon_state = "Telhado8"
		density = 0
		invisibility = 1
		layer = MOB_LAYER + 1000
	Telhado9
		icon = 'Telhado.dmi'
		icon_state = "Telhado9"
		density = 0
		invisibility = 1
		layer = MOB_LAYER + 1000
	Telhado10
		icon = 'Telhado.dmi'
		icon_state = "Telhado10"
		density = 0
		invisibility = 1
		layer = MOB_LAYER + 1000


turf/turfchao
	chao
		icon = 'turfs.dmi'
		icon_state = "chaovila"
		density = 0

mob/turfx
	Telhado9
		icon = 'Telhado.dmi'
		icon_state = "telhado9"
		density = 0
		invisibility = 1
		layer = MOB_LAYER + 1000

turf/turf
	paredeat
		icon = 'turfs.dmi'
		icon_state = "paredeat"
		density = 1
	chao
		icon = 'turfs.dmi'
		icon_state = "chao"
		density = 0
	planta1
		icon = 'turfs.dmi'
		icon_state = "planta1"
		density = 1
		layer = MOB_LAYER + 1000
	planta2
		icon = 'turfs.dmi'
		icon_state = "planta2"
		density = 1
		layer = MOB_LAYER + 1000
	planta3
		icon = 'turfs.dmi'
		icon_state = "planta3"
		density = 1
		layer = MOB_LAYER + 1000
	planta4
		icon = 'turfs.dmi'
		icon_state = "planta4"
		density = 1
		layer = MOB_LAYER + 1000
	planta5
		icon = 'turfs.dmi'
		icon_state = "planta5"
		density = 1
		layer = MOB_LAYER + 1000
	planta6
		icon = 'turfs.dmi'
		icon_state = "planta6"
		density = 1
		layer = MOB_LAYER + 1000
	planta7
		icon = 'turfs.dmi'
		icon_state = "planta7"
		density = 1
		layer = MOB_LAYER + 1000
turf/loja1
	mesab1
		icon = 'casa2.dmi'
		icon_state = "mesab1"
		density = 1
	mesab2
		icon = 'casa2.dmi'
		icon_state = "mesab2"
		density = 1
	mesab3
		icon = 'casa2.dmi'
		icon_state = "mesab3"
		density = 1
	mesab4
		icon = 'casa2.dmi'
		icon_state = "mesab4"
		density = 1
	sake
		icon = 'casa2.dmi'
		icon_state = "sa"
		density = 1
		layer = MOB_LAYER + 1000

	sake1
		icon = 'casa2.dmi'
		icon_state = "sa1"
		density = 1
		layer = MOB_LAYER + 1000

	sake2
		icon = 'casa2.dmi'
		icon_state = "sa2"
		density = 1
		layer = MOB_LAYER + 1000

	sake3
		icon = 'casa2.dmi'
		icon_state = "sa3"
		density = 1
		layer = MOB_LAYER + 1000

	mesasake
		icon = 'casa2.dmi'
		icon_state = "mesasake"
		density = 1
	mesasake1
		icon = 'casa2.dmi'
		icon_state = "mesasake1"
		density = 1
turf/turfobj
	toko
		icon = 'turfs.dmi'
		icon_state = "toco"
		density = 1
	toko1
		icon = 'turfs.dmi'
		icon_state = "toko1"
		density = 1
	toko2
		icon = 'turfs.dmi'
		icon_state = "toko2"
		density = 1
	toko3
		icon = 'turfs.dmi'
		icon_state = "toko3"
		density = 1
	flor
		icon = 'turfs.dmi'
		icon_state = "flor"
		density = 0
	pedra
		icon = 'turfs.dmi'
		icon_state = "pedra"
		density = 1
	jarro
		icon = 'turfs.dmi'
		icon_state = "jarro"
		density = 1
	lixeira
		icon = 'turfs.dmi'
		icon_state = "lixeira"
		density = 1
	ponte
		icon = 'turfs.dmi'
		icon_state = "ponte"
		density = 0
	pontec
		icon = 'turfs.dmi'
		icon_state = "pontec"
		density = 0
	pontek
		icon = 'turfs.dmi'
		icon_state = "pontek"
		density = 1
	piso
		icon = 'turfs.dmi'
		icon_state = "piso"
		density = 0
	parede
		icon = 'turfs.dmi'
		icon_state = "parede"
		density = 1
	paredeb
		icon = 'turfs.dmi'
		icon_state = "paredeb"
		density = 1
	paredeb2
		icon = 'turfs.dmi'
		icon_state = "paredeb2"
		density = 1
	grama
		icon = 'turfs.dmi'
		icon_state = "grama"
		density = 0
	separador1
		icon = 'turfs.dmi'
		icon_state = "separador1"
		density = 1
	separador2
		icon = 'turfs.dmi'
		icon_state = "separador2"
		density = 1
	separador3
		icon = 'turfs.dmi'
		icon_state = "separador3"
		density = 1
	separador4
		icon = 'turfs.dmi'
		icon_state = "separador4"
		density = 1
turf/escada
	escada1
		icon = 'turfs.dmi'
		icon_state = "escada1"
		density = 0

	escada2
		icon = 'turfs.dmi'
		icon_state = "escada2"
		density = 0
	escada3
		icon = 'turfs.dmi'
		icon_state = "escada3"
		density = 0
	escadax1
		icon = 'turfs.dmi'
		icon_state = "escadax1"
		density = 0
	escadax2
		icon = 'turfs.dmi'
		icon_state = "escadax2"
		density = 0
	escadax3
		icon = 'turfs.dmi'
		icon_state = "escadax3"
		density = 0
turf/motanha
	motanha1
		icon = 'montanha.dmi'
		icon_state = "motanha1"
		density = 1
	motanha2
		icon = 'montanha.dmi'
		icon_state = "motanha2"
		density = 0
	motanha3
		icon = 'montanha.dmi'
		icon_state = "motanha3"
		density = 1
	motanha4
		icon = 'montanha.dmi'
		icon_state = "motanha4"
		density = 0
		Entered()
			usr.ControleExp += usr.xp * rand(1,8)
			usr.FolegoExp += usr.xp * rand(1,4)
			usr.ChakraExp += usr.xp * rand(1,3)
			usr.ForcaExp += usr.xp * rand(1,5)
			usr.chakra -= rand(1,9)

			usr.stamina -= rand(1,6)

			usr.LevelUp()
			if(usr.dir != 1)
				return
			if(((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) < 150)
				var/random = rand(1,5)
				if(random == 1)
					return
				else
					usr.Move(locate(usr.x,usr.y-1,usr.z))
			if(((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) < 250)
				var/random = rand(1,4)
				if(random == 1)
					return
				else
					usr.Move(locate(usr.x,usr.y-1,usr.z))
			if(((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) < 300)
				var/random = rand(1,3)
				if(random == 1)
					return
				else
					usr.Move(locate(usr.x,usr.y-1,usr.z))
			else
				var/random = rand(1,2)
				if(random == 1)
					return
				else
					usr.Move(locate(usr.x,usr.y-1,usr.z))
	motanha5
		icon = 'montanha.dmi'
		icon_state = "motanha5"
		density = 0
		Entered()
			usr.ControleExp += usr.xp * rand(1,8)
			usr.FolegoExp += usr.xp * rand(1,4)
			usr.ChakraExp += usr.xp * rand(1,3)
			usr.ForcaExp += usr.xp * rand(1,5)
			usr.chakra -= rand(1,9)

			usr.stamina -= rand(1,6)

			usr.LevelUp()
			if(usr.dir != 1)
				return
			if(((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) < 150)
				var/random = rand(1,5)
				if(random == 1)
					return
				else
					usr.Move(locate(usr.x,usr.y-1,usr.z))
			if(((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) < 250)
				var/random = rand(1,4)
				if(random == 1)
					return
				else
					usr.Move(locate(usr.x,usr.y-1,usr.z))
			if(((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) < 300)
				var/random = rand(1,3)
				if(random == 1)
					return
				else
					usr.Move(locate(usr.x,usr.y-1,usr.z))
			else
				var/random = rand(1,3)
				if(random == 1)
					return
				else
					usr.Move(locate(usr.x,usr.y-1,usr.z))
	motanha6
		icon = 'montanha.dmi'
		icon_state = "motanha6"
		density = 0
		Entered()
			usr.ControleExp += usr.xp * rand(1,8)
			usr.FolegoExp += usr.xp * rand(1,4)
			usr.ChakraExp += usr.xp * rand(1,3)
			usr.ForcaExp += usr.xp * rand(1,5)
			usr.chakra -= rand(1,9)

			usr.stamina -= rand(1,6)

			usr.LevelUp()
			if(usr.dir != 1)
				return
			if(((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) < 150)
				var/random = rand(1,5)
				if(random == 1)
					return
				else
					usr.Move(locate(usr.x,usr.y-1,usr.z))
			if(((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) < 250)
				var/random = rand(1,4)
				if(random == 1)
					return
				else
					usr.Move(locate(usr.x,usr.y-1,usr.z))
			if(((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) < 300)
				var/random = rand(1,3)
				if(random == 1)
					return
				else
					usr.Move(locate(usr.x,usr.y-1,usr.z))
			else
				var/random = rand(1,3)
				if(random == 1)
					return
				else
					usr.Move(locate(usr.x,usr.y-1,usr.z))
	motanha7
		icon = 'montanha.dmi'
		icon_state = "motanha7"
		density = 0
		Entered()
			if(!ismob(usr)) return
			usr.ControleExp += usr.xp * rand(1,8)
			usr.FolegoExp += usr.xp * rand(1,4)
			usr.ChakraExp += usr.xp * rand(1,3)
			usr.ForcaExp += usr.xp * rand(1,5)
			usr.chakra -= rand(1,9)

			usr.stamina -= rand(1,6)

			usr.LevelUp()
			if(usr.dir != 1)
				return
			if(((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) < 150)
				var/random = rand(1,5)
				if(random == 1)
					return
				else
					usr.Move(locate(usr.x,usr.y-1,usr.z))
			if(((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) < 250)
				var/random = rand(1,4)
				if(random == 1)
					return
				else
					usr.Move(locate(usr.x,usr.y-1,usr.z))
			if(((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) < 300)
				var/random = rand(1,3)
				if(random == 1)
					return
				else
					usr.Move(locate(usr.x,usr.y-1,usr.z))
			else
				var/random = rand(1,3)
				if(random == 1)
					return
				else
					usr.Move(locate(usr.x,usr.y-1,usr.z))
	motanha8
		icon = 'montanha.dmi'
		icon_state = "motanha8"
		density = 0
		Entered()
			usr.ControleExp += usr.xp * rand(1,8)
			usr.FolegoExp += usr.xp * rand(1,4)
			usr.ChakraExp += usr.xp * rand(1,3)
			usr.ForcaExp += usr.xp * rand(1,5)
			usr.chakra -= rand(1,9)

			usr.stamina -= rand(1,6)

			usr.LevelUp()
			if(usr.dir != 1)
				return
			if(((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) < 150)
				var/random = rand(1,5)
				if(random == 1)
					return
				else
					usr.Move(locate(usr.x,usr.y-1,usr.z))
			if(((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) < 250)
				var/random = rand(1,4)
				if(random == 1)
					return
				else
					usr.Move(locate(usr.x,usr.y-1,usr.z))
			if(((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) < 300)
				var/random = rand(1,3)
				if(random == 1)
					return
				else
					usr.Move(locate(usr.x,usr.y-1,usr.z))
			else
				var/random = rand(1,3)
				if(random == 1)
					return
				else
					usr.Move(locate(usr.x,usr.y-1,usr.z))
	motanha9
		icon = 'montanha.dmi'
		icon_state = "motanha9"
		density = 1
	motanha10
		icon = 'montanha.dmi'
		icon_state = "motanha10"
		density = 0
		Entered()
			usr.ControleExp += usr.xp * rand(1,8)
			usr.FolegoExp += usr.xp * rand(1,4)
			usr.ChakraExp += usr.xp * rand(1,3)
			usr.ForcaExp += usr.xp * rand(1,5)
			usr.chakra -= rand(1,9)

			usr.stamina -= rand(1,6)

			usr.LevelUp()
			if(usr.dir != 1)
				return
			if(((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) < 150)
				var/random = rand(1,5)
				if(random == 1)
					return
				else
					usr.Move(locate(usr.x,usr.y-1,usr.z))
			if(((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) < 250)
				var/random = rand(1,4)
				if(random == 1)
					return
				else
					usr.Move(locate(usr.x,usr.y-1,usr.z))
			if(((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) < 300)
				var/random = rand(1,3)
				if(random == 1)
					return
				else
					usr.Move(locate(usr.x,usr.y-1,usr.z))
			else
				var/random = rand(1,3)
				if(random == 1)
					return
				else
					usr.Move(locate(usr.x,usr.y-1,usr.z))
	motanha11
		icon = 'montanha.dmi'
		icon_state = "motanha11"
		density = 1
	motanha12
		icon = 'montanha.dmi'
		icon_state = "motanha12"
		density = 1
	motanha13
		icon = 'montanha.dmi'
		icon_state = "motanha13"
		density = 1
	motanha14
		icon = 'montanha.dmi'
		icon_state = "motanha14"
		density = 1

turf/agua
	agua1
		icon = 'agua.dmi'
		icon_state = "agua1"
		density = 1
		Enter()
			if(usr.usandoSuimen == 1)
				usr.inagua = 1
				return 1
			else
				return
		Entered()
			if(usr.usandoSuimen == 1)
				usr.inagua = 1
				return 1
			else
				return
		Exit()
			usr.inagua = 0
			return 1
	agua2
		icon = 'agua.dmi'
		icon_state = "agua2"
		density = 1
		Enter()
			if(usr.usandoSuimen == 1)
				spawn(5)
					usr.inagua = 0
				return 1
			else
				return
		Exit()
			usr.inagua = 0
			return 1
	agua3
		icon = 'agua.dmi'
		icon_state = "agua3"
		density = 1
		Enter()
			if(usr.usandoSuimen == 1)
				spawn(5)
					usr.inagua = 0
				return 1
			else
				return
		Exit()
			usr.inagua = 0
			return 1
	agua4
		icon = 'agua.dmi'
		icon_state = "agua4"
		density = 1
		Enter()
			if(usr.usandoSuimen == 1)
				spawn(5)
					usr.inagua = 0
				return 1
			else
				return
		Exit()
			usr.inagua = 0
			return 1
	agua5
		icon = 'agua.dmi'
		icon_state = "agua5"
		density = 1
		Enter()
			if(usr.usandoSuimen == 1)
				usr.inagua = 1
				return 1
			else return
		Entered()
			if(usr.usandoSuimen == 1)
				usr.underlays += 'suimen.dmi'
				spawn(5)
					usr.underlays -= 'suimen.dmi'
				return 1
			else
				return
		Exit()
			usr.inagua = 0
			return 1
	agua6
		icon = 'agua.dmi'
		icon_state = "agua6"
		density = 1
		Enter()
			if(usr.usandoSuimen == 1)
				spawn(5)
					usr.inagua = 0
				return 1
			else
				return
		Exit()
			usr.inagua = 0
			return 1
	agua7
		icon = 'agua.dmi'
		icon_state = "agua7"
		density = 1
		Enter()
			if(usr.usandoSuimen == 1)
				spawn(5)
					usr.inagua = 0
				return 1
			else
				return
		Exit()
			usr.inagua = 0
			return 1
	agua8
		icon = 'agua.dmi'
		icon_state = "agua8"
		density = 1
		Enter()
			if(usr.usandoSuimen == 1)
				spawn(5)
					usr.inagua = 0
				return 1
			else
				return
		Exit()
			usr.inagua = 0
			return 1
	agua9
		icon = 'agua.dmi'
		icon_state = "agua9"
		density = 1
		Enter()
			if(usr.usandoSuimen == 1)
				spawn(5)
					usr.inagua = 0
				return 1
			else
				return
		Exit()
			usr.inagua = 0
			return 1
	cachoeira1
		icon = 'cachoeira.dmi'
		icon_state = "cachoeira1"
		density = 0
		Enter()
			usr.inagua2 = 1
			return 1
		Entered()
			if(usr.usandoSuimen == 1)
				return 1
			else
				if(usr.dir != 1)
					return
				if(((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) < 500)
					var/random = rand(1,5)
					if(random == 1)
						return
					else
						usr.Move(locate(usr.x,usr.y-1,usr.z))
				if(((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) < 500)
					var/random = rand(1,4)
					if(random == 1)
						return
					else
						usr.Move(locate(usr.x,usr.y-1,usr.z))
				if(((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) < 550)
					var/random = rand(1,3)
					if(random == 1)
						return
					else
						usr.Move(locate(usr.x,usr.y-1,usr.z))
				else
					var/random = rand(1,3)
					if(random == 1)
						return
					else
						usr.Move(locate(usr.x,usr.y-1,usr.z))
		Exit()
			usr.inagua2 = 0
			return 1
	cachoeira2
		icon = 'cachoeira.dmi'
		icon_state = "cachoeira2"
		density = 0
		Enter()
			usr.inagua2 = 1
			return 1
		Entered()
			if(usr.usandoSuimen == 1)
				return 1
			else
				if(usr.dir != 1)
					return
				if(((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) < 500)
					var/random = rand(1,5)
					if(random == 1)
						return
					else
						usr.Move(locate(usr.x,usr.y-1,usr.z))
				if(((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) < 500)
					var/random = rand(1,4)
					if(random == 1)
						return
					else
						usr.Move(locate(usr.x,usr.y-1,usr.z))
				if(((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) < 550)
					var/random = rand(1,3)
					if(random == 1)
						return
					else
						usr.Move(locate(usr.x,usr.y-1,usr.z))
				else
					var/random = rand(1,3)
					if(random == 1)
						return
					else
						usr.Move(locate(usr.x,usr.y-1,usr.z))
		Exit()
			usr.inagua2 = 0
			return 1
	cachoeira3
		icon = 'cachoeira.dmi'
		icon_state = "cachoeira3"
		density = 0
		Enter()
			usr.inagua2 = 1
			return 1
		Entered()
			if(usr.usandoSuimen == 1)
				return 1
			else
				if(usr.dir != 1)
					return
				if(((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) < 350)
					var/random = rand(1,5)
					if(random == 1)
						return
					else
						usr.Move(locate(usr.x,usr.y-1,usr.z))
				if(((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) < 450)
					var/random = rand(1,4)
					if(random == 1)
						return
					else
						usr.Move(locate(usr.x,usr.y-1,usr.z))
				if(((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) < 500)
					var/random = rand(1,3)
					if(random == 1)
						return
					else
						usr.Move(locate(usr.x,usr.y-1,usr.z))
				else
					var/random = rand(1,3)
					if(random == 1)
						return
					else
						usr.Move(locate(usr.x,usr.y-1,usr.z))
		Exit()
			usr.inagua2 = 0
			return 1
	cachoeira4
		icon = 'cachoeira.dmi'
		icon_state = "cachoeira4"
		density = 0
		Enter()
			usr.inagua2 = 1
			return 1
		Entered()
			if(usr.usandoSuimen == 1)
				return 1
			else
				if(usr.dir != 1)
					return
				if(((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) < 400)
					var/random = rand(1,5)
					if(random == 1)
						return
					else
						usr.Move(locate(usr.x,usr.y-1,usr.z))
				if(((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) < 400)
					var/random = rand(1,4)
					if(random == 1)
						return
					else
						usr.Move(locate(usr.x,usr.y-1,usr.z))
				if(((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) < 550)
					var/random = rand(1,3)
					if(random == 1)
						return
					else
						usr.Move(locate(usr.x,usr.y-1,usr.z))
				else
					var/random = rand(1,3)
					if(random == 1)
						return
					else
						usr.Move(locate(usr.x,usr.y-1,usr.z))
		Exit()
			usr.inagua2 = 0
			return 1
	cachoeira5
		icon = 'cachoeira.dmi'
		icon_state = "cachoeira5"
		density = 0
		Enter()
			usr.inagua2 = 1
			return 1
		Entered()
			if(usr.usandoSuimen == 1)
				return 1
			else
				if(usr.dir != 1)
					return
				if(((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) < 500)
					var/random = rand(1,5)
					if(random == 1)
						return
					else
						usr.Move(locate(usr.x,usr.y-1,usr.z))
				if(((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) < 400)
					var/random = rand(1,4)
					if(random == 1)
						return
					else
						usr.Move(locate(usr.x,usr.y-1,usr.z))
				if(((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) < 550)
					var/random = rand(1,3)
					if(random == 1)
						return
					else
						usr.Move(locate(usr.x,usr.y-1,usr.z))
				else
					var/random = rand(1,3)
					if(random == 1)
						return
					else
						usr.Move(locate(usr.x,usr.y-1,usr.z))
		Exit()
			usr.inagua2 = 0
			return 1
	cachoeira6
		icon = 'cachoeira.dmi'
		icon_state = "cachoeira6"
		density = 0
		Enter()
			usr.inagua2 = 1
			return 1
		Entered()
			if(usr.usandoSuimen == 1)
				return 1
			else
				if(usr.dir != 1)
					return
				if(((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) < 500)
					var/random = rand(1,5)
					if(random == 1)
						return
					else
						usr.Move(locate(usr.x,usr.y-1,usr.z))
				if(((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) < 400)
					var/random = rand(1,4)
					if(random == 1)
						return
					else
						usr.Move(locate(usr.x,usr.y-1,usr.z))
				if(((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) < 450)
					var/random = rand(1,3)
					if(random == 1)
						return
					else
						usr.Move(locate(usr.x,usr.y-1,usr.z))
				else
					var/random = rand(1,3)
					if(random == 1)
						return
					else
						usr.Move(locate(usr.x,usr.y-1,usr.z))
		Exit()
			usr.inagua2 = 0
			return 1
	cachoeira7
		icon = 'cachoeira.dmi'
		icon_state = "cachoeira7"
		density = 0
		Enter()
			usr.inagua2 = 1
			return 1
		Entered()
			if(usr.usandoSuimen == 1)
				return 1
			else
				if(usr.dir != 1)
					return
				if(((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) < 500)
					var/random = rand(1,5)
					if(random == 1)
						return
					else
						usr.Move(locate(usr.x,usr.y-1,usr.z))
				if(((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) < 400)
					var/random = rand(1,4)
					if(random == 1)
						return
					else
						usr.Move(locate(usr.x,usr.y-1,usr.z))
				if(((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) < 550)
					var/random = rand(1,3)
					if(random == 1)
						return
					else
						usr.Move(locate(usr.x,usr.y-1,usr.z))
				else
					var/random = rand(1,3)
					if(random == 1)
						return
					else
						usr.Move(locate(usr.x,usr.y-1,usr.z))
		Exit()
			usr.inagua2 = 0
			return 1
	cachoeira8
		icon = 'cachoeira.dmi'
		icon_state = "cachoeira8"
		density = 0
		Enter()
			usr.inagua2 = 1
			return 1
		Entered()
			if(usr.usandoSuimen == 1)
				return 1
			else
				if(usr.dir != 1)
					return
				if(((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) < 400)
					var/random = rand(1,5)
					if(random == 1)
						return
					else
						usr.Move(locate(usr.x,usr.y-1,usr.z))
				if(((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) < 500)
					var/random = rand(1,4)
					if(random == 1)
						return
					else
						usr.Move(locate(usr.x,usr.y-1,usr.z))
				if(((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) < 550)
					var/random = rand(1,3)
					if(random == 1)
						return
					else
						usr.Move(locate(usr.x,usr.y-1,usr.z))
				else
					var/random = rand(1,3)
					if(random == 1)
						return
					else
						usr.Move(locate(usr.x,usr.y-1,usr.z))
		Exit()
			usr.inagua2 = 0
			return 1
	cachoeira9
		icon = 'cachoeira.dmi'
		icon_state = "cachoeira9"
		density = 0
		Enter()
			usr.inagua2 = 1
			return 1
		Entered()
			if(usr.usandoSuimen == 1)
				return 1
			else
				if(usr.dir != 1)
					return
				if(((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) < 400)
					var/random = rand(1,5)
					if(random == 1)
						return
					else
						usr.Move(locate(usr.x,usr.y-1,usr.z))
				if(((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) < 400)
					var/random = rand(1,4)
					if(random == 1)
						return
					else
						usr.Move(locate(usr.x,usr.y-1,usr.z))
				if(((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) < 550)
					var/random = rand(1,3)
					if(random == 1)
						return
					else
						usr.Move(locate(usr.x,usr.y-1,usr.z))
				else
					var/random = rand(1,3)
					if(random == 1)
						return
					else
						usr.Move(locate(usr.x,usr.y-1,usr.z))
		Exit()
			usr.inagua2 = 0
			return 1
	agua10
		icon = 'agua.dmi'
		icon_state = "agua10"
		density = 1
	agua11
		icon = 'agua.dmi'
		icon_state = "agua11"
		density = 1
	agua12
		icon = 'agua.dmi'
		icon_state = "agua12"
		density = 1
	agua13
		icon = 'agua.dmi'
		icon_state = "agua13"
		density = 1
turf/grama
	grama1
		icon = 'gramaalta.dmi'
		icon_state = "grama1"
		density = 0
	grama2
		icon = 'gramaalta.dmi'
		icon_state = "grama2"
		density = 0
	grama3
		icon = 'gramaalta.dmi'
		icon_state = "grama3"
		density = 0
	grama4
		icon = 'gramaalta.dmi'
		icon_state = "grama4"
		density = 0
	grama5
		icon = 'gramaalta.dmi'
		icon_state = "grama5"
		density = 0
	grama6
		icon = 'gramaalta.dmi'
		icon_state = "grama6"
		density = 0
	grama7
		icon = 'gramaalta.dmi'
		icon_state = "grama7"
		density = 0
	grama8
		icon = 'gramaalta.dmi'
		icon_state = "grama8"
		density = 0
	grama9
		icon = 'gramaalta.dmi'
		icon_state = "grama9"
		density = 0
turf/parede
	parede1
		icon = 'parede.dmi'
		icon_state = "parede1"
		density = 1
	parede2
		icon = 'parede.dmi'
		icon_state = "parede2"
		density = 1
	parede3
		icon = 'parede.dmi'
		icon_state = "parede3"
		density = 0
		layer = MOB_LAYER + 1000
	parede4
		icon = 'parede.dmi'
		icon_state = "parede4"
		density = 0
		layer = MOB_LAYER + 1000
	parede5
		icon = 'parede.dmi'
		icon_state = "parede5"
		density = 1
	parede6
		icon = 'parede.dmi'
		icon_state = "parede6"
		density = 1
	parede7
		icon = 'parede.dmi'
		icon_state = "parede7"
		density = 1
	parede8
		icon = 'parede.dmi'
		icon_state = "parede8"
		density = 1
	parede8xx
		icon = 'parede.dmi'
		icon_state = "parede8xx"
		density = 1
	parede8x
		icon = 'parede.dmi'
		icon_state = "parede8"
		density = 0
		layer = MOB_LAYER + 1000
	parede9
		icon = 'parede.dmi'
		icon_state = "parede9"
		density = 0
	porta
		parede9x
			icon = 'parede.dmi'
			icon_state = "parede9xx"
			density = 1
	parede10
		icon = 'parede.dmi'
		icon_state = "parede10"
		density = 1
	parede11
		icon = 'parede.dmi'
		icon_state = "parede11"
		density = 1
	parede12
		icon = 'parede.dmi'
		icon_state = "parede12"
		density = 0
	parede13
		icon = 'parede.dmi'
		icon_state = "parede13"
		density = 1
	parede14
		icon = 'parede.dmi'
		icon_state = "parede14"
		density = 1
	parede15
		icon = 'parede.dmi'
		icon_state = "parede15"
		density = 0
	porta1
		icon = 'parede.dmi'
		icon_state = "porta1"
		density = 1
	janela1
		icon = 'parede.dmi'
		icon_state = "janela1"
		density = 1
	janelac
		icon = 'turfs.dmi'
		icon_state = "janelac"
		density = 1
turf/arvore1
	arvoreg1
		icon = 'arvoreg.dmi'
		icon_state = "arvore1"
		density = 0
		Enter()
			if(usr.usandoKinibori == 1)
				usr.inarvore = 1
				return 1
				usr.inarvore = 0
			else
				usr.inarvore = 0
		Exit()
			usr.inarvore = 0
			return 1
	arvoreg2
		icon = 'arvoreg.dmi'
		icon_state = "arvore2"
		density = 0
		Enter()
			if(usr.usandoKinibori == 1)
				usr.inarvore = 1
				return 1
				usr.inarvore = 0
			else
				usr.inarvore = 0
		Exit()
			usr.inarvore = 0
			return 1
	arvoreg3
		icon = 'arvoreg.dmi'
		icon_state = "arvore3"
		density = 0
		Enter()
			if(usr.usandoKinibori == 1)
				usr.inarvore = 1
				return 1
				usr.inarvore = 0
			else
				usr.inarvore = 0
		Exit()
			usr.inarvore = 0
			return 1
	arvoreg4
		icon = 'arvoreg.dmi'
		icon_state = "arvore4"
		density = 0
		Enter()
			if(usr.usandoKinibori == 1)
				usr.inarvore = 1
				return 1
				usr.inarvore = 0
			else
				usr.inarvore = 0
		Exit()
			usr.inarvore = 0
			return 1
	arvoreg5
		icon = 'arvoreg.dmi'
		icon_state = "arvore5"
		density = 0
		Enter()
			if(usr.usandoKinibori == 1)
				usr.inarvore = 1
				return 1
				usr.inarvore = 0
			else
				usr.inarvore = 0
		Exit()
			usr.inarvore = 0
			return 1
	arvoreg6
		icon = 'arvoreg.dmi'
		icon_state = "arvore6"
		density = 0
		Enter()
			if(usr.usandoKinibori == 1)
				usr.inarvore = 1
				return 1
				usr.inarvore = 0
			else
				usr.inarvore = 0
		Exit()
			usr.inarvore = 0
			return 1
	arvoreg7
		icon = 'arvoreg.dmi'
		icon_state = "arvore7"
		density = 0
		Enter()
			if(usr.usandoKinibori == 1)
				usr.inarvore = 1
				return 1
				usr.inarvore = 0
			else
				usr.inarvore = 0
		Exit()
			usr.inarvore = 0
			return 1
	arvoreg8
		icon = 'arvoreg.dmi'
		icon_state = "arvore8"
		density = 0
		Enter()
			if(usr.usandoKinibori == 1)
				usr.inarvore = 1
				return 1
				usr.inarvore = 0
			else
				usr.inarvore = 0
		Exit()
			usr.inarvore = 0
			return 1
	arvoreg9
		icon = 'arvoreg.dmi'
		icon_state = "arvore9"
		density = 0
		Enter()
			if(usr.usandoKinibori == 1)
				usr.inarvore = 1
				return 1
				usr.inarvore = 0
			else
				usr.inarvore = 0
		Exit()
			usr.inarvore = 0
			return 1
	arvoreg10
		icon = 'arvoreg.dmi'
		icon_state = "arvore10"
		density = 0
		Enter()
			if(usr.usandoKinibori == 1)
				usr.inarvore = 1
				return 1
				usr.inarvore = 0
			else
				usr.inarvore = 0
		Exit()
			usr.inarvore = 0
			return 1
	arvoreg11
		icon = 'arvoreg.dmi'
		icon_state = "arvore11"
		density = 0
		Enter()
			if(usr.usandoKinibori == 1)
				usr.inarvore = 1
				return 1
				usr.inarvore = 0
			else
				usr.inarvore = 0
		Exit()
			usr.inarvore = 0
			return 1
	arvoreg12
		icon = 'arvoreg.dmi'
		icon_state = "arvore12"
		density = 0
		Enter()
			if(usr.usandoKinibori == 1)
				usr.inarvore = 1
				return 1
				usr.inarvore = 0
			else
				usr.inarvore = 0
		Exit()
			usr.inarvore = 0
			return 1
	arvoreg13
		icon = 'arvoreg.dmi'
		icon_state = "arvore13"
		density = 0
		Enter()
			if(usr.usandoKinibori == 1)
				usr.inarvore = 1
				return 1
				usr.inarvore = 0
			else
				usr.inarvore = 0
		Exit()
			usr.inarvore = 0
			return 1
	arvoreg14
		icon = 'arvoreg.dmi'
		icon_state = "arvore14"
		density = 0
		Enter()
			if(usr.usandoKinibori == 1)
				usr.inarvore = 1
				return 1
				usr.inarvore = 0
			else
				usr.inarvore = 0
		Exit()
			usr.inarvore = 0
			return 1
	arvoreg15
		icon = 'arvoreg.dmi'
		icon_state = "arvore15"
		density = 0
		Enter()
			if(usr.usandoKinibori == 1)
				usr.inarvore = 1
				return 1
				usr.inarvore = 0
			else
				usr.inarvore = 0
		Exit()
			usr.inarvore = 0
			return 1
	arvoreg16
		icon = 'arvoreg.dmi'
		icon_state = "arvore16"
		density = 0
		Enter()
			if(usr.usandoKinibori == 1)
				usr.inarvore = 1
				return 1
				usr.inarvore = 0
			else
				usr.inarvore = 0
		Exit()
			usr.inarvore = 0
			return 1
	arvoreg17
		icon = 'arvoreg.dmi'
		icon_state = "arvore17"
		density = 0
		Enter()
			if(usr.usandoKinibori == 1)
				usr.inarvore = 1
				return 1
				usr.inarvore = 0
			else
				usr.inarvore = 0
		Exit()
			usr.inarvore = 0
			return 1
	arvoreg18
		icon = 'arvoreg.dmi'
		icon_state = "arvore18"
		density = 0
		Enter()
			if(usr.usandoKinibori == 1)
				usr.inarvore = 1
				return 1
				usr.inarvore = 0
			else
				usr.inarvore = 0
		Exit()
			usr.inarvore = 0
			return 1
	arvoreg19
		icon = 'arvoreg.dmi'
		icon_state = "arvore19"
		density = 0
		Enter()
			if(usr.usandoKinibori == 1)
				usr.inarvore = 1
				return 1
				usr.inarvore = 0
			else
				usr.inarvore = 0
		Exit()
			usr.inarvore = 0
			return 1
turf/arvore2
	arvore1
		icon = 'arvore2.dmi'
		icon_state = "arvore1"
		density = 0
		Enter()
			if(usr.usandoKinibori == 1)
				usr.inarvore = 1
				return 1
				usr.inarvore = 0
			else
				usr.inarvore = 0
		Exit()
			usr.inarvore = 0
			return 1
	arvore2
		icon = 'arvore2.dmi'
		icon_state = "arvore2"
		density = 0
		Enter()
			if(usr.usandoKinibori == 1)
				usr.inarvore = 1
				return 1
				usr.inarvore = 0
			else
				usr.inarvore = 0
		Exit()
			usr.inarvore = 0
			return 1
	arvore3
		icon = 'arvore2.dmi'
		icon_state = "arvore3"
		density = 0
		Enter()
			if(usr.usandoKinibori == 1)
				usr.inarvore = 1
				return 1
				usr.inarvore = 0
			else
				usr.inarvore = 0
		Exit()
			usr.inarvore = 0
			return 1
	arvore4
		icon = 'arvore2.dmi'
		icon_state = "arvore4"
		density = 0
		Enter()
			if(usr.usandoKinibori == 1)
				usr.inarvore = 1
				return 1
				usr.inarvore = 0
			else
				usr.inarvore = 0
		Exit()
			usr.inarvore = 0
			return 1
turf/arvore3
	arvore1x
		icon = 'arvore.dmi'
		icon_state = "arvore1"
		density = 0
	arvore2x
		icon = 'arvore.dmi'
		icon_state = "arvore2"
		density = 0
	arvore3x
		icon = 'arvore.dmi'
		icon_state = "arvore3"
		density = 0
	arvore4x
		icon = 'arvore.dmi'
		icon_state = "arvore4"
		density = 0
	arvore5x
		icon = 'arvore.dmi'
		icon_state = "arvore5"
		density = 0
		Enter()
	arvore6x
		icon = 'arvore.dmi'
		icon_state = "arvore6"
		density = 0
	alvo1
		icon = 'arvore.dmi'
		icon_state = "alvo1"
		density = 0
turf/arvore4
	arvore1x
		icon = 'arvore.dmi'
		icon_state = "arvore1"
		density = 1
	arvore2x
		icon = 'arvore.dmi'
		icon_state = "arvore2"
		density = 1
	arvore3x
		icon = 'arvore.dmi'
		icon_state = "arvore3"
		density = 1
	arvore4x
		icon = 'arvore.dmi'
		icon_state = "arvore4"
		density = 1
	arvore5x
		icon = 'arvore.dmi'
		icon_state = "arvore5"
		density = 1
	arvore6x
		icon = 'arvore.dmi'
		icon_state = "arvore6"
		density = 1
	alvo1
		icon = 'arvore.dmi'
		icon_state = "alvo1"
		density = 1
turf/ponte
	ponte1
		icon = 'neve.dmi'
		icon_state = "ponte1"
		density = 1
		layer = MOB_LAYER + 1000
	ponte2
		icon = 'neve.dmi'
		icon_state = "ponte2"
		density = 1
		layer = MOB_LAYER + 1000
	ponte3
		icon = 'neve.dmi'
		icon_state = "ponte3"
		density = 1
		layer = MOB_LAYER + 1000
	ponte4
		icon = 'neve.dmi'
		icon_state = "ponte4"
		density = 0
	ponte5
		icon = 'neve.dmi'
		icon_state = "ponte5"
		density = 0
	ponte6
		icon = 'neve.dmi'
		icon_state = "ponte6"
		density = 0
	ponte7
		icon = 'neve.dmi'
		icon_state = "ponte7"
		density = 1
		layer = MOB_LAYER + 1000
	ponte8
		icon = 'neve.dmi'
		icon_state = "ponte8"
		density = 1
		layer = MOB_LAYER + 1000
	ponte9
		icon = 'neve.dmi'
		icon_state = "ponte9"
		density = 1
		layer = MOB_LAYER + 1000
turf/neve
	neve
		icon = 'neve.dmi'
		icon_state = "neve"
		density = 0
	neve3
		icon = 'neve.dmi'
		icon_state = "neve3"
		density = 0
	neve4
		icon = 'neve.dmi'
		icon_state = "neve4"
		density = 0
	neve5
		icon = 'neve.dmi'
		icon_state = "neve5"
		density = 0
	neve6
		icon = 'neve.dmi'
		icon_state = "neve6"
		density = 0
	neve7
		icon = 'neve.dmi'
		icon_state = "neve7"
		density = 0
	neve2
		icon = 'neve.dmi'
		icon_state = "neve2"
		density = 0
		layer = MOB_LAYER + 1000
	neve2x
		icon = 'neve.dmi'
		icon_state = "neve2"
		density = 1
		layer = MOB_LAYER + 1000
	plantax
		icon = 'neve.dmi'
		icon_state = "planta"
		density = 0
		layer = MOB_LAYER + 1000
	gelo
		icon = 'neve.dmi'
		icon_state = "gelo"
		density = 1
	gelo1
		icon = 'neve.dmi'
		icon_state = "gelo1"
		density = 0
turf/barco
	barco1
		icon = 'turfs.dmi'
		icon_state = "barco1"
		density = 1
	barco2
		icon = 'turfs.dmi'
		icon_state = "barco2"
		density = 1
	barco3
		icon = 'turfs.dmi'
		icon_state = "barco3"
		density = 1
	barco4
		icon = 'turfs.dmi'
		icon_state = "barco4"
		density = 1
	barco5
		icon = 'turfs.dmi'
		icon_state = "barco5"
		density = 1
	barco6
		icon = 'turfs.dmi'
		icon_state = "barco6"
		density = 1
turf/areia
	areia
		icon = 'areia.dmi'
		icon_state = "areia"
		density = 0
	areia2
		icon = 'areia.dmi'
		icon_state = "areia2"
		density = 0
	areia3
		icon = 'areia.dmi'
		icon_state = "areia3"
		density = 0
	caco1
		icon = 'areia.dmi'
		icon_state = "caco1"
		density = 1
	caco2
		icon = 'areia.dmi'
		icon_state = "caco2"
		density = 1
	caco3
		icon = 'areia.dmi'
		icon_state = "caco3"
		density = 1
	caco4
		icon = 'areia.dmi'
		icon_state = "caco4"
		density = 1
	planta1a
		icon = 'areia.dmi'
		icon_state = "planta"
		density = 1
	planta2a
		icon = 'areia.dmi'
		icon_state = "planta2"
		density = 1
turf/KazeKage
	KazeKage1
		icon = 'KazeKage.dmi'
		icon_state = "KazeKage1"
		density = 1
	KazeKage2
		icon = 'KazeKage.dmi'
		icon_state = "KazeKage2"
		density = 1
	KazeKage3
		icon = 'KazeKage.dmi'
		icon_state = "KazeKage3"
		density = 1
	KazeKage4
		icon = 'KazeKage.dmi'
		icon_state = "KazeKage4"
		density = 1
	KazeKage5
		icon = 'KazeKage.dmi'
		icon_state = "KazeKage5"
		density = 1
	KazeKage6
		icon = 'KazeKage.dmi'
		icon_state = "KazeKage6"
		density = 1
	KazeKage7
		icon = 'KazeKage.dmi'
		icon_state = "KazeKage7"
		density = 1
	KazeKage8
		icon = 'KazeKage.dmi'
		icon_state = "KazeKage8"
		density = 1
	KazeKage9
		icon = 'KazeKage.dmi'
		icon_state = "KazeKage9"
		density = 1
	KazeKage10
		icon = 'KazeKage.dmi'
		icon_state = "KazeKage10"
		density = 1
	KazeKage11
		icon = 'KazeKage.dmi'
		icon_state = "KazeKage11"
		density = 1
	KazeKage12
		icon = 'KazeKage.dmi'
		icon_state = "KazeKage12"
		density = 1
	KazeKage13
		icon = 'KazeKage.dmi'
		icon_state = "KazeKage13"
		density = 1
	KazeKage14
		icon = 'KazeKage.dmi'
		icon_state = "KazeKage14"
		density = 1
	KazeKage15
		icon = 'KazeKage.dmi'
		icon_state = "KazeKage15"
		density = 1
	KazeKage16
		icon = 'KazeKage.dmi'
		icon_state = "KazeKage16"
		density = 1
	KazeKage17
		icon = 'KazeKage.dmi'
		icon_state = "KazeKage17"
		density = 1
	KazeKage18
		icon = 'KazeKage.dmi'
		icon_state = "KazeKage18."
		density = 1
	KazeKage19
		icon = 'KazeKage.dmi'
		icon_state = "KazeKage19"
		density = 1
	KazeKage20
		icon = 'KazeKage.dmi'
		icon_state = "KazeKage20"
		density = 1
	KazeKage21
		icon = 'KazeKage.dmi'
		icon_state = "KazeKage21"
		density = 1
	KazeKage22
		icon = 'KazeKage.dmi'
		icon_state = "KazeKage22"
		density = 1
	KazeKage23
		icon = 'KazeKage.dmi'
		icon_state = "KazeKage23"
		density = 1
	KazeKage24
		icon = 'KazeKage.dmi'
		icon_state = "KazeKage24"
		density = 1
	KazeKage25
		icon = 'KazeKage.dmi'
		icon_state = "KazeKage25"
		density = 1
	KazeKage26
		icon = 'KazeKage.dmi'
		icon_state = "KazeKage26"
		density = 1
	KazeKage27
		icon = 'KazeKage.dmi'
		icon_state = "KazeKage27"
		density = 1
turf/density
	density1
		density = 1
	density0
		density = 0
turf
	parede
		paredeatz
			icon = 'turfs.dmi'
			icon_state = "paredeat"
			density = 0
			layer = MOB_LAYER + 1000
			Enter()
				for(var/turf/parede/O in oview(6))
					O.invisibility = 0
					O.density = 0
					O.layer = MOB_LAYER - 100099999999999999999999
					return 1


turf/pantano
	agua1
		icon = 'pantano.dmi'
		icon_state = "agua1"
		density = 1
		Enter()
			if(usr.usandoSuimen == 1)
				spawn(5)
					usr.inagua = 0
				return 1
			else
				return
		Exit()
			usr.inagua = 0
			return 1
	agua2
		icon = 'pantano.dmi'
		icon_state = "agua2"
		density = 1
		Enter()
			if(usr.usandoSuimen == 1)
				spawn(5)
					usr.inagua = 0
				return 1
			else
				return
		Exit()
			usr.inagua = 0
			return 1
	agua3
		icon = 'pantano.dmi'
		icon_state = "agua3"
		density = 1
		Enter()
			if(usr.usandoSuimen == 1)
				spawn(5)
					usr.inagua = 0
				return 1
			else
				return
		Exit()
			usr.inagua = 0
			return 1
	agua4
		icon = 'pantano.dmi'
		icon_state = "agua4"
		density = 1
		Enter()
			if(usr.usandoSuimen == 1)
				spawn(5)
					usr.inagua = 0
				return 1
			else
				return
		Exit()
			usr.inagua = 0
			return 1
	agua5
		icon = 'pantano.dmi'
		icon_state = "agua5"
		density = 0
		Enter()
			usr.inagua = 1
			return 1
		Entered()
			if(usr.usandoSuimen == 1)
				usr.underlays += 'suimen.dmi'
				spawn(5)
					usr.underlays -= 'suimen.dmi'
				return 1
			else
				return
		Exit()
			usr.inagua = 0
			return 1
	agua6
		icon = 'pantano.dmi'
		icon_state = "agua6"
		density = 1
		Enter()
			if(usr.usandoSuimen == 1)
				spawn(5)
					usr.inagua = 0
				return 1
			else
				return
		Exit()
			usr.inagua = 0
			return 1
	agua7
		icon = 'pantano.dmi'
		icon_state = "agua7"
		density = 1
		Enter()
			if(usr.usandoSuimen == 1)
				spawn(5)
					usr.inagua = 0
				return 1
			else
				return
		Exit()
			usr.inagua = 0
			return 1
	agua8
		icon = 'pantano.dmi'
		icon_state = "agua8"
		density = 1
		Enter()
			if(usr.usandoSuimen == 1)
				spawn(5)
					usr.inagua = 0
				return 1
			else
				return
		Exit()
			usr.inagua = 0
			return 1
	agua9
		icon = 'pantano.dmi'
		icon_state = "agua9"
		density = 1
		Enter()
			if(usr.usandoSuimen == 1)
				spawn(5)
					usr.inagua = 0
				return 1
			else
				return
		Exit()
			usr.inagua = 0
			return 1
	agua10
		icon = 'pantano.dmi'
		icon_state = "agua10"
		density = 1
	agua11
		icon = 'pantano.dmi'
		icon_state = "agua11"
		density = 1
	agua12
		icon = 'pantano.dmi'
		icon_state = "agua12"
		density = 1
	agua13
		icon = 'pantano.dmi'
		icon_state = "agua13"
		density = 1


turf/arvoreGIGANTE
	arvoreGIGANTE1
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "1"
		density = 0
		layer = MOB_LAYER + 1000
	arvoreGIGANTE2
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "2"
		density = 0
		layer = MOB_LAYER + 1000
	arvoreGIGANTE3
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "3"
		density = 0
		layer = MOB_LAYER + 1000
	arvoreGIGANTE4
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "4"
		density = 0
		layer = MOB_LAYER + 1000

	arvoreGIGANTE5
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "5"
		density = 0
		layer = MOB_LAYER + 1000

	arvoreGIGANTE6
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "6"
		density = 0
		layer = MOB_LAYER + 1000

	arvoreGIGANTE7
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "7"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE8
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "8"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE9
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "9"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE10
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "10"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE11
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "11"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE12
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "12"
		density = 0
		layer = MOB_LAYER + 1000

	arvoreGIGANTE13
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "13"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE14
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "14"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE15
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "15"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE16
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "16"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE17
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "17"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE18
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "18"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE19
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "19"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE20
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "20"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE21
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "21"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE22
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "22"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE23
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "23"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE24
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "24"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE25
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "25"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE26
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "26"
		density = 0
		layer = MOB_LAYER + 1000

	arvoreGIGANTE27
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "27"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE28
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "28"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE29
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "29"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE30
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "30"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE31
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "31"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE32
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "32"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE33
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "33"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE34
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "34"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE35
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "35"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE36
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "36"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE37
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "37"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE38
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "38"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE39
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "39"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE40
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "40"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE41
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "41"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE42
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "42"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE43
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "43"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE44
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "44"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE45
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "45"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE46
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "46"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE47
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "47"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE48
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "48"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE49
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "49"
		density = 1

	arvoreGIGANTE50
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "50"
		density = 1

	arvoreGIGANTE51
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "51"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE52
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "52"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE53
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "53"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE54
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "54"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE55
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "55"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE56
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "56"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE57
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "57"
		density = 1

	arvoreGIGANTE58
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "58"
		density = 1

	arvoreGIGANTE59
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "59"
		density = 0
		layer = MOB_LAYER + 1000

	arvoreGIGANTE60
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "60"
		density = 0
		layer = MOB_LAYER + 1000

	arvoreGIGANTE61
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "61"
		density = 0
		layer = MOB_LAYER + 1000

	arvoreGIGANTE62
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "62"
		density = 0
		layer = MOB_LAYER + 1000

	arvoreGIGANTE63
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "63"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE64
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "64"
		density = 1

	arvoreGIGANTE65
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "65"
		density = 1

	arvoreGIGANTE66
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "66"
		density = 1

	arvoreGIGANTE67
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "67"
		density = 1

	arvoreGIGANTE68
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "68"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE69
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "69"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE70
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "70"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE71
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "71"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE72
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "72"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE73
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "73"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE74
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "74"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE75
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "75"
		density = 0
		layer = MOB_LAYER + 1000


	arvoreGIGANTE76
		icon = 'arvoreGIGANTE.dmi'
		icon_state = "76"
		density = 0
		layer = MOB_LAYER + 1000


turf/placachunnin
	placachunnin1
		icon = 'placachunnin.dmi'
		icon_state = "1"
		density = 0
		layer = MOB_LAYER + 1000
	placachunnin2
		icon = 'placachunnin.dmi'
		icon_state = "2"
		density = 0
		layer = MOB_LAYER + 1000
	placachunnin3
		icon = 'placachunnin.dmi'
		icon_state = "3"
		density = 0
		layer = MOB_LAYER + 1000
	placachunnin4
		icon = 'placachunnin.dmi'
		icon_state = "4"
		density = 0
		layer = MOB_LAYER + 1000

	placachunnin5
		icon = 'placachunnin.dmi'
		icon_state = "5"
		density = 0
		layer = MOB_LAYER + 1000

	placachunnin5
		icon = 'placachunnin.dmi'
		icon_state = "5"
		density = 0
		layer = MOB_LAYER + 1000

	placachunnin6
		icon = 'placachunnin.dmi'
		icon_state = "6"
		density = 0
		layer = MOB_LAYER + 1000

	placachunnin7
		icon = 'placachunnin.dmi'
		icon_state = "7"
		density = 0
		layer = MOB_LAYER + 1000

	placachunnin8
		icon = 'placachunnin.dmi'
		icon_state = "8"
		density = 0
		layer = MOB_LAYER + 1000

	placachunnin9
		icon = 'placachunnin.dmi'
		icon_state = "9"
		density = 0
		layer = MOB_LAYER + 1000

	placachunnin10
		icon = 'placachunnin.dmi'
		icon_state = "10"
		density = 0
		layer = MOB_LAYER + 1000

	placachunnin11
		icon = 'placachunnin.dmi'
		icon_state = "11"
		density = 0
		layer = MOB_LAYER + 1000

	placachunnin12
		icon = 'placachunnin.dmi'
		icon_state = "12"
		density = 0
		layer = MOB_LAYER + 1000

	placachunnin13
		icon = 'placachunnin.dmi'
		icon_state = "13"
		density = 0
		layer = MOB_LAYER + 1000

	placachunnin14
		icon = 'placachunnin.dmi'
		icon_state = "14"
		density = 0
		layer = MOB_LAYER + 1000

	placachunnin15
		icon = 'placachunnin.dmi'
		icon_state = "15"
		density = 0
		layer = MOB_LAYER + 1000

	placachunnin16
		icon = 'placachunnin.dmi'
		icon_state = "16"
		density = 0
		layer = MOB_LAYER + 1000

	placachunnin17
		icon = 'placachunnin.dmi'
		icon_state = "17"
		density = 0
		layer = MOB_LAYER + 1000

	placachunnin18
		icon = 'placachunnin.dmi'
		icon_state = "18"
		density = 0
		layer = MOB_LAYER + 1000

	placachunnin19
		icon = 'placachunnin.dmi'
		icon_state = "19"
		density = 0
		layer = MOB_LAYER + 1000

	placachunnin20
		icon = 'placachunnin.dmi'
		icon_state = "20"
		density = 0
		layer = MOB_LAYER + 1000

	placachunnin21
		icon = 'placachunnin.dmi'
		icon_state = "21"
		density = 0
		layer = MOB_LAYER + 1000

	placachunnin22
		icon = 'placachunnin.dmi'
		icon_state = "22"
		density = 0
		layer = MOB_LAYER + 1000

	placachunnin23
		icon = 'placachunnin.dmi'
		icon_state = "23"
		density = 0
		layer = MOB_LAYER + 1000

	placachunnin24
		icon = 'placachunnin.dmi'
		icon_state = "24"
		density = 0
		layer = MOB_LAYER + 1000

	placachunnin25
		icon = 'placachunnin.dmi'
		icon_state = "25"
		density = 0
		layer = MOB_LAYER + 1000

	placachunnin26
		icon = 'placachunnin.dmi'
		icon_state = "26"
		density = 0
		layer = MOB_LAYER + 1000

	placachunnin27
		icon = 'placachunnin.dmi'
		icon_state = "27"
		density = 0
		layer = MOB_LAYER + 1000

	placachunnin28
		icon = 'placachunnin.dmi'
		icon_state = "28"
		density = 0
		layer = MOB_LAYER + 1000

	placachunnin29
		icon = 'placachunnin.dmi'
		icon_state = "29"
		density = 0
		layer = MOB_LAYER + 1000

	placachunnin30
		icon = 'placachunnin.dmi'
		icon_state = "30"
		density = 0
		layer = MOB_LAYER + 1000

	placachunnin31
		icon = 'placachunnin.dmi'
		icon_state = "31"
		density = 0
		layer = MOB_LAYER + 1000

	placachunnin32
		icon = 'placachunnin.dmi'
		icon_state = "32"
		density = 0
		layer = MOB_LAYER + 1000

	placachunnin33
		icon = 'placachunnin.dmi'
		icon_state = "33"
		density = 0
		layer = MOB_LAYER + 1000

	placachunnin34
		icon = 'placachunnin.dmi'
		icon_state = "34"
		density = 0
		layer = MOB_LAYER + 1000

	placachunnin35
		icon = 'placachunnin.dmi'
		icon_state = "35"
		density = 0
		layer = MOB_LAYER + 1000

	placachunnin36
		icon = 'placachunnin.dmi'
		icon_state = "36"
		density = 0
		layer = MOB_LAYER + 1000

	placachunnin37
		icon = 'placachunnin.dmi'
		icon_state = "37"
		density = 0
		layer = MOB_LAYER + 1000

	placachunnin38
		icon = 'placachunnin.dmi'
		icon_state = "38"
		density = 0
		layer = MOB_LAYER + 1000

	placachunnin39
		icon = 'placachunnin.dmi'
		icon_state = "39"
		density = 0
		layer = MOB_LAYER + 1000

	placachunnin40
		icon = 'placachunnin.dmi'
		icon_state = "40"
		density = 0
		layer = MOB_LAYER + 1000


turf/nevoa
	arvorenevoa1
		icon = 'arvorenevoa.dmi'
		icon_state = "1"
		density = 0
		layer = MOB_LAYER + 1000
	arvorenevoa2
		icon = 'arvorenevoa.dmi'
		icon_state = "2"
		density = 0
		layer = MOB_LAYER + 1000
	arvorenevoa3
		icon = 'arvorenevoa.dmi'
		icon_state = "3"
		density = 0
		layer = MOB_LAYER + 1000
	arvorenevoa4
		icon = 'arvorenevoa.dmi'
		icon_state = "4"
		density = 0
		layer = MOB_LAYER + 1000

	arvorenevoa5
		icon = 'arvorenevoa.dmi'
		icon_state = "5"
		density = 0
		layer = MOB_LAYER + 1000

	arvorenevoa5
		icon = 'arvorenevoa.dmi'
		icon_state = "5"
		density = 0
		layer = MOB_LAYER + 1000

	arvorenevoa6
		icon = 'arvorenevoa.dmi'
		icon_state = "6"
		density = 0
		layer = MOB_LAYER + 1000

	arvorenevoa7
		icon = 'arvorenevoa.dmi'
		icon_state = "7"
		density = 0
		layer = MOB_LAYER + 1000

	arvorenevoa8
		icon = 'arvorenevoa.dmi'
		icon_state = "8"
		density = 0
		layer = MOB_LAYER + 1000

	arvorenevoa9
		icon = 'arvorenevoa.dmi'
		icon_state = "9"
		density = 0
		layer = MOB_LAYER + 1000

	arvorenevoa10
		icon = 'arvorenevoa.dmi'
		icon_state = "10"
		density = 0
		layer = MOB_LAYER + 1000

	arvorenevoa11
		icon = 'arvorenevoa.dmi'
		icon_state = "11"
		density = 0
		layer = MOB_LAYER + 1000

	arvorenevoa12
		icon = 'arvorenevoa.dmi'
		icon_state = "12"
		density = 0
		layer = MOB_LAYER + 1000

	arvorenevoa13
		icon = 'arvorenevoa.dmi'
		icon_state = "13"
		density = 0
		layer = MOB_LAYER + 1000

	arvorenevoa14
		icon = 'arvorenevoa.dmi'
		icon_state = "14"
		density = 0
		layer = MOB_LAYER + 1000

	arvorenevoa15
		icon = 'arvorenevoa.dmi'
		icon_state = "15"
		density = 0
		layer = MOB_LAYER + 1000

	arvorenevoa16
		icon = 'arvorenevoa.dmi'
		icon_state = "16"
		density = 1
		layer = MOB_LAYER + 1000

	arvorenevoa17
		icon = 'arvorenevoa.dmi'
		icon_state = "17"
		density = 1
		layer = MOB_LAYER + 1000

	arvorenevoa18
		icon = 'arvorenevoa.dmi'
		icon_state = "18"
		density = 0
		layer = MOB_LAYER + 1000

	montanhanevoa19
		icon = 'arvorenevoa.dmi'
		icon_state = "19"
		density = 1

	montanhanevoa20
		icon = 'arvorenevoa.dmi'
		icon_state = "20"
		density = 1
	montanhanevoa21
		icon = 'arvorenevoa.dmi'
		icon_state = "21"
		density = 1

	montanhanevoa22
		icon = 'arvorenevoa.dmi'
		icon_state = "22"
		density = 1
	montanhanevoa30
		icon = 'arvorenevoa.dmi'
		icon_state = "30"
		density = 1

	montanhanevoa31
		icon = 'arvorenevoa.dmi'
		icon_state = "31"
		density = 1
	montanhanevoa32
		icon = 'arvorenevoa.dmi'
		icon_state = "32"
		density = 1

	montanhanevoa33
		icon = 'arvorenevoa.dmi'
		icon_state = "33"
		density = 1

	montanhanevoa23
		icon = 'arvorenevoa.dmi'
		icon_state = "23"
		density = 1

	montanhanevoa24
		icon = 'arvorenevoa.dmi'
		icon_state = "24"
		density = 0

	montanhanevoa25
		icon = 'arvorenevoa.dmi'
		icon_state = "25"
		density = 0

	montanhanevoa26
		icon = 'arvorenevoa.dmi'
		icon_state = "26"
		density = 0

	montanhanevoa27
		icon = 'arvorenevoa.dmi'
		icon_state = "27"
		density = 0

	montanhanevoa28
		icon = 'arvorenevoa.dmi'
		icon_state = "28"
		density = 0

	montanhanevoa29
		icon = 'arvorenevoa.dmi'
		icon_state = "29"
		density = 0
	TELHADOPARABUG
		icon = 'telhado.dmi'
		icon_state = "telhado9"
		density = 1
mob/removerbug
	telhado92
		icon = 'telhado.dmi'
		icon_state = "telhado9"
		density = 0
		invisibility = 1
		layer = MOB_LAYER + 10000