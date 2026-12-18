mob
	LOJAS
		Yaroshabi
			name = "Yaroshabi"
			icon = 'Mestres.dmi'
			icon_state = "Ropa"
			DblClick()
				set src in oview(3)
				switch(input("Olá! O que você deseja comprar?", "Vendedor",text) in list ("Camisa azul","Blusa Azul","Blusa Preta","Blusa Vermelha","Calca Azul","Calca Preta","Calca Vermelha","Calca Verde","Gi Marrom","Gi Verde","Gi Verde Escuro","Gi Rosa","Gi Holy Horders","Gi Cinza","Gi Fire Dragons","Gi Stylo Branco","Gi Stylo Preto","Nada"))
					if("Camisa azul")
						if(usr.dinheiro <= 15)
							usr << "<b>Você precisa 15 de dinheiro!"
						if(usr.dinheiro > 14)
							usr.dinheiro -= 15
							usr << "<b>Você comprou Camisa Azul!"
							usr.contents += new /obj/itens/bluegi
					if("Blusa Azul")
						if(usr.dinheiro <= 10)
							usr << "<b>Você precisa 10 de dinheiro!"
						if(usr.dinheiro > 9)
							usr.dinheiro -= 10
							usr << "<b>Você comprou Blusa Azul!"
							usr.contents += new /obj/itens/BlusaA
					if("Blusa Preta")
						if(usr.dinheiro <= 12)
							usr << "<b>Você precisa 12 de dinheiro!"
						if(usr.dinheiro > 11)
							usr.dinheiro -= 12
							usr << "<b>Você comprou Blusa Preta!"
							usr.contents += new /obj/itens/BlusaP
					if("Blusa Vermelha")
						if(usr.dinheiro <= 20)
							usr << "<b>Você precisa 20 de dinheiro!"
						if(usr.dinheiro > 19)
							usr.dinheiro -= 20
							usr << "<b>Você comprou Blusa Vermelha!"
							usr.contents += new /obj/itens/BlusaV
					if("Calca Azul")
						if(usr.dinheiro <= 10)
							usr << "<b>Você precisa 10 de dinheiro!"
						if(usr.dinheiro >= 9)
							usr.dinheiro -= 10
							usr << "<b>Você comprou Calca Azul!"
							usr.contents += new /obj/itens/CalcaA
					if("Calca Preta")
						if(usr.dinheiro <= 10)
							usr << "<b>Você precisa 10 de dinheiro!"
						if(usr.dinheiro >= 9)
							usr.dinheiro -= 10
							usr << "<b>Você comprou Calca Preta!"
							usr.contents += new /obj/itens/CalcaP
					if("Calca Vermelha")
						if(usr.dinheiro <= 10)
							usr << "<b>Você precisa 10 de dinheiro!"
						if(usr.dinheiro >= 9)
							usr.dinheiro -= 10
							usr << "<b>Você comprou Calca Vermelha!"
							usr.contents += new /obj/itens/CalcaV
					if("Calca Verde")
						if(usr.dinheiro <= 10)
							usr << "<b>Você precisa 10 de dinheiro!"
						if(usr.dinheiro >= 10)
							usr.dinheiro -= 9
							usr << "<b>Você comprou Calca Vermelha!"
							usr.contents += new /obj/itens/CalcaVe
					if("Gi Marrom")
						if(usr.dinheiro <= 20)
							usr << "<b>Você precisa 20 de dinheiro!"
						if(usr.dinheiro >= 19)
							usr.dinheiro -= 20
							usr << "<b>Você comprou Gi Marrom!"
							usr.contents += new /obj/itens/GiMarrom
					if("Gi Verde")
						if(usr.dinheiro <= 25)
							usr << "<b>Você precisa 25 de dinheiro!"
						if(usr.dinheiro >= 24)
							usr.dinheiro -= 25
							usr << "<b>Você comprou Gi Verde!"
							usr.contents += new /obj/itens/GiVerde
					if("Gi Verde Escuro")
						if(usr.dinheiro <= 25)
							usr << "<b>Você precisa 25 de dinheiro!"
						if(usr.dinheiro >= 24)
							usr.dinheiro -= 25
							usr << "<b>Você comprou Gi Verde Escuro!"
							usr.contents += new /obj/itens/GiVerdee
					if("Gi Rosa")
						if(usr.dinheiro <= 25)
							usr << "<b>Você precisa 25 de dinheiro!"
						if(usr.dinheiro >= 24)
							usr.dinheiro -= 25
							usr << "<b>Você comprou Gi Rosa!"
							usr.contents += new /obj/itens/GiRosa
					if("Gi Cinza")
						if(usr.dinheiro <= 25)
							usr << "<b>Você precisa 25 de dinheiro!"
						if(usr.dinheiro >= 25)
							usr.dinheiro -= 25
							usr << "<b>Você comprou Gi Cinza!"
							usr.contents += new /obj/itens/GiCinza
					if("Gi Holy Horders")
						if(usr.dinheiro <= 50)
							usr << "<b>Você precisa 50 de dinheiro!"
						if(usr.dinheiro >= 49)
							usr.dinheiro -= 50
							usr << "<b>Você comprou Gi Holy Horders!"
							usr.contents += new /obj/itens/HO
					if("Gi Fire Dragons")
						if(usr.dinheiro <= 25)
							usr << "<b>Você precisa 25 de dinheiro!"
						if(usr.dinheiro >= 24)
							usr.dinheiro -= 25
							usr << "<b>Você comprou Gi Fire Dragons!"
							usr.contents += new /obj/itens/FD
					if("Gi Stylo Preto")
						if(usr.dinheiro <= 500)
							usr << "<b>Você precisa 500 de dinheiro!"
						if(usr.dinheiro >= 499)
							usr.dinheiro -= 500
							usr << "<b>Você comprou Gi Stylo Preto!"
							usr.contents += new /obj/itens/Ginovopreto
					if("Gi Stylo Branco")
						if(usr.dinheiro <= 500)
							usr << "<b>Você precisa 500 de dinheiro!"
						if(usr.dinheiro >= 499)
							usr.dinheiro -= 500
							usr << "<b>Você comprou Gi Stylo Branco!"
							usr.contents += new /obj/itens/Ginovobranco
					if("Nada")
						return