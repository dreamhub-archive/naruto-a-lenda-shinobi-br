#include "F_Color_Code.dm"
#include "mapa.dmp"
obj/corpele
	normal
		icon = 'male3.dmi'
		icon_state = ""
		density = 1
		Click()
			if(usr.corpoc == 1)
				return
			usr.corpoc = 1
			usr.loc = locate(30,10,2)
			usr.Move(locate(usr.x,usr.y,usr.z))
			usr.client.eye = locate(usr.x,usr.y,usr.z)
	feminino
		icon = 'female.dmi'
		icon_state = ""
		density = 1
		Click()
			if(usr.corpoc == 1)
				return
			usr.icon = 'female.dmi'
			usr.corpoc = 1
			usr.loc = locate(30,10,2)
			usr.Move(locate(usr.x,usr.y,usr.z))
			usr.client.eye = locate(usr.x,usr.y,usr.z)
obj/vila
	Konoha
		icon = 'Vilas.dmi'
		icon_state = "Konoha"
		density = 1
		Click()
			if(usr.vila != null)
				return
			usr.vila = "Konoha"
			usr.icon = 'male3.dmi'
			switch(input("Você quer um clan?", "Criação de Personagem", text) in list ("Nara", "Hyuuga", "Uchiha", "Akimichi", "Aburame", "Inuzuka", "Uzumaki", "Senju", "Sem-Clan"))
				if("Akimichi")
					usr.clan = "Akimichi"
					usr.cabelo = "#000000"
					usr << "<p><tt><font color=red><b>Seu clan é [usr.clan]!</b></font></tt></p>"
					world << "<font color=blue>Saudações para <font color=red>[usr.client]<font color=blue> que criou o char <font color=red>[usr.name]<font color=blue> e escolheu o clan <font color=red> [usr.clan]!!</font>"
					usr.ControlePontos = rand(25,45)
					usr.ForcaPontos = rand(35,55)
					usr.VelocidadePontos = rand(1,10)
					usr.InteligenciaPontos = rand(20,40)
					usr.ChakraPontos = rand(20,40)
					usr.FolegoPontos = rand(20,40)
					usr.VelocidadePontosS = usr.VelocidadePontos
					usr.ForcaPontosS = usr.ForcaPontos
					usr.InteligenciaPontosS = usr.InteligenciaPontos
					usr.FolegoPontosS = usr.FolegoPontos
					usr.ControlePontosS = usr.ControlePontos
					usr.ChakraPontosS = usr.ChakraPontos
					var/mob/itenr = new/obj/itens/Akimichi(locate(0,0,0))
					itenr.Move(usr)
					usr.loc = locate(50,10,2)
					usr.Move(locate(usr.x,usr.y,usr.z))
					usr.client.eye = locate(usr.x,usr.y,usr.z)
					usr.invisibility = 0
					usr.sclan = 2
				if("Uzumaki")
					usr.clan = "Uzumaki"
					usr.cabelo = "#000000"
					usr << "<p><tt><font color=red><b>Seu clan é [usr.clan]!</b></font></tt></p>"
					world << "<font color=blue>Saudações para <font color=red>[usr.client]<font color=blue> que criou o char <font color=red>[usr.name]<font color=blue> e escolheu o clan <font color=red> [usr.clan]!!</font>"
					usr.ControlePontos = rand(25,45)
					usr.ForcaPontos = rand(35,55)
					usr.VelocidadePontos = rand(1,10)
					usr.InteligenciaPontos = rand(20,40)
					usr.ChakraPontos = rand(20,40)
					usr.FolegoPontos = rand(20,40)
					usr.VelocidadePontosS = usr.VelocidadePontos
					usr.ForcaPontosS = usr.ForcaPontos
					usr.InteligenciaPontosS = usr.InteligenciaPontos
					usr.FolegoPontosS = usr.FolegoPontos
					usr.ControlePontosS = usr.ControlePontos
					usr.ChakraPontosS = usr.ChakraPontos
					usr.loc = locate(50,10,2)
					usr.Move(locate(usr.x,usr.y,usr.z))
					usr.client.eye = locate(usr.x,usr.y,usr.z)
					var/mob/itenr = new/obj/itens/Uzumaki(locate(0,0,0))
					itenr.Move(usr)
					usr.invisibility = 0
					usr.sclan = 2
				if("Senju")
					usr.clan = "Senju"
					usr.cabelo = "#000000"
					usr << "<p><tt><font color=red><b>Seu clan é [usr.clan]!</b></font></tt></p>"
					world << "<font color=blue>Saudações para <font color=red>[usr.client]<font color=blue> que criou o char <font color=red>[usr.name]<font color=blue> e escolheu o clan <font color=red> [usr.clan]!!</font>"
					usr.ControlePontos = rand(25,45)
					usr.ForcaPontos = rand(35,55)
					usr.VelocidadePontos = rand(1,10)
					usr.InteligenciaPontos = rand(20,40)
					usr.ChakraPontos = rand(20,40)
					usr.FolegoPontos = rand(20,40)
					usr.VelocidadePontosS = usr.VelocidadePontos
					usr.ForcaPontosS = usr.ForcaPontos
					usr.InteligenciaPontosS = usr.InteligenciaPontos
					usr.FolegoPontosS = usr.FolegoPontos
					usr.ControlePontosS = usr.ControlePontos
					usr.ChakraPontosS = usr.ChakraPontos
					usr.loc = locate(50,10,2)
					usr.Move(locate(usr.x,usr.y,usr.z))
					usr.client.eye = locate(usr.x,usr.y,usr.z)
					usr.invisibility = 0
					usr.sclan = 2
				if("Nara")
					usr.clan = "Nara"
					usr.cabelo = "#000000"
					usr << "<p><tt><font color=red><b>Seu clan é [usr.clan]!</b></font></tt></p>"
					world << "<font color=blue>Saudações para <font color=red>[usr.client]<font color=blue> que criou o char <font color=red>[usr.name]<font color=blue> e escolheu o clan <font color=red> [usr.clan]!!</font>"
					usr.ControlePontos = rand(25,45)
					usr.ForcaPontos = rand(35,55)
					usr.VelocidadePontos = rand(1,10)
					usr.InteligenciaPontos = rand(20,40)
					usr.ChakraPontos = rand(20,40)
					usr.FolegoPontos = rand(20,40)
					usr.VelocidadePontosS = usr.VelocidadePontos
					usr.ForcaPontosS = usr.ForcaPontos
					usr.InteligenciaPontosS = usr.InteligenciaPontos
					usr.FolegoPontosS = usr.FolegoPontos
					usr.ControlePontosS = usr.ControlePontos
					usr.ChakraPontosS = usr.ChakraPontos
					var/mob/itenr = new/obj/itens/Nara(locate(0,0,0))
					itenr.Move(usr)
					usr.loc = locate(50,10,2)
					usr.Move(locate(usr.x,usr.y,usr.z))
					usr.client.eye = locate(usr.x,usr.y,usr.z)
					usr.invisibility = 0
					usr.sclan = 2
				if("Hyuuga")
					usr.clan = "Hyuuga"
					usr.cabelo = "#000000"
					usr << "<p><tt><font color=red><b>Seu clan é [usr.clan]!</b></font></tt></p>"
					world << "<font color=blue>Saudações para <font color=red>[usr.client]<font color=blue> que criou o char <font color=red>[usr.name]<font color=blue> e escolheu o clan <font color=red> [usr.clan]!!</font>"
					usr.ControlePontos = rand(25,45)
					usr.ForcaPontos = rand(35,55)
					usr.VelocidadePontos = rand(1,10)
					usr.InteligenciaPontos = rand(20,40)
					usr.ChakraPontos = rand(20,40)
					usr.FolegoPontos = rand(20,40)
					usr.VelocidadePontosS = usr.VelocidadePontos
					usr.ForcaPontosS = usr.ForcaPontos
					usr.InteligenciaPontosS = usr.InteligenciaPontos
					usr.FolegoPontosS = usr.FolegoPontos
					usr.ControlePontosS = usr.ControlePontos
					usr.ChakraPontosS = usr.ChakraPontos
					var/mob/itenr = new/obj/itens/Hyuuga(locate(0,0,0))
					itenr.Move(usr)
					usr.loc = locate(50,10,2)
					usr.Move(locate(usr.x,usr.y,usr.z))
					usr.client.eye = locate(usr.x,usr.y,usr.z)
					usr.invisibility = 0
					usr.sclan = 2
				if("Uchiha")
					usr.clan = "Uchiha"
					usr.cabelo = "#000000"
					usr << "<p><tt><font color=red><b>Seu clan é [usr.clan]!</b></font></tt></p>"
					world << "<font color=blue>Saudações para <font color=red>[usr.client]<font color=blue> que criou o char <font color=red>[usr.name]<font color=blue> e escolheu o clan <font color=red> [usr.clan]!!</font>"
					usr.ControlePontos = rand(25,45)
					usr.ForcaPontos = rand(35,55)
					usr.VelocidadePontos = rand(1,10)
					usr.InteligenciaPontos = rand(20,40)
					usr.ChakraPontos = rand(20,40)
					usr.FolegoPontos = rand(20,40)
					usr.VelocidadePontosS = usr.VelocidadePontos
					usr.ForcaPontosS = usr.ForcaPontos
					usr.InteligenciaPontosS = usr.InteligenciaPontos
					usr.FolegoPontosS = usr.FolegoPontos
					usr.ControlePontosS = usr.ControlePontos
					usr.ChakraPontosS = usr.ChakraPontos
					var/mob/itenr = new/obj/itens/Uchiha(locate(0,0,0))
					itenr.Move(usr)
					usr.loc = locate(50,10,2)
					usr.Move(locate(usr.x,usr.y,usr.z))
					usr.client.eye = locate(usr.x,usr.y,usr.z)
					usr.invisibility = 0
					usr.sclan = 2
				if("Aburame")
					usr.clan = "Aburame"
					usr.cabelo = "#000000"
					usr << "<p><tt><font color=red><b>Seu clan é [usr.clan]!</b></font></tt></p>"
					world << "<font color=blue>Saudações para <font color=red>[usr.client]<font color=blue> que criou o char <font color=red>[usr.name]<font color=blue> e escolheu o clan <font color=red> [usr.clan]!!</font>"
					usr.ControlePontos = rand(25,45)
					usr.ForcaPontos = rand(35,55)
					usr.VelocidadePontos = rand(1,10)
					usr.InteligenciaPontos = rand(20,40)
					usr.ChakraPontos = rand(20,40)
					usr.FolegoPontos = rand(20,40)
					usr.VelocidadePontosS = usr.VelocidadePontos
					usr.ForcaPontosS = usr.ForcaPontos
					usr.InteligenciaPontosS = usr.InteligenciaPontos
					usr.FolegoPontosS = usr.FolegoPontos
					usr.ControlePontosS = usr.ControlePontos
					usr.ChakraPontosS = usr.ChakraPontos
					var/mob/itenr = new/obj/itens/Aburame(locate(0,0,0))
					itenr.Move(usr)
					var/mob/itenr2 = new/obj/itens/Aburame2(locate(0,0,0))
					itenr2.Move(usr)
					usr.loc = locate(50,10,2)
					usr.Move(locate(usr.x,usr.y,usr.z))
					usr.client.eye = locate(usr.x,usr.y,usr.z)
					usr.invisibility = 0
					usr.sclan = 2
				if("Sem-Clan")
					usr.ControlePontos = rand(30,60)
					usr.ForcaPontos = rand(30,50)
					usr.VelocidadePontos = rand(20,30)
					usr.InteligenciaPontos = rand(30,40)
					usr.ChakraPontos = rand(20,50)
					usr.FolegoPontos = rand(20,50)
					usr.VelocidadePontosS = usr.VelocidadePontos
					usr.ForcaPontosS = usr.ForcaPontos
					usr.InteligenciaPontosS = usr.InteligenciaPontos
					usr.FolegoPontosS = usr.FolegoPontos
					usr.ControlePontosS = usr.ControlePontos
					usr.ChakraPontosS = usr.ChakraPontos
					usr.clan = "Sem-Clan"
					usr.loc = locate(50,10,2)
					usr.Move(locate(usr.x,usr.y,usr.z))
					usr.client.eye = locate(usr.x,usr.y,usr.z)
					usr.sclan = 1
					usr.icon = 'male3.dmi'
					usr.move = 1
					usr.invisibility = 0
					switch(input("Você deseja ser de qual estilo de luta?", "Criação de Personagem", text) in list ("Taijutsu", "Medicina"))
						if("Taijutsu")
							usr.sclan = 0
							usr.clan = "Tai"
							world << "<font color=blue>Saudações para <font color=red>[usr.client]<font color=blue> que criou o char <font color=red>[usr.name]<font color=blue> e escolheu o clan <font color=red> [usr.clan]!!</font>"
							var/mob/itenr = new/obj/itens/Taijutsu(locate(0,0,0))
							itenr.Move(usr)
						if("Medicina")
							usr.sclan = 1
							usr.clan = "Medico"
							world << "<font color=blue>Saudações para <font color=red>[usr.client]<font color=blue> que criou o char <font color=red>[usr.name]<font color=blue> e escolheu o clan <font color=red> [usr.clan]!!</font>"
							var/mob/itenr = new/obj/itens/Medico(locate(0,0,0))
							itenr.Move(usr)

				if("Inuzuka")
					usr.sclan = 2
					usr.clan = "Inuzuka"
					usr.cabelo = "#000000"
					usr << "<p><tt><font color=red><b>Seu clan é [usr.clan]!</b></font></tt></p>"
					world << "<font color=blue>Saudações para <font color=red>[usr.client]<font color=blue> que criou o char <font color=red>[usr.name]<font color=blue> e escolheu o clan <font color=red> [usr.clan]!!</font>"
					usr.ControlePontos = rand(25,45)
					usr.ForcaPontos = rand(35,55)
					usr.VelocidadePontos = rand(1,10)
					usr.InteligenciaPontos = rand(20,40)
					usr.ChakraPontos = rand(20,40)
					usr.FolegoPontos = rand(20,40)
					usr.VelocidadePontosS = usr.VelocidadePontos
					usr.ForcaPontosS = usr.ForcaPontos
					usr.InteligenciaPontosS = usr.InteligenciaPontos
					usr.FolegoPontosS = usr.FolegoPontos
					usr.ControlePontosS = usr.ControlePontos
					usr.ChakraPontosS = usr.ChakraPontos
					var/mob/itenr = new/obj/itens/Inuzuka(locate(0,0,0))
					itenr.Move(usr)
					usr.loc = locate(50,10,2)
					usr.Move(locate(usr.x,usr.y,usr.z))
					usr.invisibility = 0
					usr.client.eye = locate(usr.x,usr.y,usr.z)
					var/nomec = input(usr, "Qual o nome do seu Cão?", "Criação de Personagem", "") as null|text
					var/mob/t = new/mob/inuzuka/cachorro(locate(usr.x-1,usr.y-1,usr.z))
					usr.nomec = nomec
					t.dono = usr.name
					t.name = nomec
					usr.verbs += /mob/inuzuka/verb/Atacar
					usr.verbs += /mob/inuzuka/verb/Pegar
					usr.verbs += /mob/inuzuka/verb/Caminhar
					usr.verbs += /mob/inuzuka/verb/Seguir
					usr.verbs += /mob/inuzuka/verb/Farejar
				else
					return
	Suna
		icon = 'Vilas.dmi'
		icon_state = "Suna"
		density = 1
		Click()
			if(usr.vila != null)
				return
			usr.vila = "Suna"
			usr.icon = 'malesuna.dmi'
			switch(input("Qual estilo de luta você deseja?", "Criação de Personagem", text) in list ("Sabaku", "Vento", "Akasuna"))
				if("Sabaku")
					usr.loc = locate(50,10,2)
					usr.Move(locate(usr.x,usr.y,usr.z))
					usr.client.eye = locate(usr.x,usr.y,usr.z)
					usr.clan = "Sabaku"
					usr.clans = "Sabaku"
					world << "<font color=blue>Saudações para <font color=red>[usr.client]<font color=blue> que criou o char <font color=red>[usr.name]<font color=blue> e escolheu o clan <font color=red> [usr.clan]!!</font>"
					var/mob/itenr = new/obj/itens/Areia(locate(0,0,0))
					itenr.Move(usr)
					usr.ControlePontos = rand(30,50)
					usr.ForcaPontos = rand(30,40)
					usr.VelocidadePontos = rand(15,20)
					usr.InteligenciaPontos = rand(30,40)
					usr.ChakraPontos = rand(20,50)
					usr.FolegoPontos = rand(20,50)
					usr.move = 1
					usr.invisibility = 0
					usr.sclan = 2
				if("Vento")
					usr.loc = locate(50,10,2)
					usr.Move(locate(usr.x,usr.y,usr.z))
					usr.client.eye = locate(usr.x,usr.y,usr.z)
					usr.clan = "Vento"
					usr.clans = "Vento"
					world << "<font color=blue>Saudações para <font color=red>[usr.client]<font color=blue> que criou o char <font color=red>[usr.name]<font color=blue> e escolheu o clan <font color=red> [usr.clan]!!</font>"
					var/mob/itenr = new/obj/itens/Vento(locate(0,0,0))
					itenr.Move(usr)
					usr.ControlePontos = rand(20,40)
					usr.ForcaPontos = rand(20,40)
					usr.VelocidadePontos = rand(10,25)
					usr.InteligenciaPontos = rand(20,40)
					usr.ChakraPontos = rand(20,60)
					usr.FolegoPontos = rand(30,60)
					usr.move = 1
					usr.invisibility = 0
					usr.sclan = 2
				if("Akasuna")
					usr.loc = locate(50,10,2)
					usr.Move(locate(usr.x,usr.y,usr.z))
					usr.client.eye = locate(usr.x,usr.y,usr.z)
					usr.clan = "Akasuna"
					usr.move = 1
					usr.invisibility = 0
					usr.clans = "Akasuna"
					world << "<font color=blue>Saudações para <font color=red>[usr.client]<font color=blue> que criou o char <font color=red>[usr.name]<font color=blue> e escolheu o clan <font color=red> [usr.clan]!!</font>"
					var/mob/itenr = new/obj/itens/Marionete(locate(0,0,0))
					itenr.Move(usr)
					usr.ControlePontos = rand(30,55)
					usr.ForcaPontos = rand(20,40)
					usr.VelocidadePontos = rand(10,25)
					usr.InteligenciaPontos = rand(20,50)
					usr.ChakraPontos = rand(20,60)
					usr.FolegoPontos = rand(20,60)
					usr.sclan = 2
			usr.VelocidadePontosS = usr.VelocidadePontos
			usr.ForcaPontosS = usr.ForcaPontos
			usr.InteligenciaPontosS = usr.InteligenciaPontos
			usr.FolegoPontosS = usr.FolegoPontos
			usr.ControlePontosS = usr.ControlePontos
			usr.ChakraPontosS = usr.ChakraPontos
			usr.move = 1
			return
obj/cabelos
	raspado
		icon = 'turfs.dmi'
		icon_state = "paredeb2"
		density = 1
		Click()
			if(usr.cabeloc == 1)
				return
			usr.cabeloc = 1
			usr.hair = "raspado"
			usr.bsh = ""
			usr.invisibility = 0
			usr.over()
			usr.Move(locate(usr.x,usr.y,usr.z))
			usr.client.eye = locate(usr.x,usr.y,usr.z)
			if(usr.vila == "Suna")
				usr.loc = locate(112,189,1)
				usr.Move(locate(usr.x,usr.y,usr.z))
				usr.client.eye = usr.loc
				//usr.Autosave()
				return
			if(usr.vila == "Nevoa")
				usr.loc = locate(868,83,1)
				usr.Move(locate(usr.x,usr.y,usr.z))
				usr.client.eye = usr.loc
				//usr.Autosave()
				return
			else
				usr.loc = locate(455,661,1)
				usr.Move(locate(usr.x,usr.y,usr.z))
				usr.client.eye = usr.loc
				//usr.Autosave()
				return
	pequeno
		icon = 'hair_black_short.dmi'
		icon_state = ""
		density = 1
		Click()
			if(usr.cabeloc == 1)
				return
			usr.cabeloc = 1
			usr.hair = "short"
			usr.bsh = 'hair_black_short.dmi'
			usr.invisibility = 0
			F_Color_Selector = new
			usr.cabelo = F_Color_Selector.Get_Color(usr, cabelo)
			if(!usr.cabelo)
				usr.cabelo = "#000000"
			usr.over()
			if(usr.cabeloc == 0)
				return
			if(usr.vila == "Suna")
				usr.loc = locate(112,189,1)
				usr.Move(locate(usr.x,usr.y,usr.z))
				usr.client.eye = usr.loc
				//usr.Autosave()
				return
			if(usr.vila == "Nevoa")
				usr.loc = locate(868,83,1)
				usr.Move(locate(usr.x,usr.y,usr.z))
				usr.client.eye = usr.loc
				//usr.Autosave()
				return
			else
				usr.loc = locate(455,661,1)
				usr.Move(locate(usr.x,usr.y,usr.z))
				usr.client.eye = usr.loc
				//usr.Autosave()
				return
	espetado
		icon = 'hair_black_spikey.dmi'
		icon_state = ""
		density = 1
		Click()
			if(usr.cabeloc == 1)
				return
			usr.cabeloc = 1
			usr.hair = "spikey"
			usr.bsh = 'hair_black_spikey.dmi'
			usr.invisibility = 0
			F_Color_Selector = new
			usr.cabelo = F_Color_Selector.Get_Color(usr, cabelo)
			if(!usr.cabelo)
				usr.cabelo = "#000000"
			usr.over()
			if(usr.cabeloc == 0)
				return
			if(usr.vila == "Suna")
				usr.loc = locate(112,189,1)
				usr.Move(locate(usr.x,usr.y,usr.z))
				usr.client.eye = usr.loc
				//usr.Autosave()
				return
			if(usr.vila == "Nevoa")
				usr.loc = locate(868,83,1)
				usr.Move(locate(usr.x,usr.y,usr.z))
				usr.client.eye = usr.loc
				//usr.Autosave()
				return
			else
				usr.loc = locate(455,661,1)
				usr.Move(locate(usr.x,usr.y,usr.z))
				usr.client.eye = usr.loc
				//usr.Autosave()
				return
	longo
		icon = 'hair_black_Long.dmi'
		icon_state = ""
		density = 1
		Click()
			if(usr.cabeloc == 1)
				return
			usr.cabeloc = 1
			usr.hair = "longo"
			usr.bsh = 'hair_black_Long.dmi'
			usr.invisibility = 0
			F_Color_Selector = new
			usr.cabelo = F_Color_Selector.Get_Color(usr, cabelo)
			if(!usr.cabelo)
				usr.cabelo = "#000000"
			usr.over()
			if(usr.cabeloc == 0)
				return
			if(usr.vila == "Suna")
				usr.loc = locate(112,189,1)
				usr.Move(locate(usr.x,usr.y,usr.z))
				usr.client.eye = usr.loc
				//usr.Autosave()
				return
			if(usr.vila == "Nevoa")
				usr.loc = locate(868,83,1)
				usr.Move(locate(usr.x,usr.y,usr.z))
				usr.client.eye = usr.loc
				//usr.Autosave()
				return
			else
				usr.loc = locate(455,661,1)
				usr.Move(locate(usr.x,usr.y,usr.z))
				usr.client.eye = usr.loc
				//usr.Autosave()
				return
	medio
		icon = 'hair_black_Longs.dmi'
		icon_state = ""
		density = 1
		Click()
			if(usr.cabeloc == 1)
				return
			usr.cabeloc = 1
			usr.hair = "medio"
			usr.bsh = 'hair_black_Longs.dmi'
			usr.invisibility = 0
			F_Color_Selector = new
			usr.cabelo = F_Color_Selector.Get_Color(usr, cabelo)
			if(!usr.cabelo)
				usr.cabelo = "#000000"
			usr.over()
			if(usr.cabeloc == 0)
				return
			if(usr.vila == "Suna")
				usr.loc = locate(112,189,1)
				usr.Move(locate(usr.x,usr.y,usr.z))
				usr.client.eye = usr.loc
				//usr.Autosave()
				return
			if(usr.vila == "Nevoa")
				usr.loc = locate(868,83,1)
				usr.Move(locate(usr.x,usr.y,usr.z))
				usr.client.eye = usr.loc
				//usr.Autosave()
				return
			else
				usr.loc = locate(455,661,1)
				usr.Move(locate(usr.x,usr.y,usr.z))
				usr.client.eye = usr.loc
				//usr.Autosave()
				return
	longob
		icon = 'cabelo_pretol.dmi'
		icon_state = ""
		density = 1
		Click()
			if(usr.cabeloc == 1)
				return
			usr.cabeloc = 1
			usr.hair = "longo preto"
			usr.bsh = 'cabelo_pretol.dmi'
			usr.invisibility = 0
			F_Color_Selector = new
			usr.cabelo = F_Color_Selector.Get_Color(usr, cabelo)
			if(!usr.cabelo)
				usr.cabelo = "#000000"
			usr.over()
			if(usr.cabeloc == 0)
				return
			if(usr.vila == "Suna")
				usr.loc = locate(112,189,1)
				usr.Move(locate(usr.x,usr.y,usr.z))
				usr.client.eye = usr.loc
				//usr.Autosave()
				return
			if(usr.vila == "Nevoa")
				usr.loc = locate(868,83,1)
				usr.Move(locate(usr.x,usr.y,usr.z))
				usr.client.eye = usr.loc
				//usr.Autosave()
				return
			else
				usr.loc = locate(455,661,1)
				usr.Move(locate(usr.x,usr.y,usr.z))
				usr.client.eye = usr.loc
				//usr.Autosave()
				return
	grande
		icon = 'hair_show.dmi'
		icon_state = ""
		density = 1
		Click()
			if(usr.cabeloc == 1)
				return
			usr.cabeloc = 1
			usr.hair = "show"
			usr.bsh = 'hair_show.dmi'
			usr.invisibility = 0
			F_Color_Selector = new
			usr.cabelo = F_Color_Selector.Get_Color(usr, cabelo)
			if(!usr.cabelo)
				usr.cabelo = "#000000"
			usr.over()
			if(usr.cabeloc == 0)
				return
			if(usr.vila == "Suna")
				usr.loc = locate(112,189,1)
				usr.Move(locate(usr.x,usr.y,usr.z))
				usr.client.eye = usr.loc
				//usr.Autosave()
				return
			if(usr.vila == "Nevoa")
				usr.loc = locate(868,83,1)
				usr.Move(locate(usr.x,usr.y,usr.z))
				usr.client.eye = usr.loc
				//usr.Autosave()
				return
			else
				usr.loc = locate(455,661,1)
				usr.Move(locate(usr.x,usr.y,usr.z))
				usr.client.eye = usr.loc
				//usr.Autosave()
				return
	uchiha
		icon = 'cabelo_uchiha.dmi'
		icon_state = ""
		density = 1
		Click()
			if(usr.cabeloc == 1)
				return
			usr.cabeloc = 1
			usr.hair = "uchiha"
			usr.bsh = 'cabelo_nara.dmi'
			usr.invisibility = 0
			F_Color_Selector = new
			usr.cabelo = F_Color_Selector.Get_Color(usr, cabelo)
			if(!usr.cabelo)
				usr.cabelo = "#000000"
			usr.over()
			if(usr.cabeloc == 0)
				return
			if(usr.vila == "Suna")
				usr.loc = locate(112,189,1)
				usr.Move(locate(usr.x,usr.y,usr.z))
				usr.client.eye = usr.loc
				//usr.Autosave()
				return
			if(usr.vila == "Nevoa")
				usr.loc = locate(868,83,1)
				usr.Move(locate(usr.x,usr.y,usr.z))
				usr.client.eye = usr.loc
				//usr.Autosave()
				return
			else
				usr.loc = locate(455,661,1)
				usr.Move(locate(usr.x,usr.y,usr.z))
				usr.client.eye = usr.loc
				//usr.Autosave()
				return
	nara
		icon = 'cabelo_nara.dmi'
		icon_state = ""
		density = 1
		Click()
			if(usr.cabeloc == 1)
				return
			usr.cabeloc = 1
			usr.hair = "nara"
			usr.bsh = 'cabelo_nara.dmi'
			usr.invisibility = 0
			F_Color_Selector = new
			usr.cabelo = F_Color_Selector.Get_Color(usr, cabelo)
			if(!usr.cabelo)
				usr.cabelo = "#000000"
			usr.over()
			if(usr.cabeloc == 0)
				return
			if(usr.vila == "Suna")
				usr.loc = locate(112,189,1)
				usr.Move(locate(usr.x,usr.y,usr.z))
				usr.client.eye = usr.loc
				//usr.Autosave()
				return
			if(usr.vila == "Nevoa")
				usr.loc = locate(868,83,1)
				usr.Move(locate(usr.x,usr.y,usr.z))
				usr.client.eye = usr.loc
				//usr.Autosave()
				return
			else
				usr.loc = locate(455,661,1)
				usr.Move(locate(usr.x,usr.y,usr.z))
				usr.client.eye = usr.loc
				//usr.Autosave()
				return
	playboy
		icon = 'Playboy.dmi'
		icon_state = ""
		density = 1
		Click()
			if(usr.cabeloc == 1)
				return
			usr.cabeloc = 1
			usr.hair = "Playboy"
			usr.bsh = 'Playboy.dmi'
			usr.invisibility = 0
			F_Color_Selector = new
			usr.cabelo = F_Color_Selector.Get_Color(usr, cabelo)
			if(!usr.cabelo)
				usr.cabelo = "#000000"
			usr.over()
			if(usr.cabeloc == 0)
				return
			if(usr.vila == "Suna")
				usr.loc = locate(112,189,1)
				usr.Move(locate(usr.x,usr.y,usr.z))
				usr.client.eye = usr.loc
				//usr.Autosave()
				return
			if(usr.vila == "Nevoa")
				usr.loc = locate(868,83,1)
				usr.Move(locate(usr.x,usr.y,usr.z))
				usr.client.eye = usr.loc
				//usr.Autosave()
				return
			else
				usr.loc = locate(455,661,1)
				usr.Move(locate(usr.x,usr.y,usr.z))
				usr.client.eye = usr.loc
				//usr.Autosave()
				return
	Naruto
		icon = 'cabelo_naruto.dmi'
		icon_state = ""
		density = 1
		Click()
			if(usr.cabeloc == 1)
				return
			usr.cabeloc = 1
			usr.hair = "Naruto"
			usr.bsh = 'cabelo_naruto.dmi'
			usr.invisibility = 0
			F_Color_Selector = new
			usr.cabelo = F_Color_Selector.Get_Color(usr, cabelo)
			if(!usr.cabelo)
				usr.cabelo = "#000000"
			usr.over()
			if(usr.cabeloc == 0)
				return
			if(usr.vila == "Suna")
				usr.loc = locate(112,189,1)
				usr.Move(locate(usr.x,usr.y,usr.z))
				usr.client.eye = usr.loc
				//usr.Autosave()
				return
			if(usr.vila == "Nevoa")
				usr.loc = locate(868,83,1)
				usr.Move(locate(usr.x,usr.y,usr.z))
				usr.client.eye = usr.loc
				//usr.Autosave()
				return
			else
				usr.loc = locate(455,661,1)
				usr.Move(locate(usr.x,usr.y,usr.z))
				usr.client.eye = usr.loc
				//usr.Autosave()
				return
	Kakashi
		icon = 'cabelo_kakashi.dmi'
		icon_state = ""
		density = 1
		Click()
			if(usr.cabeloc == 1)
				return
			usr.cabeloc = 1
			usr.hair = "Kakashi"
			usr.bsh = 'cabelo_kakashi.dmi'
			usr.invisibility = 0
			usr.over()
			if(usr.cabeloc == 0)
				return
			if(usr.vila == "Suna")
				usr.loc = locate(112,189,1)
				usr.Move(locate(usr.x,usr.y,usr.z))
				usr.client.eye = usr.loc
				//usr.Autosave()
				return
			if(usr.vila == "Nevoa")
				usr.loc = locate(868,83,1)
				usr.Move(locate(usr.x,usr.y,usr.z))
				usr.client.eye = usr.loc
				//usr.Autosave()
				return
			else
				usr.loc = locate(455,661,1)
				usr.Move(locate(usr.x,usr.y,usr.z))
				usr.client.eye = usr.loc
				//usr.Autosave()
				return

obj
	proc
		over()
			if(usr.hair == "short")
				usr.overlays += 'hair_black_short.dmi'
				return
			if(usr.hair == "spikey")
				usr.overlays += 'hair_black_spikey.dmi'
				return
			if(usr.hair == "longo")
				usr.overlays += 'hair_black_long.dmi'
				return
			if(usr.hair == "medio")
				usr.overlays += 'hair_black_longs.dmi'
				return
			if(usr.hair == "longo preto")
				usr.overlays += 'cabelo_pretol.dmi'
				return
			if(usr.hair == "show")
				usr.overlays += 'hair_show.dmi'
				return
			if(usr.hair == "uchiha")
				usr.overlays += 'cabelo_uchiha.dmi'
				return
			if(usr.hair == "nara")
				usr.overlays += 'cabelo_nara.dmi'
				return
			if(usr.hair == "Naruto")
				usr.overlays += 'cabelo_naruto.dmi'
				return
			if(usr.hair == "Playboy")
				usr.overlays += 'Playboy.dmi'
				return
			if(usr.hair == "Kakashi")
				usr.overlays += 'cabelo_kakashi.dmi'
				return
			else
				return
			return





