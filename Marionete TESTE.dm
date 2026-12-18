mob/var/marionete_ativada = 0
mob/var/envenenado = 0
mob/var
	temEscaravelho
	temPuppet
	temMumia
	temHumana

mob/NPCClan
	Kansumi
		name = "Kansumi"
		icon = 'Mestres.dmi'
		icon_state = "Marionete"
		DblClick()
			set src in oview(2)
			if(usr.clans != "Akasuna")
				return
			var/Ninjustu = ((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos))
			if(usr.temEscaravelho == 0)
				if(Ninjustu < 150)
					usr << "Você é fraco!"
					return
				usr.temEscaravelho = 1
				usr.verbs += /mob/marionete/Escaravelho/verb/Ativar_Marionete
				usr.verbs += /mob/marionete/Escaravelho/verb/Desativar_Marionete
				usr << "Você agora tem a marionete Escaravelho!"
				return
			if(usr.temPuppet == 0)
				if(Ninjustu < 250)
					usr << "Você é fraco!"
					return
				usr.temPuppet = 1
				usr.verbs += /mob/marionete/Puppet/verb/Ativar_Marionete
				usr.verbs += /mob/marionete/Puppet/verb/Desativar_Marionete
				usr << "Você agora tem a marionete Puppet!"
				return
			if(usr.temMumia == 0)
				if(Ninjustu < 250)
					usr << "Você é fraco!"
					return
				usr.temMumia = 1
				usr.verbs += /mob/marionete/Mumia/verb/Ativar_Marionete
				usr.verbs += /mob/marionete/Mumia/verb/Desativar_Marionete
				usr << "Você agora tem a marionete Mumia!"
				return
			if(usr.temHumana == 0)
				if(Ninjustu < 300)
					usr << "Você é fraco!"
					return
				usr.temHumana = 1
				usr.verbs += /mob/marionete/Humana/verb/Ativar_Marionete
				usr.verbs += /mob/marionete/Humana/verb/Desativar_Marionete
				usr << "Você agora tem a marionete Humana!"
				return

mob/marionete
	Escaravelho
		name = "Escaravelho"
		icon = 'escaravelho.dmi'
		density = 1


mob/marionete/Escaravelho
	verb
		Ativar_Marionete()
			set category = "Marionete"
			set name = "Ativar Escaravelho"

			if(usr.marionete_ativada == 1)
				usr << "Voce já esta controlando a marionete"
				return

			if(usr.marionete_ativada == 0)
				src.overlays += usr.overlays
				usr.marionete_ativada = 1
				usr.verbs += /mob/marionetee/verb/Atacar1
				usr.verbs += /mob/marionetee/verb/Atacar2
				usr.verbs += /mob/marionetee/verb/Atacar3
				var/mob/t = new /mob/marionete/Escaravelho(locate(usr.x,usr.y,usr.z))
				t.donoo = usr



	verb
		Desativar_Marionete()
			set category = "Marionete"
			set name = "Desativar Escaravelho"

			if(usr.marionete_ativada == 0)
				usr << "Sua marionete ja esta desativada"
				return

			if(usr.marionete_ativada == 1)
				for(var/mob/marionete/Escaravelho/M in world)
					if(M.donoo == usr)
						usr.marionete_ativada = 0
						del(M)
						usr.verbs -= /mob/marionetee/verb/Atacar1
						usr.verbs -= /mob/marionetee/verb/Atacar2
						usr.verbs -= /mob/marionetee/verb/Atacar3



mob/marionetee
	verb/Atacar1()
		set category = "Marionete"
		set name="Atacar com Agulha"
		if(usr.stamina <= 5)
			usr << "Você está sem energia!"
			return
		if(usr.chakra <= 3)
			usr << "Você está sem chakra!"
			return
		if(usr.ko == 1)
			usr << "Você está agonizado!"
			return
		for(var/mob/marionete/Escaravelho/T in world)
			if(T.donoo == usr)
				for(var/mob/personagens/M in oview(1,T))
					if(M == usr)
						return
					if(T.dir == 1 && M.y == T.y+1 && M.x == T.x)
						if(M.ko == 1)
							return
						usr.stamina -= rand(1,5)

						usr.chakra -= rand(1,3)

						flick("sparfury",T)
						var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)/10)
						var/dano1 = (ataque * 4)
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
						usr.stamina -= rand(1,5)

						usr.chakra -= rand(1,3)

						flick("sparfury",T)
						var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)/10)
						var/dano1 = (ataque * 4)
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
						usr.stamina -= rand(1,5)

						usr.chakra -= rand(1,3)

						flick("sparfury",T)
						var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)/10)
						var/dano1 = (ataque * 4)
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
						usr.stamina -= rand(1,5)

						usr.chakra -= rand(1,3)

						flick("sparfury",T)
						var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)/10)
						var/dano1 = (ataque * 4)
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
	verb/Atacar2()
		set category = "Marionete"
		set name="Atacar"
		for(var/mob/marionete/Escaravelho/T in world)
			if(T.donoo == usr)
				for(var/mob/personagens/M in oview(1,T))
					if(M == usr)
						return
					if(T.dir == 1 && M.y == T.y+1 && M.x == T.x)
						if(M.ko == 1)
							return
						usr.stamina -= rand(1,5)

						usr.chakra -= rand(1,3)

						flick("sparpunch",T)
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
						usr.stamina -= rand(1,5)

						usr.chakra -= rand(1,3)

						flick("sparpunch",T)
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
						usr.stamina -= rand(1,5)

						usr.chakra -= rand(1,3)

						flick("sparpunch",T)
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
						usr.stamina -= rand(1,5)

						usr.chakra -= rand(1,3)

						flick("sparpunch",T)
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
	verb/Atacar3()
		set category = "Marionete"
		set name="Soltar Bomba De Fumaça Venenosa"
		usr.stamina -= rand(1,25)

		usr.chakra -= rand(1,30)

		for(var/mob/marionete/Escaravelho/T in world)
			if(T.donoo == usr)
				flick("veneno",T)
				for(var/mob/personagens/M in oview(2))
					var/danoso = rand(1,40)
					M.hp -= danoso

					s_damage(M,danoso,"black")
					M.chakra -= rand(1,50)

					M.KO()


mob/marionete
	PuppetSpike
		name = "Puppet Spike"
		icon = 'puppet-spike.dmi'
		icon_state = ""
		density = 1

mob/marionete/Puppet
	verb
		Ativar_Marionete()
			set category = "Marionete"
			set name = "Ativar Puppet Spike"

			if(usr.marionete_ativada == 1)
				usr << "Voce já esta controlando a marionete"
				return

			if(usr.marionete_ativada == 0)
				src.overlays += usr.overlays
				usr.marionete_ativada = 1
				usr.verbs += /mob/marionetee3/verb/Atacar1
				usr.verbs += /mob/marionetee3/verb/Atacar2
				var/mob/t = new /mob/marionete/PuppetSpike(locate(usr.x,usr.y,usr.z))
				t.donoo = usr



	verb
		Desativar_Marionete()
			set category = "Marionete"
			set name = "Desativar Puppet Spike"

			if(usr.marionete_ativada == 0)
				usr << "Sua marionete ja esta desativada"
				return

			if(usr.marionete_ativada == 1)
				for(var/mob/marionete/PuppetSpike/M in world)
					if(M.donoo == usr)
						usr.marionete_ativada = 0
						del(M)
						usr.verbs -= /mob/marionetee3/verb/Atacar1
						usr.verbs -= /mob/marionetee3/verb/Atacar2
obj/marionete
	overlayp
		icon = 'puppet-spike.dmi'
		icon_state = "hold_seguro"
	overlayp1
		icon = 'puppet-spike.dmi'
		icon_state = "attack_alvo"
	overlayp2
		icon = 'puppet-spike.dmi'
		icon_state = "hold_segurando"
mob/marionetee3
	verb/Atacar1()
		set category = "Marionete"
		set name="Soltar Fogo"
		for(var/mob/marionete/PuppetSpike/T in world)
			if(T.donoo == usr)
				flick("fire",T)
				for(var/mob/personagens/M in oview(2))
					if(T.dir == 1 && M.y == T.y+1 && M.x == T.x)
						var/danoso = rand(1,20)
						M.hp -= danoso

						s_damage(M,danoso,"black")
					if(T.dir == 2 && M.y == T.y-1 && M.x == T.x)
						var/danoso = rand(1,20)
						M.hp -= danoso

						s_damage(M,danoso,"black")
					if(T.dir == 4 && M.y == T.y && M.x == T.x+1)
						var/danoso = rand(1,20)
						M.hp -= danoso

						s_damage(M,danoso,"black")
					if(T.dir == 8 && M.y == T.y && M.x == T.x-1)
						var/danoso = rand(1,20)
						M.hp -= danoso

						s_damage(M,danoso,"black")

	verb/Atacar2()
		set category = "Marionete"
		set name="Prender"
		for(var/mob/marionete/PuppetSpike/T in world)
			if(T.donoo == usr)
				var/list/menu = new()
				var/list/niguem = "Niguem"
				for(var/mob/personagens/M in oview(9,T))
					menu += M
					menu += niguem
				var/mob/A = input("Quem você deseja prender?", "Marionete") in menu
				if(A == niguem)
					..()
				else
					A.move = 0
					T.move = 0
					flick("hold_final",T)
					sleep(3)
					T.icon_state = "hold"
					var/a = new /obj/marionete/overlayp
					var/b = new /obj/marionete/overlayp1
					var/c = new /obj/marionete/overlayp2
					A.overlays += b
					sleep(3)
					A.overlays -= b
					A.overlays += c
					sleep(3)
					A.overlays -= c
					sleep(3)
					A.overlays += a
					sleep(150)
					A.move = 1
					T.move = 1
					A.overlays -= a
	verb/Atacar3()
		set category = "Marionete"
		set name="Auto Se Destruir"
		usr.marionete_ativada = 0
		for(var/mob/marionete/PuppetSpike/T in world)
			if(T.donoo == usr)
				flick("selfdestruction",T)
				for(var/mob/personagens/M in oview(2))
					var/danoso = rand(1,20)
					M.hp -= danoso

					s_damage(M,danoso,"black")
				for(var/mob/personagens/M in oview(1))
					var/danoso = rand(1,40)
					M.hp -= danoso

					s_damage(M,danoso,"black")
mob/marionete
	Humana
		name = "Marionete Humana"
		icon = 'marionete_humana.dmi'
		density = 1


mob/marionete/Humana
	verb
		Ativar_Marionete()
			set category = "Marionete"
			set name = "Ativar Humana"

			if(usr.marionete_ativada == 1)
				usr << "Voce já esta controlando a marionete"
				return

			if(usr.marionete_ativada == 0)
				src.overlays += usr.overlays
				usr.marionete_ativada = 1
				usr.verbs += /mob/marioneteee/verb/Atacar1
				var/mob/t = new /mob/marionete/Humana(locate(usr.x,usr.y,usr.z))
				t.donoo = usr



	verb
		Desativar_Marionete()
			set category = "Marionete"
			set name = "Desativar Humana"

			if(usr.marionete_ativada == 0)
				usr << "Sua marionete ja esta desativada"
				return

			if(usr.marionete_ativada == 1)
				for(var/mob/marionete/Humana/M in world)
					if(M.donoo == usr)
						usr.marionete_ativada = 0
						del(M)
						usr.verbs -= /mob/marioneteee/verb/Atacar1



mob/marioneteee
	verb/Atacar1()
		set category = "Marionete"
		set name="Atacar Humana"
		for(var/mob/marionete/Humana/T in world)
			if(T.donoo == usr)
				for(var/mob/personagens/M in oview(1,T))
					if(M == usr)
						return
					if(T.dir == 1 && M.y == T.y+1 && M.x == T.x)
						if(M.ko == 1)
							return
						flick("sparfury",T)
						var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)/10)
						var/dano1 = (ataque * 6)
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
						var/dano1 = (ataque * 6)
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
						var/dano1 = (ataque * 6)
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
						var/dano1 = (ataque * 6)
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
mob/marionete
	Mumia
		name = "Mumia"
		icon = 'mumia.dmi'
		icon_state = ""
		density = 1

mob/marionete/Mumia
	verb
		Ativar_Marionete()
			set category = "Marionete"
			set name = "Ativar Mumia"

			if(usr.marionete_ativada == 1)
				usr << "Voce já esta controlando a marionete"
				return

			if(usr.marionete_ativada == 0)
				src.overlays += usr.overlays
				usr.marionete_ativada = 1
				usr.verbs += /mob/marionetee5/verb/Atacar1
				usr.verbs += /mob/marionetee5/verb/Atacar2
				var/mob/t = new /mob/marionete/Mumia(locate(usr.x,usr.y,usr.z))
				t.donoo = usr



	verb
		Desativar_Marionete()
			set category = "Marionete"
			set name = "Desativar Mumia"

			if(usr.marionete_ativada == 0)
				usr << "Sua marionete ja esta desativada"
				return

			if(usr.marionete_ativada == 1)
				for(var/mob/marionete/Mumia/M in world)
					if(M.donoo == usr)
						usr.marionete_ativada = 0
						del(M)
						usr.verbs -= /mob/marionetee5/verb/Atacar1
						usr.verbs -= /mob/marionetee5/verb/Atacar2
obj/marionete2
	overlayp
		icon = 'puppet-spike.dmi'
		icon_state = "Inrolando"
	overlayp1
		icon = 'puppet-spike.dmi'
		icon_state = "preso"
mob/marionetee5
	verb/Atacar1()
		set category = "Marionete"
		set name="Prender"
		for(var/mob/marionete/Mumia/T in world)
			if(T.donoo == usr)
				var/list/menu = new()
				var/list/niguem = "Niguem"
				menu += T
				menu += niguem
				var/mob/A = input("Quem você deseja prender?", "Marionete") in menu
				if(A == niguem)
					..()
				else
					A.move = 0
					T.move = 0
					flick("prendendo",T)
					sleep(3)
					var/a = new /obj/marionete2/overlayp
					var/b = new /obj/marionete2/overlayp1
					A.overlays += b
					sleep(5)
					A.overlays -= b
					sleep(5)
					A.overlays += a
					sleep(150)
					A.move = 1
					T.move = 1
	verb/Atacar2()
		set category = "Marionete"
		set name="Atacar Mumia"
		for(var/mob/marionete/Mumia/T in world)
			if(T.donoo == usr)
				for(var/mob/personagens/M in oview(1,T))
					if(M == usr)
						return
					if(T.dir == 1 && M.y == T.y+1 && M.x == T.x)
						if(M.ko == 1)
							return
						flick("sparfury",T)
						var/ataque = ((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)/10)
						var/dano1 = (ataque * 6)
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
						var/dano1 = (ataque * 6)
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
						var/dano1 = (ataque * 6)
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
						var/dano1 = (ataque * 6)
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