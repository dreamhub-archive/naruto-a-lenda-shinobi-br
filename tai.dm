mob/NPCClan
	MaiTi
		name = "MaiTi"
		icon = 'Mestres.dmi'
		icon_state = "konoha3"
		DblClick()
			set src in oview(2)
			if(usr.sclan != 0)
				return
			var/Taijutusu = ((usr.VelocidadePontos + usr.ForcaPontos + usr.FolegoPontos))
			if(usr.aprendeuCombo1 == 0)
				if(Taijutusu < 100)
					usr << "Você é fraco!"
					return
				usr.aprendeuCombo1 = 1
				usr.verbs += /mob/taijutsu/verb/Combo_1
				usr << "Você aprendeu o primeiro Combo!"
				return
			if(usr.aprendeuCombo2 == 0)
				if(Taijutusu < 150)
					usr << "Você é fraco!"
					return
				usr.aprendeuCombo2 = 1
				usr.verbs += /mob/taijutsu/verb/Combo_2
				usr << "Você aprendeu o segundo Combo!"
				return
			if(usr.aprendeuKonohaNoSepuu == 0)
				if(Taijutusu < 200)
					usr << "Você é fraco!"
					return
				usr.aprendeuKonohaNoSepuu = 1
				usr.verbs += /mob/taijutsu/verb/KonohaNoSepuu
				usr << "Você aprendeu Konoha No Sepuu!"
				return
			if(usr.aprendeuKonohaNoRepuu == 0)
				if(Taijutusu < 250)
					usr << "Você é fraco!"
					return
				usr.aprendeuKonohaNoRepuu = 1
				usr.verbs += /mob/taijutsu/verb/KonohaNoRepuu
				usr << "Você aprendeu Konoha No Repuu!"
				return
			if(usr.aprendeuAbrirPortao == 0)
				if(Taijutusu < 400)
					usr << "Você é fraco!"
					return
				usr.aprendeuAbrirPortao = 1
				usr << "Você aprendeu o Como abri os portoes!"
				usr.verbs += /mob/taijutsu/verb/Portoes
			if(usr.aprendeuLotusSecundario == 0)
				if(Taijutusu < 500)
					usr << "Você é fraco!"
					return
				usr.aprendeuLotusSecundario =1
				usr.verbs += /mob/taijutsu/verb/LotusSecundario
				usr << "Você aprendeu Lotus Secundario!"
				return