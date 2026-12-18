mob/var
	quest
	questx
	questy
	questz
	questmapa
	questmusgo
	questmusgox

mob/LOJAS
	MissaoMusgo1
		name = "MissaoMusgo"
		icon = 'Jounnins.dmi'
		icon_state = ""
		npc = 1
		density = 1
		DblClick()
			set src in oview(3)
			if(usr.questmusgox == 1)
				return
			if(usr.questmusgo < 99)
				usr << "Procure 100 musgo de tronco seco!"
				return
			else
				usr.questmusgo -= 100
				usr.dinheiro += 140
				usr.rankd += 1
				usr << "Parabéns vc ganhou 140 yens."
				var/u = /mob/treino/Madeira
				usr.contents += u
				usr.questmusgox = 1
	MissaoRounnin
		name = "MissaoRounnin"
		icon = 'Jounnins.dmi'
		icon_state = ""
		npc = 1
		DblClick()
			set src in oview(3)
			if(usr.rounninq < 99)
				usr << "Voce Ainda Nao Matou 100 Rounnins!"
				return
			else
				usr.rounninq -= 100
				usr.dinheiro += 190
				usr.rankc += 1
				usr << "Parabéns vc ganhou 190 yens.Va Matar Mais Rounnins!!"
	MissaoMusgo2
		name = "MissaoMusgo"
		icon = 'Jounninss.dmi'
		icon_state = ""
		npc = 1
		DblClick()
			set src in oview(3)
			if(usr.questmusgox == 1)
				return
			if(usr.questmusgo < 100)
				usr << "Procure 100 musgo de tronco seco!"
				return
			else
				usr.questmusgo -= 100
				usr.dinheiro += 70
				usr << "Parabéns vc ganhou 70 yens. E um tronco para treinar. OBS: tome cuidado para ninguem roubar seu tronco."
				var/u = /mob/treino/Madeira
				usr.contents += u
				usr.questmusgox = 1
	MissaoMusgo3
		name = "MissaoMusgo"
		icon = 'Jounninsn.dmi'
		icon_state = ""
		npc = 1
		DblClick()
			set src in oview(3)
			if(usr.questmusgox == 1)
				return
			if(usr.questmusgo < 100)
				usr << "Procure 100 musgo de tronco seco!"
				return
			else
				usr.questmusgo -= 100
				usr.dinheiro += 70
				usr << "Parabéns vc ganhou 70 yens. E um tronco para treinar. OBS: tome cuidado para ninguem roubar seu tronco."
				var/u = /mob/treino/Madeira
				usr.contents += u
				usr.questmusgox = 1