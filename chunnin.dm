mob
	LOJAS
		PegarPergaminho
			name = "Pergaminhos"
			icon = 'Mestres.dmi'
			icon_state = "suna6"
			npc = 1
			DblClick()
				set src in oview(2)
				switch(input("Olá! O que você deseja comprar?", "Vendedor",text) in list ("Pergaminho do Katon Housenka No Jutsu","Pergaminho do Doton Doryu Dango No Jutsu","Pergaminho do Suimen Hokou no gyou","Pergaminho do Kinibori","Pergaminho do Konoha Shuriken No Jutsu","Nada"))
					if("Pergaminho do Katon Housenka No Jutsu")
						if(usr.dinheiro < 100)
							usr << "<b>Você precisa 100 de yens!"
						if(usr.dinheiro > 99)
							usr.dinheiro -= 100
							var/c = new/obj/itens/Pergaminho4
							usr.contents += c
							usr << "<b>Você comprou uma Pergaminho do Katon Housenka No Jutsu!"
					if("Pergaminho do Doton Doryu Dango No Jutsu")
						if(usr.dinheiro < 100)
							usr << "<b>Você precisa 100 de yens!"
						if(usr.dinheiro > 99)
							usr.dinheiro -=100
							var/c = new/obj/itens/Pergaminho5
							usr.contents += c
							usr << "<b>Você comprou uma Pergaminho do Doton Doryu Dango No Jutsu!"
					if("Pergaminho do Suimen Hokou no gyou")
						if(usr.dinheiro < 100)
							usr << "<b>Você precisa 100 de yens!"
						if(usr.dinheiro > 99)
							usr.dinheiro -= 100
							var/c = new/obj/itens/Pergaminho6
							usr.contents += c
							usr << "<b>Você comprou uma Pergaminho do Suimen No Jutsu!"
					if("Kinibori")
						if(usr.dinheiro < 100)
							usr << "<b>Você precisa 100 de yens!"
						if(usr.dinheiro > 99)
							usr.dinheiro -= 100
							var/c = new/obj/itens/Pergaminho7
							usr.contents += c
							usr << "<b>Você comprou uma Pergaminho do Kinibori!"
					if("Pergaminho do Konoha Shuriken No Jutsu")
						if(usr.dinheiro < 100)
							usr << "<b>Você precisa 100 de yens!"
						if(usr.dinheiro > 99)
							usr.dinheiro -= 100
							var/c = new/obj/itens/Pergaminho9
							usr.contents += c
							usr << "<b>Você comprou uma Pergaminho do Konoha Shuriken No Jutsu!"
					if("Nada")
						return
var
	comecouCS = 0
	CS2rolanu = 0
	podeprova = 0
mob/CS
	verb
		ComecarCS()
			set name = "Comecar CS"
			set category = "CS"
			podeprova = 0
			comecouCS = 1
			world << "O Chunnin Shiken vai começar em 10 minutos! Se você deseja participar dirija-se para a sala do Chunnin Shiken e aguarde até o começo da Primeira Etapa!"
			sleep(10*60*5)
			world << "O Chunnin Shiken vai começar em 5 minutos!"
			sleep(10*60*4)
			world << "O Chunnin Shiken vai começar em 1 minuto!"
			usr.loc = locate(4,421,2)
			usr.client.eye = usr.loc
			usr << "Monitore os participantes."
			sleep(600)
			world << "O Chunnin Shiken começou! Participantes podem começar a prova!"
			podeprova = 1
			comecouCS = 0
mob/CS
	verb
		ComecarCS2()
			set name = "Comecar 2 Etapa"
			set category = "CS"
			podeprova = 0
			comecouCS = 0
			CS2rolanu = 1
			usr.loc = locate(763,727,2)
			usr.client.eye = usr.loc
			for(var/mob/personagens/M in world)
				if(M.passou == 1)
					var/perga = rand(1,2)
					M.perga1 = 0
					M.perga2 = 0
					M.move = 1
					M.client.eye = M.loc
					M.passou = 0
					if(perga == 1)
						M << "Começou a segunda etapa do CS! Você recebeu o Pergaminho do Céu. Você terá 15 minutos para matar alguém e conseguir o Pergaminho da Terra, lembre-se: NÃO LEIA O PERGAMINHO!"
						M.contents += new /obj/chunnin/PergaminhodoCeu
						M.perga1 = 1
					if(perga == 2)
						M << "Começou a segunda etapa do CS! Você recebeu o Pergaminho da Terra. Você terá 15 minutos para matar alguém e conseguir o Pergaminho do Céu, lembre-se: NÃO LEIA O PERGAMINHO!"
						M.contents += new /obj/chunnin/PergaminhodaTerra
						M.perga2 = 1
mob/CS
	verb
		FinalizarCS2()
			set name = "Finalizar 2 Etapa"
			set category = "CS"
			CS2rolanu = 0
			for(var/obj/chunnin/O in world)
				del(O)
			for(var/mob/personagens/M in world)
				if(M.z == 3)
					M << "Acabou a segunda etapa do CS! Sinto mas você não conseguiu seu objetivo, tente no próximo."
					M.perga1 = 0
					M.perga2 = 0
					for(var/obj/chunnin/O in M.contents)
						del(O)
					if(M.ninja == "Akatsuki")
						M.loc = locate(23,535,2)
						M.client.eye = M.loc
					if(M.vila == "Suna")
						M.loc = locate(112,189,1)
						M.client.eye = M.loc
					if(M.vila == "Nevoa")
						M.loc = locate(868,83,1)
						M.client.eye = M.loc
					else
						M.loc = locate(455,661,1)
						M.client.eye = M.loc