obj
	folha
		icon = 'turfs.dmi'
		icon_state = "folha"
		density = 1
		layer = MOB_LAYER + 99999999999999999999999999999999
	folha1
		icon = 'turfs.dmi'
		icon_state = "folha1"
		density = 1
		layer = MOB_LAYER + 99999999999999999999999999999999
	mesa1
		icon = 'turfs.dmi'
		icon_state = "mesa1"
		density = 1
		layer = MOB_LAYER + 99999999999999999999999999999999
	mesa2
		icon = 'turfs.dmi'
		icon_state = "mesa2"
		density = 1
		layer = MOB_LAYER + 99999999999999999999999999999999
	mesa3
		icon = 'turfs.dmi'
		icon_state = "mesa3"
		density = 1
		layer = MOB_LAYER + 99999999999999999999999999999999
	mesa4
		icon = 'turfs.dmi'
		icon_state = "mesa4"
		density = 1
		layer = MOB_LAYER + 99999999999999999999999999999999
	mesa3
		icon = 'turfs.dmi'
		icon_state = "mesa3"
		density = 1
		layer = MOB_LAYER + 99999999999999999999999999999999
	mesa5
		icon = 'turfs.dmi'
		icon_state = "mesa5"
		density = 0
		layer = MOB_LAYER + 99999999999999999999999999999999
	mesa6
		icon = 'turfs.dmi'
		icon_state = "mesa6"
		density = 0
		layer = MOB_LAYER + 99999999999999999999999999999999
	mesa7
		icon = 'turfs.dmi'
		icon_state = "mesa7"
		density = 0
		layer = MOB_LAYER + 99999999999999999999999999999999
	mesa8
		icon = 'turfs.dmi'
		icon_state = "mesa8"
		density = 0
		layer = MOB_LAYER + 99999999999999999999999999999999
	escolamesa1
		icon = 'turfs.dmi'
		icon_state = "escolamesa1"
		density = 1
		layer = MOB_LAYER + 99999999999999999999999999999999
	escolamesa2
		icon = 'turfs.dmi'
		icon_state = "escolamesa2"
		density = 1
		layer = MOB_LAYER + 99999999999999999999999999999999
	escolamesa3
		icon = 'turfs.dmi'
		icon_state = "escolamesa3"
		density = 0
// ROUPAS
// ROUPAS
// ROUPAS
// ROUPAS

obj/itens
	FD
		name = "FD Glothes"
		icon = 'FD.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()
				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= icon
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += icon
					usr << "Você vestiu o [src.name]."
		Click()
			set src in oview(1)
			Move(usr)
	HO
		name = "HO Glothes"
		icon = 'HO.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()
				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= icon
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += icon
					usr << "Você vestiu o [src.name]."
		Click()
			set src in oview(1)
			Move(usr)
	Bandana
		name = "Bandana"
		icon = 'bandana.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()
				switch(input("Você quer Vestir de que forma?", "Bandana", text) in list ("Normal", "Estilo Kakashi", "Estilo Feminino", "Vestir na Cintura"))
					if("Normal")
						if(src.vestida == 1)
							src.vestida = 0
							usr.overlays -= /obj/Bandana/Bandana
							usr.overlays -= /obj/Bandana/Bandana2
							usr.overlays -= /obj/Bandana/Bandana3
							usr.overlays -= /obj/Bandana/Bandana4
							usr << "Você removeu o [src.name]."
						else
							src.vestida = 1
							usr.overlays += /obj/Bandana/Bandana
							usr << "Você vestiu o [src.name]."
					if("Estilo Kakashi")
						if(src.vestida == 1)
							src.vestida = 0
							usr.overlays -= /obj/Bandana/Bandana
							usr.overlays -= /obj/Bandana/Bandana2
							usr.overlays -= /obj/Bandana/Bandana3
							usr.overlays -= /obj/Bandana/Bandana4
							usr << "Você removeu o [src.name]."
						else
							src.vestida = 1
							usr.overlays += /obj/Bandana/Bandana3
							usr << "Você vestiu o [src.name]."
					if("Estilo Feminino")
						if(src.vestida == 1)
							src.vestida = 0
							usr.overlays -= /obj/Bandana/Bandana
							usr.overlays -= /obj/Bandana/Bandana2
							usr.overlays -= /obj/Bandana/Bandana3
							usr.overlays -= /obj/Bandana/Bandana4
							usr << "Você removeu o [src.name]."
						else
							src.vestida = 1
							usr.overlays += /obj/Bandana/Bandana4
							usr << "Você vestiu o [src.name]."
					if("Vestir na Cintura")
						if(src.vestida == 1)
							src.vestida = 0
							usr.overlays -= /obj/Bandana/Bandana
							usr.overlays -= /obj/Bandana/Bandana2
							usr.overlays -= /obj/Bandana/Bandana3
							usr.overlays -= /obj/Bandana/Bandana4
							usr << "Você removeu o [src.name]."
						else
							src.vestida = 1
							usr.overlays += /obj/Bandana/Bandana2
							usr << "Você vestiu o [src.name]."
		Click()
			set src in oview(1)
			Move(usr)
	BandanaA
		name = "Bandana Adulto"
		icon = 'bandana_adulto.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()
				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= icon
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += icon
					usr << "Você vestiu o [src.name]."
		Click()
			set src in oview(1)
			Move(usr)
	BandanaC
		name = "Bandana Cintura"
		icon = 'bandana_cintura.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()
				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= icon
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += icon
					usr << "Você vestiu o [src.name]."
		Click()
			set src in oview(1)
			Move(usr)
	BandanaM
		name = "Bandana Estilo Feminino"
		icon = 'bandanamulher.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()
				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= icon
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += icon
					usr << "Você vestiu o [src.name]."
		Click()
			set src in oview(1)
			Move(usr)
	BandanaK
		name = "Bandana Kakashi"
		icon = 'BandanaKakashi.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()
				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= icon
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += icon
					usr << "Você vestiu o [src.name]."
		Click()
			set src in oview(1)
			Move(usr)
	Chunnin
		name = "Chunnin Konoha"
		icon = 'Chunnin.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()
				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= icon
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += icon
					usr << "Você vestiu o [src.name]."
		Click()
			set src in oview(1)
			Move(usr)
	Chunnin2
		name = "Chunnin Suna"
		icon = 'Chunnin_suna.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()
				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= icon
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += icon
					usr << "Você vestiu o [src.name]."
		Click()
			set src in oview(1)
			Move(usr)
	Chunnin3
		name = "Chunnin Nevoa"
		icon = 'Chunnin_nevoa.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()
				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= icon
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += icon
					usr << "Você vestiu o [src.name]."
		Click()
			set src in oview(1)
			Move(usr)
	Jounnin
		name = "Jounnin Konoha"
		icon = 'jounnin.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()
				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= icon
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += icon
					usr << "Você vestiu o [src.name]."
		Click()
			set src in oview(1)
			Move(usr)
	Jounnin2
		name = "Jounnin Suna"
		icon = 'jounnin_suna.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()
				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= icon
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += icon
					usr << "Você vestiu o [src.name]."
		Click()
			set src in oview(1)
			Move(usr)
	Going
		name = "Gi Going Merry"
		icon = 'RopaGoing.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()
				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= icon
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += icon
					usr << "Você vestiu o [src.name]."
		Click()
			set src in oview(1)
			Move(usr)
	Areia
		name = "Gi Areia"
		icon = 'Roupa-Areia.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()
				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= icon
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += icon
					usr << "Você vestiu o [src.name]."
		Click()
			set src in oview(1)
			Move(usr)
	AreiaJarro
		name = "Jarro"
		icon = 'Jarro(suna)_By_Eddyto.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()
				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= icon
					usr.ControlePontos -= 100
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += icon
					usr.ControlePontos += 100
					usr << "Você Colocou o [src.name]."
		Click()
			set src in oview(1)
			Move(usr)
	Vento
		name = "Gi Vento"
		icon = 'Roupa-Vento.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()
				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= icon
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += icon
					usr << "Você vestiu o [src.name]."
		Click()
			set src in oview(1)
			Move(usr)
	Marionete
		name = "Gi Marionete"
		icon = 'RoupaMarionete.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()
				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= icon
					usr << "Você removeu o [src.name]."
					usr.over()
				else
					src.vestida = 1
					usr.overlays += icon
					usr << "Você vestiu o [src.name]."
					usr.overt()
		Click()
			set src in oview(1)
			Move(usr)
	Akatsuki
		name = "Gi Akatsuki"
		icon = 'akatsuki.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()
				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= icon
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += icon
					usr << "Você vestiu o [src.name]."
		Click()
			set src in oview(1)
			Move(usr)
	AkatsukiHat
		name = "Akatsuki Hat"
		icon = 'AkatsukiHat.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()
				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= icon
					usr << "Você removeu o [src.name]."
					usr.over()
				else
					src.vestida = 1
					usr.overlays += icon
					usr << "Você vestiu o [src.name]."
					usr.overt()
		Click()
			set src in oview(1)
			Move(usr)
	Uchiha
		name = "Gi Uchiha"
		icon = 'uchiha.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()
				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= icon
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += icon
					usr << "Você vestiu o [src.name]."
		Click()
			set src in oview(1)
			Move(usr)
	Uzumaki
		name = "Gi Uzumaki"
		icon = 'uzumaki.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()
				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= icon
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += icon
					usr << "Você vestiu o [src.name]."
		Click()
			set src in oview(1)
			Move(usr)
	Kaguya
		name = "Gi Kaguya"
		icon = 'kaguya.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()
				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= icon
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += icon
					usr << "Você vestiu o [src.name]."
		Click()
			set src in oview(1)
			Move(usr)
	Taijutsu
		name = "Gi Taijutsu"
		icon = 'Taijutsu.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()
				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= icon
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += icon
					usr << "Você vestiu o [src.name]."
		Click()
			set src in oview(1)
			Move(usr)
	Medico
		name = "Gi Medico"
		icon = 'medicos.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()
				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= icon
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += icon
					usr << "Você vestiu o [src.name]."
		Click()
			set src in oview(1)
			Move(usr)
	HokageSuit
		name = "Hokage Suit"
		icon = 'HokageSuit.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()
				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= icon
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += icon
					usr << "Você vestiu o [src.name]."
		Click()
			set src in oview(1)
			Move(usr)
	HokageHat
		name = "Hokage Hat"
		icon = 'HokageHat.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()
				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= icon
					usr << "Você removeu o [src.name]."
					usr.over()
				else
					src.vestida = 1
					usr.overlays += icon
					usr << "Você vestiu o [src.name]."
					usr.overt()
		Click()
			set src in oview(1)
			Move(usr)
	ArmaduraTai
		name = "Armadura Tai"
		icon = 'Armadura tai.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()
				if(src.vestida == 1)
					src.vestida = 0
					usr.ForcaPontos-= 500
					usr.overlays -= icon
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += icon
					usr.ForcaPontos+= 500
					usr << "Você vestiu o [src.name]."
		Click()
			set src in oview(1)
			Move(usr)
	BolaTai
		name = "Aura De Tai"
		icon = 'aburames.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()
				if(src.vestida == 1)
					src.vestida = 0
					usr.ForcaPontos-= 200
					usr.overlays -= /obj/sousou/bolatai
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += /obj/sousou/bolatai
					usr.ForcaPontos+= 200
					usr << "Você vestiu o [src.name]."
		Click()
			set src in oview(1)
			Move(usr)
	BolaNin
		name = "Aura De Nin"
		icon = 'agua.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()
				if(src.vestida == 1)
					src.vestida = 0
					usr.ControlePontos-= 200
					usr.overlays -= /obj/sousou/bolanin
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += /obj/sousou/bolanin
					usr.ControlePontos+= 200
					usr << "Você vestiu o [src.name]."
		Click()
			set src in oview(1)
			Move(usr)
	BolaGen
		name = "Aura De Gen"
		icon = '64.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()
				if(src.vestida == 1)
					src.vestida = 0
					usr.FolegoPontos-= 200
					usr.overlays -= /obj/sousou/bolagen
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += /obj/sousou/bolagen
					usr.FolegoPontos+= 200
					usr << "Você vestiu o [src.name]."
		Click()
			set src in oview(1)
			Move(usr)
	Gianbu
		name = "Gi ANBU"
		icon = 'GiANBU.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()
				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= icon
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += icon
					usr << "Você vestiu o [src.name]."
		Click()
			set src in oview(1)
			Move(usr)
	Mascaraanbu1
		name = "Mascara ANBU1"
		icon = 'MascaraANBU1.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()
				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= icon
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += icon
					usr << "Você vestiu o [src.name]."
		Click()
			set src in oview(1)
			Move(usr)
	Mascaraanbu2
		name = "Mascara ANBU2"
		icon = 'MascaraANBU2.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()
				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= icon
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += icon
					usr << "Você vestiu o [src.name]."
		Click()
			set src in oview(1)
			Move(usr)
	Mascaraanbu3
		name = "Mascara ANBU3"
		icon = 'MascaraANBU3.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()
				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= icon
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += icon
					usr << "Você vestiu o [src.name]."
		Click()
			set src in oview(1)
			Move(usr)
	Mascaraanbu4
		name = "Mascara ANBU4"
		icon = 'mascaraanbu4.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()
				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= icon
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += icon
					usr << "Você vestiu o [src.name]."
		Click()
			set src in oview(1)
			Move(usr)
	Ginovobranco
		name = "Gi Estilo Branco"
		icon = 'ginovobranco.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()
				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= icon
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += icon
					usr << "Você vestiu o [src.name]."
		Click()
			set src in oview(1)
			Move(usr)
	Ginovopreto
		name = "Gi Estilo Preto"
		icon = 'ginovopreto.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()
				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= icon
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += icon
					usr << "Você vestiu o [src.name]."
		Click()
			set src in oview(1)
			Move(usr)
	Akimichi
		name = "Gi Akimichi"
		icon = 'akimichi.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()

				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= icon
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += icon
					usr << "Você vestiu o [src.name]."
		Click()

			set src in oview(1)
			Move(usr)
	Inuzuka
		name = "Gi Inuzuka"
		icon = 'inuzuka.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()

				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= icon
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += icon
					usr << "Você vestiu o [src.name]."
		Click()

			set src in oview(1)
			Move(usr)
	Nara
		name = "Gi Nara"
		icon = 'nara.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()

				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= icon
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += icon
					usr << "Você vestiu o [src.name]."
		Click()

			set src in oview(1)
			Move(usr)
	Hyuuga
		name = "Gi Hyuuga"
		icon = 'hyuuga.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()

				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= icon
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += icon
					usr << "Você vestiu o [src.name]."
		Click()

			set src in oview(1)
			Move(usr)
	Aburame
		name = "Gi Aburame"
		icon = 'aburame.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()

				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= icon
					usr << "Você removeu o [src.name]."
					usr.over()
				else
					src.vestida = 1
					usr.overlays += icon
					usr << "Você vestiu o [src.name]."
					usr.overt()
		Click()

			set src in oview(1)
			Move(usr)
	Aburame2
		name = "Oculos Aburame"
		icon = 'oculos.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()

				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= icon
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += icon
					usr << "Você vestiu o [src.name]."
		Click()

			set src in oview(1)
			Move(usr)

obj/itens
	bluegi
		name = "Camisa Azul"
		icon = 'CamisaAzul.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()

				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= 'CamisaAzul.dmi'
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += 'CamisaAzul.dmi'
					usr << "Você vestiu o [src.name]."
			Jogar()

				if(src.vestida == 1)
					usr << "Você está vestindo ele."
				else
					src.loc=locate(usr.x,usr.y+1,usr.z)
		Click()

			set src in oview(1)
			Move(usr)
obj/itens
	BlusaA
		name = "Blusa Azul"
		icon = 'Blusa Azul.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()

				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= 'Blusa Azul.dmi'
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += 'Blusa Azul.dmi'
					usr << "Você vestiu o [src.name]."
			Jogar()

				if(src.vestida == 1)
					usr << "Você está vestindo ele."
				else
					src.loc=locate(usr.x,usr.y+1,usr.z)
		Click()

			set src in oview(1)
			Move(usr)
obj/itens
	BlusaP
		name = "Blusa Preta"
		icon = 'Blusa Preta.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()

				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= 'Blusa Preta.dmi'
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += 'Blusa Preta.dmi'
					usr << "Você vestiu o [src.name]."
			Jogar()

				if(src.vestida == 1)
					usr << "Você está vestindo ele."
				else
					src.loc=locate(usr.x,usr.y+1,usr.z)
		Click()

			set src in oview(1)
			Move(usr)
obj/itens
	BlusaV
		name = "Blusa Vermelha"
		icon = 'Blusa Vermelha.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()

				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= 'Blusa Vermelha.dmi'
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += 'Blusa Vermelha.dmi'
					usr << "Você vestiu o [src.name]."
			Jogar()

				if(src.vestida == 1)
					usr << "Você está vestindo ele."
				else
					src.loc=locate(usr.x,usr.y+1,usr.z)
		Click()

			set src in oview(1)
			Move(usr)
obj/itens
	CalcaA
		name = "Calca Azul"
		icon = 'Calca Azul.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()

				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= 'Calca Azul.dmi'
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += 'Calca Azul.dmi'
					usr << "Você vestiu o [src.name]."
			Jogar()

				if(src.vestida == 1)
					usr << "Você está vestindo ele."
				else
					src.loc=locate(usr.x,usr.y+1,usr.z)
		Click()

			set src in oview(1)
			Move(usr)
obj/itens
	CalcaP
		name = "Calca Preta"
		icon = 'Calca Preta.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()

				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= 'Calca Preta.dmi'
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += 'Calca Preta.dmi'
					usr << "Você vestiu o [src.name]."
			Jogar()

				if(src.vestida == 1)
					usr << "Você está vestindo ele."
				else
					src.loc=locate(usr.x,usr.y+1,usr.z)
		Click()

			set src in oview(1)
			Move(usr)
obj/itens
	CalcaV
		name = "Calca Vermelha"
		icon = 'Calca Vermelha.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()

				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= 'Calca Vermelha.dmi'
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += 'Calca Vermelha.dmi'
					usr << "Você vestiu o [src.name]."
			Jogar()

				if(src.vestida == 1)
					usr << "Você está vestindo ele."
				else
					src.loc=locate(usr.x,usr.y+1,usr.z)
		Click()

			set src in oview(1)
			Move(usr)
obj/itens
	CalcaVe
		name = "Calca Verde"
		icon = 'Calca Verde.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()

				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= 'Calca Verde.dmi'
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += 'Calca Verde.dmi'
					usr << "Você vestiu o [src.name]."
			Jogar()

				if(src.vestida == 1)
					usr << "Você está vestindo ele."
				else
					src.loc=locate(usr.x,usr.y+1,usr.z)
		Click()

			set src in oview(1)
			Move(usr)
obj/itens
	GiMarrom
		name = "Gi Marrom"
		icon = 'Gi Marrom.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()

				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= 'Gi Marrom.dmi'
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += 'Gi Marrom.dmi'
					usr << "Você vestiu o [src.name]."
			Jogar()

				if(src.vestida == 1)
					usr << "Você está vestindo ele."
				else
					src.loc=locate(usr.x,usr.y+1,usr.z)
		Click()

			set src in oview(1)
			Move(usr)
obj/itens
	GiRosa
		name = "Gi Rosa"
		icon = 'Gi Rosa.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()

				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= 'Gi Rosa.dmi'
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += 'Gi Rosa.dmi'
					usr << "Você vestiu o [src.name]."
			Jogar()

				if(src.vestida == 1)
					usr << "Você está vestindo ele."
				else
					src.loc=locate(usr.x,usr.y+1,usr.z)
		Click()

			set src in oview(1)
			Move(usr)
obj/itens
	GiVerde
		name = "Gi Verde"
		icon = 'Gi Verde.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()

				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= 'Gi Verde.dmi'
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += 'Gi Verde.dmi'
					usr << "Você vestiu o [src.name]."
			Jogar()

				if(src.vestida == 1)
					usr << "Você está vestindo ele."
				else
					src.loc=locate(usr.x,usr.y+1,usr.z)
		Click()

			set src in oview(1)
			Move(usr)
obj/itens
	GiVerdee
		name = "Gi Verde Escuro"
		icon = 'Gi Verde.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()

				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= 'Gi Verdee.dmi'
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += 'Gi Verdee.dmi'
					usr << "Você vestiu o [src.name]."
			Jogar()

				if(src.vestida == 1)
					usr << "Você está vestindo ele."
				else
					src.loc=locate(usr.x,usr.y+1,usr.z)
		Click()

			set src in oview(1)
			Move(usr)
obj/itens
	GiAzuleBranco
		name = "Gi Azul e Branco"
		icon = 'Gi Azul e Branco.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()

				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= 'Gi Azul e Branco.dmi'
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += 'Gi Azul e Branco.dmi'
					usr << "Você vestiu o [src.name]."
			Jogar()

				if(src.vestida == 1)
					usr << "Você está vestindo ele."
				else
					src.loc=locate(usr.x,usr.y+1,usr.z)
		Click()

			set src in oview(1)
			Move(usr)
obj/itens
	GiCinza
		name = "Gi Cinza"
		icon = 'Gi Cinza.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
		verb
			Vestir()

				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= 'Gi Cinza.dmi'
					usr << "Você removeu o [src.name]."
				else
					src.vestida = 1
					usr.overlays += 'Gi Cinza.dmi'
					usr << "Você vestiu o [src.name]."
			Jogar()

				if(src.vestida == 1)
					usr << "Você está vestindo ele."
				else
					src.loc=locate(usr.x,usr.y+1,usr.z)
		Click()

			set src in oview(1)
			Move(usr)



mob/LOJAS
	teletrasporte
		name = "Teletransporte"
		icon = 'teleport.dmi'
		icon_state = "teleport"
		density = 0
		DblClick()
			set src in oview(1)
			if(usr.dinheiro <= 3999)
				usr << "Você não tem dinheiro suficiente!"
				return 0
			else
				switch(input("Qual cidade você deseja ir?", "Teleport",text) in list ("Cittron","Poller","Sunday","Sandtrue","BegaCity","Konoha","Suna","Nevoa"))
					if("Cittron")
						usr.dinheiro -= 4000
						usr.loc = locate(9,986,1)
						flick(usr,"usando")
						usr.Move(locate(usr.loc))
					if("Poller")
						usr.dinheiro -= 4000
						usr.loc = locate(10,808,1)
						flick(usr,"usando")
						usr.Move(locate(usr.loc))
					if("Sunday")
						usr.dinheiro -= 4000
						usr.loc = locate(737,969,1)
						flick(usr,"usando")
						usr.Move(locate(usr.loc))
					if("Sandtrue")
						usr.dinheiro -= 4000
						usr.loc = locate(43,529,1)
						flick(usr,"usando")
						usr.Move(locate(usr.loc))
					if("BegaCity")
						usr.dinheiro -= 4000
						usr.loc = locate(943,30,1)
						flick(usr,"usando")
						usr.Move(locate(usr.loc))
					if("Konoha")
						usr.dinheiro -= 4000
						usr.loc = locate(598,434,1)
						flick(usr,"usando")
						usr.Move(locate(usr.loc))
					if("Suna")
						usr.dinheiro -= 4000
						usr.loc = locate(327,117,1)
						flick(usr,"usando")
						usr.Move(locate(usr.loc))
					if("Nevoa")
						usr.dinheiro -= 4000
						usr.loc = locate(789,201,1)
						flick(usr,"usando")
						usr.Move(locate(usr.loc))
				return 1
mob/LOJAS
	banco
		name = "Banco"
		icon = 'banco.dmi'
		icon_state = "banco"
		density = 1
		DblClick()
			switch(input("Olá! O que você deseja fazer?", "Banco") in list ("Depositar","Retirar","Extrato"))
				if("Depositar")
					var/quantia = input("Quanto Você Deseja Depositar?                                Atualmente Você Tem [usr.dinb] Yens no banco.", "Naruto A Lenda Shinobi BR") as null|num
					if(quantia <= 0)
						return
					if(quantia > usr.dinheiro)
						usr << "Você não tem essa quantia!"
						return
					else
						usr << "Você depositou [quantia]!"
						usr.dinheiro -= quantia
						usr.dinb += quantia
						return
				if("Retirar")
					var/quantiax = input("Quanto Você Deseja Retirar?                                 Atualmente Você Tem [usr.dinb] Yens no banco.", "Naruto A Lenda Shinobi BR") as null|num
					if(quantiax <= 0)
						return
					if(quantiax > usr.dinb)
						usr << "Você não tem essa quantia!"
						return
					else
						usr << "Você retirou [quantiax]!"
						usr.dinheiro += quantiax
						usr.dinb -= quantiax
						return
				if("Extrato")
					alert("Você tem [usr.dinb] Yens no banco!", "Naruto A Lenda Shinobi BR")
					return
obj/itens
	PergaminhoX
		name = "Pergaminho"
		icon = 'pergaminho.dmi'
obj/var
	pergaminho
mob/var/tmp
	passou = 0
	pontos = 0
obj/CS
	Prova
		name = "Prova Chunnin Shiken"
		icon = 'pergaminho.dmi'
		icon_state = "stats1"
		layer = MOB_LAYER + 1000
		DblClick()
			if(!podeprova)
				usr << "Aguarde o começo do Chunnin Shiken!"
				return
			else
				usr.move = 2
				usr.pontos = 0
				switch(input("O personagem Rock-Lee é especialista em que tipo de jutus?", "NLS-BR  Prova Chunnin Shiken",text) in list ("Genjutsu","Taijutsu","Ninjutsu"))
					if("Taijutsu")
						usr.pontos += 1
				switch(input("De acordo com o mangá e anime,como era chamado o  primeiro hokage?", "NLS-BR  Prova Chunnin Shiken",text) in list ("Nidaime","Shodaime","Godaime"))
					if("Shodaime")
						usr.pontos += 1
				switch(input("Para pode fazer missoes de tipo A e S,o shinobi tem q ser do tipo ??", "NLS-BR  Prova Chunnin Shiken",text) in list ("Jounnin","Gennin","Chunnin"))
					if("Jounnin")
						usr.pontos += 1
				switch(input("Rock-Lee é um especialista em abrir os portoes de chakra,qual o nome dado ao 3 portao que ele abre ???", "NLS-BR  Prova Chunnin Shiken",text) in list ("Portao da Floresta","Portao da Insanidade","Portao da Vida"))
					if("Portao da Vida")
						usr.pontos += 1
				switch(input("De acordo com o mangá, Yondaime foi sensei de quais shinobis?", "NLS-BR  Prova Chunnin Shiken",text) in list ("Yamanaka Inoshi,Uchiha Madara e Rin","Hatake Kakashi,Uchiha Obito e Sakura","Hatake Kakashi,Uchiha Obito e Rin"))
					if("Hatake Kakashi,Uchiha Obito e Rin")
						usr.pontos += 1
				switch(input("Tsunade com seu kuchiyose invoca qual tipo de animal?", "NLS-BR  Prova Chunnin Shiken",text) in list ("Lesmas","Sapos","Cobras"))
					if("Lesmas")
						usr.pontos += 1
				switch(input("Na saga shippuden, na luta entre Orochimaru e Naruto (4caudas),quantos Rashoumon ele invoca para se proteger do ataque de Naruto(4 caudas)", "NLS-BR  Prova Chunnin Shiken",text) in list ("2","5","3"))
					if("3")
						usr.pontos += 1
				switch(input("Como se chamava a recipiente em que colocaram sasuke, quando estava sendo levado pelo grupo de orochimaru??", "NLS-BR  Prova Chunnin Shiken",text) in list ("Kirikiri","Ninkame","Shikokumujin"))
					if("Shikokumujin")
						usr.pontos += 1
				switch(input("Como se chamava o pai de Uchiha sasuke?", "NLS-BR  Prova Chunnin Shiken",text) in list ("Uchiha Fugaku","Uchiha Obito","Uchiha Madara"))
					if("Uchiha Fugaku")
						usr.pontos += 1
				switch(input("Como se chama o selo explosivo usado por muitos shinobis?", "NLS-BR  Prova Chunnin Shiken",text) in list ("Kubikiri Houchi","Kibaku Fuda","Senbon"))
					if("Kibaku Fuda")
						usr.pontos += 1
				if(usr.pontos >= 6)
					usr.passou = 1
					var/local = rand(1,40)
					if(local == 1)
						usr.loc = locate(91,5,3)
					if(local == 2)
						usr.loc = locate(254,5,3)
					if(local == 3)
						usr.loc = locate(338,5,3)
					if(local == 4)
						usr.loc = locate(433,5,3)
					if(local == 5)
						usr.loc = locate(527,5,3)
					if(local == 6)
						usr.loc = locate(590,5,3)
					if(local == 7)
						usr.loc = locate(668,5,3)
					if(local == 8)
						usr.loc = locate(751,5,3)
					if(local == 9)
						usr.loc = locate(827,5,3)
					if(local == 10)
						usr.loc = locate(962,5,3)
					if(local == 11)
						usr.loc = locate(997,42,3)
					if(local == 12)
						usr.loc = locate(997,105,3)
					if(local == 13)
						usr.loc = locate(997,192,3)
					if(local == 14)
						usr.loc = locate(997,276,3)
					if(local == 15)
						usr.loc = locate(997,382,3)
					if(local == 16)
						usr.loc = locate(997,487,3)
					if(local == 17)
						usr.loc = locate(997,661,3)
					if(local == 18)
						usr.loc = locate(997,726,3)
					if(local == 19)
						usr.loc = locate(997,814,3)
					if(local == 20)
						usr.loc = locate(997,932,3)
					if(local == 21)
						usr.loc = locate(976,996,3)
					if(local == 22)
						usr.loc = locate(886,996,3)
					if(local == 23)
						usr.loc = locate(817,996,3)
					if(local == 24)
						usr.loc = locate(657,996,3)
					if(local == 25)
						usr.loc = locate(514,996,3)
					if(local == 26)
						usr.loc = locate(422,996,3)
					if(local == 27)
						usr.loc = locate(324,996,3)
					if(local == 28)
						usr.loc = locate(207,996,3)
					if(local == 29)
						usr.loc = locate(106,996,3)
					if(local == 30)
						usr.loc = locate(15,996,3)
					if(local == 31)
						usr.loc = locate(5,945,3)
					if(local == 32)
						usr.loc = locate(5,858,3)
					if(local == 33)
						usr.loc = locate(5,713,3)
					if(local == 34)
						usr.loc = locate(5,565,3)
					if(local == 35)
						usr.loc = locate(5,432,3)
					if(local == 36)
						usr.loc = locate(5,341,3)
					if(local == 37)
						usr.loc = locate(5,259,3)
					if(local == 38)
						usr.loc = locate(5,180,3)
					if(local == 39)
						usr.loc = locate(5,119,3)
					if(local == 40)
						usr.loc = locate(5,12,3)
					world << "Parabéns ao [usr], que passou com [usr.pontos] pontos na Primeira Etapa do Chunnin Shiken."
					usr.pontos = 0
					return
				else
					usr.move = 1
					usr << "[usr] fez apenas [usr.pontos] pontos e não passou na Primeira Etapa do Chunnin Shiken!"
					usr.pontos = 0
					if(usr.ninja == "Akatsuki")
						usr.loc = locate(23,535,2)
						usr.client.eye = usr.loc
						return
					if(usr.vila == "Suna")
						usr.loc = locate(112,189,1)
						usr.client.eye = usr.loc
						return
					if(usr.vila == "Nevoa")
						usr.loc = locate(868,83,1)
						usr.client.eye = usr.loc
						return
					else
						usr.loc = locate(455,661,1)
						usr.client.eye = usr.loc
						return
					return
obj/chunnin
	PergaminhodoCeu
		name = "Pergaminho do Ceu"
		icon = 'pergaminho.dmi'
		pergaminho = 1
		icon_state = "ceuc"
		density = 1
		layer = MOB_LAYER + 1000
		verb
			Ler()

				world << "O abestado [usr] leu o Pergaminho Do Céu e com isso foi totalmente agonizado pelo tremendo poder do pergaminho. Ele foi cortado em pedaços depois torrado no fogo do ceu e depois congelado e logo amasado com um poderoso martelo do DEUS do Ceu"
				usr.hp -= usr.hp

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
				usr.contents -= src
				del(src)
				return
			Jogar()

				usr.contents -= src
				src.loc=locate(usr.x,usr.y+1,usr.z)
				return
		Click()

			set src in oview(1)
			Move(usr)
	PergaminhodaTerra
		name = "Pergaminho da Terra"
		icon = 'pergaminho.dmi'
		pergaminho = 1
		icon_state = "terrac"
		density = 1
		layer = MOB_LAYER + 1000
		verb
			Ler()

				world << "O abestado [usr] leu o Pergaminho Da Terra e com isso foi totalmente agonizado pelo tremendo poder do pergaminho. Ele foi cortado em pedaços depois torrado no fogo do ceu e depois congelado e logo amasado com um poderoso martelo do DEUS da Terra"
				usr.hp -= usr.hp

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
				usr.contents -= src
				del(src)
				return
			Jogar()

				usr.contents -= src
				src.loc=locate(usr.x,usr.y+1,usr.z)
				return
		Click()

			set src in oview(1)
			Move(usr)

obj/itens
	Pergaminho
		name = "Pergaminho do Bushin No Jutsu"
		icon = 'pergaminho.dmi'
		icon_state = "stats1"
		density = 1
		layer = MOB_LAYER + 1000
		verb
			Ler()

				if(usr.aprendeupersonagens == 1)
					usr << "Você ja aprendeu Bushin No Jutsu!"
					return
				if(usr.fazendo == 1)
					usr << "Agora não!"
					spawn(100)usr.fazendo = 0
					return
				usr.fazendo = 1
				spawn(10)
					usr.random = rand(1,3)
					if(usr.random == 1)
						usr.aprendeupersonagens = 1
						usr.verbs += /mob/basicos/verb/BushinNoJutsu
						usr << "Você aprendeu Bushin No Jutsu!"
						usr.fazendo = 0
					else
						usr << "Você nao aprendeu!"
						usr.fazendo = 0
			Jogar()

				src.loc=locate(usr.x,usr.y+1,usr.z)
		Click()

			set src in oview(1)
			Move(usr)
	Pergaminho2
		name = "Pergaminho do Henge No Jutsu"
		icon = 'pergaminho.dmi'
		icon_state = "stats1"
		density = 1
		layer = MOB_LAYER + 1000
		verb
			Ler()

				if(usr.aprendeuHenge == 1)
					usr << "Você ja aprendeu Henge No Jutsu!"
					return
				if(usr.fazendo == 1)
					usr << "Agora não!"
					spawn(100)usr.fazendo = 0
					return
				usr.fazendo = 1
				spawn(10)
					usr.random = rand(1,3)
					if(usr.random == 1)
						usr.aprendeuHenge = 1
						usr.verbs += /mob/basicos/verb/HengeNoJutsu
						usr << "Você aprendeu Henge No Jutsu!"
						usr.fazendo = 0
					else
						usr << "Você nao aprendeu!"
						usr.fazendo = 0
			Jogar()

				src.loc=locate(usr.x,usr.y+1,usr.z)
		Click()

			set src in oview(1)
			Move(usr)
	Pergaminho3
		name = "Pergaminho do Kawamiri No Jutsu"
		icon = 'pergaminho.dmi'
		icon_state = "stats1"
		density = 1
		layer = MOB_LAYER + 1000
		verb
			Ler()

				if(usr.aprendeuKawamiri == 1)
					usr << "Você ja aprendeu Kawamiri No Jutsu!"
					return
				if(usr.fazendo == 1)
					usr << "Agora não!"
					spawn(100)usr.fazendo = 0
					return
				usr.fazendo = 1
				spawn(10)
					usr.random = rand(1,3)
					if(usr.random == 1)
						usr.aprendeuKawamiri = 1
						usr.verbs += /mob/basicos/verb/KawamiriNoJutsu
						usr << "Você aprendeu Kawamiri No Jutsu!"
						usr.fazendo = 0
					else
						usr << "Você nao aprendeu!"
						usr.fazendo = 0
			Jogar()

				src.loc=locate(usr.x,usr.y+1,usr.z)
		Click()

			set src in oview(1)
			Move(usr)
	Pergaminho4
		name = "Pergaminho do Katon Housenka No Jutsu"
		icon = 'pergaminho.dmi'
		icon_state = "stats1"
		density = 1
		layer = MOB_LAYER + 1000
		verb
			Ler()

				if(usr.aprendeuKatonHousenka == 1)
					usr << "Você ja aprendeu Housenka Katon No Jutsu!"
					return
				if(usr.fazendo == 1)
					usr << "Agora não!"
					spawn(100)usr.fazendo = 0
					return
				usr.fazendo = 1
				spawn(10)
					usr.random = rand(1,3)
					if(usr.random == 1)
						usr.aprendeuKatonHousenka = 1
						usr.verbs += /mob/basicos/verb/KatonHousenkaNoJutsu
						usr << "Você aprendeu Katon Housenka No Jutsu!"
						usr.fazendo = 0
					else
						usr << "Você nao aprendeu!"
						usr.fazendo = 0
			Jogar()

				src.loc=locate(usr.x,usr.y+1,usr.z)
		Click()

			set src in oview(1)
			Move(usr)
	Pergaminho5
		name = "Pergaminho do Doton Doryu Dango No jutsu"
		icon = 'pergaminho.dmi'
		icon_state = "stats1"
		density = 1
		layer = MOB_LAYER + 1000
		verb
			Ler()

				if(usr.aprendeuDoryu == 1)
					usr << "Você ja aprendeu Doton Doryu Dango No jutsu"
					return
				if(usr.fazendo == 1)
					usr << "Agora não!"
					spawn(100)usr.fazendo = 0
					return
				usr.fazendo = 1
				spawn(10)
					usr.random = rand(1,3)
					if(usr.random == 1)
						usr.aprendeuDoryu = 1
						usr.verbs += /mob/basicos/verb/DotonDoryuDangoNoJutsu
						usr << "Você aprendeu Doton Doryu Dango No jutsu!"
						usr.fazendo = 0
					else
						usr << "Você nao aprendeu!"
						usr.fazendo = 0
			Jogar()

				src.loc=locate(usr.x,usr.y+1,usr.z)
		Click()

			set src in oview(1)
			Move(usr)
	Pergaminho6
		name = "Pergaminho do Suimen hokou no gyou"
		icon = 'pergaminho.dmi'
		icon_state = "stats1"
		density = 1
		layer = MOB_LAYER + 1000
		verb
			Ler()
				if(usr.aprendeuSuimen == 1)
					usr << "Você ja aprendeu Suimen hokou no gyou"
					return
				if(usr.fazendo == 1)
					usr << "Agora não!"
					spawn(100)usr.fazendo = 0
					return
				usr.fazendo = 1
				spawn(10)
					usr.random = rand(1,3)
					if(usr.random == 1)
						usr.aprendeuSuimen = 1
						usr.verbs += /mob/basicos/verb/SuimenNoJutsu
						usr << "Você aprendeu Suimen hokou no gyou!"
						usr.fazendo = 0
					else
						usr << "Você nao aprendeu!"
						usr.fazendo = 0
			Jogar()
				src.loc=locate(usr.x,usr.y+1,usr.z)
		Click()
			set src in oview(1)
			Move(usr)
	Pergaminho7
		name = "Pergaminho do Kinibori"
		icon = 'pergaminho.dmi'
		icon_state = "stats1"
		density = 1
		layer = MOB_LAYER + 1000
		verb
			Ler()
				if(usr.aprendeuKinibori == 1)
					usr << "Você ja aprendeu Kinibori"
					return
				if(usr.fazendo == 1)
					usr << "Agora não!"
					spawn(100)usr.fazendo = 0
					return
				usr.fazendo = 1
				spawn(10)
					usr.random = rand(1,3)
					if(usr.random == 1)
						usr.aprendeuKinibori = 1
						usr.verbs += /mob/basicos/verb/Kinibori
						usr << "Você aprendeu Kinibori!"
						usr.fazendo = 0
					else
						usr << "Você nao aprendeu!"
						usr.fazendo = 0
			Jogar()
				src.loc=locate(usr.x,usr.y+1,usr.z)
		Click()
			set src in oview(1)
			Move(usr)

	Pergaminho8
		name = "Pergaminho do Suiton Suiryuudan No Jutsu"
		icon = 'pergaminho.dmi'
		icon_state = "stats1"
		density = 1
		layer = MOB_LAYER + 1000
		verb
			Ler()

				if(usr.aprendeuSuiryuudanNoJutsu == 1)
					usr << "Você ja aprendeu Suiton Suiryuudan No Jutsu"
					return
				if(usr.fazendo == 1)
					usr << "Agora não!"
					spawn(100)usr.fazendo = 0
					return
				usr.fazendo = 1
				spawn(10)
					usr.random = rand(1,3)
					if(usr.random == 1)
						usr.aprendeuSuiryuudanNoJutsu = 1
						usr.verbs += /mob/jounnin/verb/SuitonSuiryuudanNoJutsu
						usr << "Você aprendeu Suiton Suiryuudan No Jutsu!"
						usr.fazendo = 0
					else
						usr << "Você nao aprendeu Suiton Suiryuudan No Jutsu!"
						usr.fazendo = 0
			Jogar()

				src.loc=locate(usr.x,usr.y+1,usr.z)
		Click()

			set src in oview(1)
			Move(usr)
	Pergaminho9
		name = "Pergaminho do Konoha Shuriken No Jutsu"
		icon = 'pergaminho.dmi'
		icon_state = "stats1"
		density = 1
		layer = MOB_LAYER + 1000
		verb
			Ler()

				if(usr.aprendeuKonohaShurikenNoJutsu == 1)
					usr << "Você ja aprendeu Konoha Shuriken No Jutsu"
					return
				if(usr.fazendo == 1)
					usr << "Agora não!"
					spawn(100)usr.fazendo = 0
					return
				usr.fazendo = 1
				spawn(10)
					usr.random = rand(1,3)
					if(usr.random == 1)
						usr.aprendeuKonohaShurikenNoJutsu = 1
						usr.verbs += /mob/basicos/verb/KonohaShurikenNoJutsu
						usr << "Você aprendeu Konoha Shuriken No Jutsu!"
						usr.fazendo = 0
					else
						usr << "Você nao aprendeu Konoha Shuriken No Jutsu!"
						usr.fazendo = 0
			Jogar()

				src.loc=locate(usr.x,usr.y+1,usr.z)
		Click()

			set src in oview(1)
			Move(usr)
	PergaminhoFireDragon
		name = "Pergaminho do Fire Dragon No Jutsu"
		icon = 'pergaminho.dmi'
		icon_state = "stats1"
		density = 1
		layer = MOB_LAYER + 1000
		verb
			Ler()

				if(usr.fazendo == 1)
					usr << "Agora não!"
					spawn(100)usr.fazendo = 0
					return
				usr.fazendo = 1
				spawn(10)
					usr.random = rand(1,3)
					if(usr.random == 1)
						usr.verbs += /mob/firedragons/verb/FireDragonNoJutsu
						usr << "Você aprendeu Fire Dragon No Jutsu!"
						usr.FireDragonNoJutsu = 1
						usr.fazendo = 0
					else
						usr << "Você nao aprendeu Fire Dragon No Jutsu!"
						usr.FireDragonNoJutsu = 1
						usr.fazendo = 0
			Jogar()

				src.loc=locate(usr.x,usr.y+1,usr.z)
		Click()

			set src in oview(1)
			Move(usr)
	PergaminhoSuitonSuihui
		name = "Pergaminho do Suiton Suihui No Jutsu"
		icon = 'pergaminho.dmi'
		icon_state = "stats1"
		density = 1
		layer = MOB_LAYER + 1000
		verb
			Ler()

				if(usr.fazendo == 1)
					usr << "Agora não!"
					spawn(100)usr.fazendo = 0
					return
				usr.fazendo = 1
				spawn(10)
					usr.random = rand(1,3)
					if(usr.random == 1)
						usr.verbs += /mob/Nevoa/verb/Suiton
						usr << "Você aprendeu Suiton Suihui No Jutsu!"
						usr.aprendeuSuiton = 1
						usr.fazendo = 0
					else
						usr << "Você nao aprendeu Suiton Suihui No Jutsu!"
						usr.aprendeuSuiton = 1
						usr.fazendo = 0
			Jogar()

				src.loc=locate(usr.x,usr.y+1,usr.z)
		Click()

			set src in oview(1)
			Move(usr)
	PergaminhoKawaraShuriken
		name = "Pergaminho do Kawara Shuriken No Jutsu"
		icon = 'pergaminho.dmi'
		icon_state = "stats1"
		density = 1
		layer = MOB_LAYER + 1000
		verb
			Ler()

				if(usr.fazendo == 1)
					usr << "Agora não!"
					spawn(100)usr.fazendo = 0
					return
				usr.fazendo = 1
				spawn(10)
					usr.random = rand(1,3)
					if(usr.random == 1)
						usr.verbs += /mob/basicos/verb/KawaraShurikenNoJutsu
						usr << "Você aprendeu Kawara Shuriken No Jutsu!"
						usr.aprendeuKawaraShuriken = 1
						usr.fazendo = 0
					else
						usr << "Você nao aprendeu Kawara Shuriken No Jutsu!"
						usr.aprendeuKawaraShuriken = 1
						usr.fazendo = 0
			Jogar()

				src.loc=locate(usr.x,usr.y+1,usr.z)
		Click()

			set src in oview(1)
			Move(usr)
	PergaminhoGen1
		name = "Pergaminho do Kori Shinchuu no Jutsu"
		icon = 'pergaminho.dmi'
		icon_state = "stats1"
		density = 1
		layer = MOB_LAYER + 1000
		verb
			Ler()

				if(usr.fazendo == 1)
					usr << "Agora não!"
					spawn(100)usr.fazendo = 0
					return
				usr.fazendo = 1
				spawn(10)
					usr.random = rand(1,3)
					if(usr.InteligenciaNvl >= 50)
						usr.verbs += /mob/genjutsus/verb/KoriShinchuunoJutsu
						usr << "Você aprendeu Kori Shinchuu no Jutsu!"
						usr.aprendeuKoriShinchuunoJutsu = 1
						usr.fazendo = 0
					else
						usr << "Você nao tem nivel de inteligencia para este jutsu"
						usr.aprendeuKoriShinchuunoJutsu = 0
						usr.fazendo = 0
			Jogar()

				src.loc=locate(usr.x,usr.y+1,usr.z)
		Click()

			set src in oview(1)
			Move(usr)
	PergaminhoGen2
		name = "Pergaminho do Nehan Shouja no Jutsu"
		icon = 'pergaminho.dmi'
		icon_state = "stats1"
		density = 1
		layer = MOB_LAYER + 1000
		verb
			Ler()

				if(usr.fazendo == 1)
					usr << "Agora não!"
					spawn(100)usr.fazendo = 0
					return
				usr.fazendo = 1
				spawn(10)
					usr.random = rand(1,3)
					if(usr.InteligenciaNvl >= 80)
						usr.verbs += /mob/genjutsus/verb/NehanShoujanoJutsu
						usr << "Você aprendeu Nehan Shouja no Jutsu!"
						usr.aprendeuNehanShoujanoJutsu = 1
						usr.fazendo = 0
					else
						usr << "Você nao tem nivel de inteligencia para este jutsu"
						usr.aprendeuNehanShoujanoJutsu = 0
						usr.fazendo = 0
			Jogar()

				src.loc=locate(usr.x,usr.y+1,usr.z)
		Click()

			set src in oview(1)
			Move(usr)
	PergaminhoGen3
		name = "Pergaminho do Kasumi Juuha no Jutsu"
		icon = 'pergaminho.dmi'
		icon_state = "stats1"
		density = 1
		layer = MOB_LAYER + 1000
		verb
			Ler()

				if(usr.fazendo == 1)
					usr << "Agora não!"
					spawn(100)usr.fazendo = 0
					return
				usr.fazendo = 1
				spawn(10)
					usr.random = rand(1,3)
					if(usr.InteligenciaNvl >= 100)
						usr.verbs += /mob/genjutsus/verb/KasumiJuuhanoJutsu
						usr << "Você aprendeu Kasumi Juuha no Jutsu!"
						usr.aprendeuKasumiJuuhanoJutsu = 1
						usr.fazendo = 0
					else
						usr << "Você nao tem nivel de inteligencia para este jutsu"
						usr.aprendeuKasumiJuuhanoJutsu = 0
						usr.fazendo = 0
			Jogar()

				src.loc=locate(usr.x,usr.y+1,usr.z)
		Click()

			set src in oview(1)
			Move(usr)
	PergaminhoKage
		name = "Pergaminho do Kage Bunshin no Jutsu"
		icon = 'pergaminho.dmi'
		icon_state = "stats1"
		density = 1
		layer = MOB_LAYER + 1000
		verb
			Ler()

				if(usr.fazendo == 1)
					usr << "Agora não!"
					spawn(100)usr.fazendo = 0
					return
				usr.fazendo = 1
				spawn(10)
					usr.random = rand(1,3)
					if(usr.InteligenciaNvl >= 150)
						usr.verbs += /mob/jutsus/verb/KageBunshin
						usr << "Você aprendeu Kage Bunshin no Jutsu!"
						usr.aprendeuKage = 1
						usr.fazendo = 0
					else
						usr << "Você nao tem nivel de inteligencia para este jutsu"
						usr.aprendeuKage = 0
						usr.fazendo = 0
			Jogar()

				src.loc=locate(usr.x,usr.y+1,usr.z)
		Click()

			set src in oview(1)
			Move(usr)
	PergaminhoRasengan
		name = "Pergaminho do Rasengan"
		icon = 'pergaminho.dmi'
		icon_state = "stats1"
		density = 1
		layer = MOB_LAYER + 1000
		verb
			Ler()

				if(usr.fazendo == 1)
					usr << "Agora não!"
					spawn(100) usr.fazendo = 0
					return
				usr.fazendo = 1
				spawn(10)
					usr.random = rand(1,3)
					if(usr.InteligenciaNvl >= 200)
						if(usr.sclan == 0 && usr.sclan == 1)
							usr.verbs += /mob/konoha/verb/Rasengan
							usr << "Você aprendeu Rasengan!"
							usr.aprendeuRasengan = 1
							usr.fazendo = 0
						else
							return
					else
						usr << "Você nao tem nivel de inteligencia para este jutsu"
						usr.aprendeuKage = 0
						usr.fazendo = 0
			Jogar()

				src.loc=locate(usr.x,usr.y+1,usr.z)
		Click()

			set src in oview(1)
			Move(usr)
	PergaminhoChidori
		name = "Pergaminho do Chidori"
		icon = 'pergaminho.dmi'
		icon_state = "stats1"
		density = 1
		layer = MOB_LAYER + 1000
		verb
			Ler()

				if(usr.fazendo == 1)
					usr << "Agora não!"
					spawn(100)usr.fazendo = 0
					return
				usr.fazendo = 1
				spawn(10)
					usr.random = rand(1,3)
					if(usr.InteligenciaNvl >= 200)
						if(usr.aprendeuSharigan2 == 1)

							usr.verbs += /mob/konoha/verb/Chidori
							usr << "Você aprendeu Chidori!"
							usr.aprendeuChidori = 1
							usr.fazendo = 0
						else
							return
					else
						usr << "Você nao tem nivel de inteligencia para este jutsu"
						usr.aprendeuKage = 0
						usr.fazendo = 0
			Jogar()

				src.loc=locate(usr.x,usr.y+1,usr.z)
		Click()

			set src in oview(1)
			Move(usr)
	Shuriken
		name = "Shuriken"
		icon = 'Shuriken.dmi'
		icon_state = "Shuriken"
		density = 1
		layer = MOB_LAYER + 1000
		verb
			Lancar()

				if(usr.dir == 1)
					var/mob/katon = new/mob/Konoha/Shuriken1(locate(usr.x,usr.y+1,usr.z))
					katon.dono = usr
					if(usr.usandoSuimen == 1)
						katon.usandoSuimen = 1
					walk(katon,NORTH,1)
				if(usr.dir == 2)
					var/mob/katon = new/mob/Konoha/Shuriken2(locate(usr.x,usr.y-1,usr.z))
					katon.dono = usr
					if(usr.usandoSuimen == 1)
						katon.usandoSuimen = 1
					walk(katon,SOUTH,1)
				if(usr.dir == 4)
					var/mob/katon = new/mob/Konoha/Shuriken3(locate(usr.x+1,usr.y,usr.z))
					katon.dono = usr
					if(usr.usandoSuimen == 1)
						katon.usandoSuimen = 1
					walk(katon,EAST,1)
				if(usr.dir == 8)
					var/mob/katon = new/mob/Konoha/Shuriken4(locate(usr.x-1,usr.y,usr.z))
					katon.dono = usr
					if(usr.usandoSuimen == 1)
						katon.usandoSuimen = 1
					walk(katon,WEST,1)
				new/obj/itens/Shuriken(locate(src.x,src.y,src.z))
				del(src)
			Jogar()

				src.loc=locate(usr.x,usr.y+1,usr.z)
		Click()

			set src in oview(1)
			if(src in usr.contents)
				if(usr.dir == 1)
					var/mob/katon = new/mob/Konoha/Shuriken1(locate(usr.x,usr.y+1,usr.z))
					katon.dono = usr
					if(usr.usandoSuimen == 1)
						katon.usandoSuimen = 1
					walk(katon,NORTH,1)
				if(usr.dir == 2)
					var/mob/katon = new/mob/Konoha/Shuriken2(locate(usr.x,usr.y-1,usr.z))
					katon.dono = usr
					if(usr.usandoSuimen == 1)
						katon.usandoSuimen = 1
					walk(katon,SOUTH,1)
				if(usr.dir == 4)
					var/mob/katon = new/mob/Konoha/Shuriken3(locate(usr.x+1,usr.y,usr.z))
					katon.dono = usr
					if(usr.usandoSuimen == 1)
						katon.usandoSuimen = 1
					walk(katon,EAST,1)
				if(usr.dir == 8)
					var/mob/katon = new/mob/Konoha/Shuriken4(locate(usr.x-1,usr.y,usr.z))
					katon.dono = usr
					if(usr.usandoSuimen == 1)
						katon.usandoSuimen = 1
					walk(katon,WEST,1)
				del(src)
				new/obj/itens/Shuriken(locate(src.x,src.y,src.z))
			else
				if(src in oview(1,usr))
					Move(usr)
	Kunai
		name = "Kunai"
		icon = 'Kunai.dmi'
		icon_state = "Kunai"
		density = 1
		layer = MOB_LAYER + 1000
		verb
			Usar()

				if(src.vestida == 1)
					usr.espada = 0
					src.vestida = 0
					usr.overlays -= 'kunai1.dmi'
					usr << "Você removeu [src.name]."
				else
					if(usr.espada == null)
						usr.espada = 3
						src.vestida = 1
						usr.overlays += 'kunai1.dmi'
						usr << "Você está usando [src.name]."
						return
					if(usr.espada != 0)
						return
					usr.espada = 3
					src.vestida = 1
					usr.overlays += 'kunai1.dmi'
					usr << "Você está usando [src.name]."
			Lancar()

				if(src.vestida == 1)
					return
				if(usr.dir == 1)
					var/mob/katon = new/mob/Konoha/Kunai1(locate(usr.x,usr.y+1,usr.z))
					katon.dono = usr
					if(usr.usandoSuimen == 1)
						katon.usandoSuimen = 1
					walk(katon,NORTH,1)
				if(usr.dir == 2)
					var/mob/katon = new/mob/Konoha/Kunai2(locate(usr.x,usr.y-1,usr.z))
					katon.dono = usr
					if(usr.usandoSuimen == 1)
						katon.usandoSuimen = 1
					walk(katon,SOUTH,1)
				if(usr.dir == 4)
					var/mob/katon = new/mob/Konoha/Kunai3(locate(usr.x+1,usr.y,usr.z))
					katon.dono = usr
					if(usr.usandoSuimen == 1)
						katon.usandoSuimen = 1
					walk(katon,EAST,1)
				if(usr.dir == 8)
					var/mob/katon = new/mob/Konoha/Kunai4(locate(usr.x-1,usr.y,usr.z))
					katon.dono = usr
					if(usr.usandoSuimen == 1)
						katon.usandoSuimen = 1
					walk(katon,WEST,1)
				new/obj/itens/Kunai(locate(src.x,src.y,src.z))
				del(src)
			Jogar()

				if(src.vestida == 1)
					return
				src.loc=locate(usr.x,usr.y+1,usr.z)
		Click()

			set src in oview(1)
			if(src in usr.contents)
				if(usr.dir == 1)
					var/mob/katon = new/mob/Konoha/Kunai1(locate(usr.x,usr.y+1,usr.z))
					katon.dono = usr
					if(usr.usandoSuimen == 1)
						katon.usandoSuimen = 1
					walk(katon,NORTH,1)
				if(usr.dir == 2)
					var/mob/katon = new/mob/Konoha/Kunai2(locate(usr.x,usr.y-1,usr.z))
					katon.dono = usr
					if(usr.usandoSuimen == 1)
						katon.usandoSuimen = 1
					walk(katon,SOUTH,1)
				if(usr.dir == 4)
					var/mob/katon = new/mob/Konoha/Kunai3(locate(usr.x+1,usr.y,usr.z))
					katon.dono = usr
					if(usr.usandoSuimen == 1)
						katon.usandoSuimen = 1
					walk(katon,EAST,1)
				if(usr.dir == 8)
					var/mob/katon = new/mob/Konoha/Kunai4(locate(usr.x-1,usr.y,usr.z))
					katon.dono = usr
					if(usr.usandoSuimen == 1)
						katon.usandoSuimen = 1
					walk(katon,WEST,1)
				new/obj/itens/Kunai(locate(src.x,src.y,src.z))
				del(src)
			else
				if(src in oview(1,usr))
					Move(usr)
	FummaShuriken
		name = "Fumma Shuriken"
		icon = 'fumma_shuriken.dmi'
		icon_state = "FummaShuriken"
		density = 1
		layer = MOB_LAYER + 1000
		verb
			Lancar()

				if(usr.dir == 1)
					var/mob/katon = new/mob/Konoha/FShuriken1(locate(usr.x,usr.y+1,usr.z))
					katon.dono = usr
					if(usr.usandoSuimen == 1)
						katon.usandoSuimen = 1
					walk(katon,NORTH,1)
				if(usr.dir == 2)
					var/mob/katon = new/mob/Konoha/FShuriken2(locate(usr.x,usr.y-1,usr.z))
					katon.dono = usr
					if(usr.usandoSuimen == 1)
						katon.usandoSuimen = 1
					walk(katon,SOUTH,1)
				if(usr.dir == 4)
					var/mob/katon = new/mob/Konoha/FShuriken3(locate(usr.x+1,usr.y,usr.z))
					katon.dono = usr
					if(usr.usandoSuimen == 1)
						katon.usandoSuimen = 1
					walk(katon,EAST,1)
				if(usr.dir == 8)
					var/mob/katon = new/mob/Konoha/FShuriken4(locate(usr.x-1,usr.y,usr.z))
					katon.dono = usr
					if(usr.usandoSuimen == 1)
						katon.usandoSuimen = 1
					walk(katon,WEST,1)
				new/obj/itens/FummaShuriken(locate(src.x,src.y,src.z))
				del(src)
			Jogar()

				src.loc=locate(usr.x,usr.y+1,usr.z)
		Click()

			set src in oview(1)
			if(src in usr.contents)
				if(usr.dir == 1)
					var/mob/katon = new/mob/Konoha/FShuriken1(locate(usr.x,usr.y+1,usr.z))
					katon.dono = usr
					if(usr.usandoSuimen == 1)
						katon.usandoSuimen = 1
					walk(katon,NORTH,1)
				if(usr.dir == 2)
					var/mob/katon = new/mob/Konoha/FShuriken2(locate(usr.x,usr.y-1,usr.z))
					katon.dono = usr
					if(usr.usandoSuimen == 1)
						katon.usandoSuimen = 1
					walk(katon,SOUTH,1)
				if(usr.dir == 4)
					var/mob/katon = new/mob/Konoha/FShuriken3(locate(usr.x+1,usr.y,usr.z))
					katon.dono = usr
					if(usr.usandoSuimen == 1)
						katon.usandoSuimen = 1
					walk(katon,EAST,1)
				if(usr.dir == 8)
					var/mob/katon = new/mob/Konoha/FShuriken4(locate(usr.x-1,usr.y,usr.z))
					katon.dono = usr
					if(usr.usandoSuimen == 1)
						katon.usandoSuimen = 1
					walk(katon,WEST,1)
				new/obj/itens/FummaShuriken(locate(src.x,src.y,src.z))
				del(src)
			else
				if(src in oview(1,usr))
					Move(usr)
	Agulhas
		name = "Agulhas"
		icon = 'agulhas.dmi'
		icon_state = "Agulha"
		density = 1
		layer = MOB_LAYER + 1000
		verb
			Lancar()

				if(usr.dir == 1)
					var/mob/katon = new/mob/Konoha/Agulhas1(locate(usr.x,usr.y+1,usr.z))
					katon.dono = usr
					if(usr.usandoSuimen == 1)
						katon.usandoSuimen = 1
					walk(katon,NORTH,1)
				if(usr.dir == 2)
					var/mob/katon = new/mob/Konoha/Agulhas2(locate(usr.x,usr.y-1,usr.z))
					katon.dono = usr
					if(usr.usandoSuimen == 1)
						katon.usandoSuimen = 1
					walk(katon,SOUTH,1)
				if(usr.dir == 4)
					var/mob/katon = new/mob/Konoha/Agulhas3(locate(usr.x+1,usr.y,usr.z))
					katon.dono = usr
					if(usr.usandoSuimen == 1)
						katon.usandoSuimen = 1
					walk(katon,EAST,1)
				if(usr.dir == 8)
					var/mob/katon = new/mob/Konoha/Agulhas4(locate(usr.x-1,usr.y,usr.z))
					katon.dono = usr
					if(usr.usandoSuimen == 1)
						katon.usandoSuimen = 1
					walk(katon,WEST,1)
				new/obj/itens/FummaShuriken(locate(src.x,src.y,src.z))
				del(src)
			Jogar()

				src.loc=locate(usr.x,usr.y+1,usr.z)
		Click()

			set src in oview(1)
			if(src in usr.contents)
				if(usr.dir == 1)
					var/mob/katon = new/mob/Konoha/Agulhas1(locate(usr.x,usr.y+1,usr.z))
					katon.dono = usr
					if(usr.usandoSuimen == 1)
						katon.usandoSuimen = 1
					walk(katon,NORTH,1)
				if(usr.dir == 2)
					var/mob/katon = new/mob/Konoha/Agulhas2(locate(usr.x,usr.y-1,usr.z))
					katon.dono = usr
					if(usr.usandoSuimen == 1)
						katon.usandoSuimen = 1
					walk(katon,SOUTH,1)
				if(usr.dir == 4)
					var/mob/katon = new/mob/Konoha/Agulhas3(locate(usr.x+1,usr.y,usr.z))
					katon.dono = usr
					if(usr.usandoSuimen == 1)
						katon.usandoSuimen = 1
					walk(katon,EAST,1)
				if(usr.dir == 8)
					var/mob/katon = new/mob/Konoha/Agulhas4(locate(usr.x-1,usr.y,usr.z))
					katon.dono = usr
					if(usr.usandoSuimen == 1)
						katon.usandoSuimen = 1
					walk(katon,WEST,1)
				del(src)
			else
				if(src in oview(1,usr))
					Move(usr)
	Espada
		name = "Espada"
		icon = 'espada2u.dmi'
		icon_state = ""
		density = 1
		layer = MOB_LAYER + 1000
		verb
			Usar()

				if(src.vestida == 1)
					src.vestida = 0
					usr.espada = 0
					usr.ForcaPontos -= 10
					usr.overlays -= 'espada2u.dmi'
					usr << "Você removeu [src.name]."
				else
					if(usr.espada == null)
						usr.espada = 2
						src.vestida = 1
						usr.ForcaPontos += 10
						usr.overlays += 'espada2.dmi'
						usr << "Você está usando [src.name]."
						return
					if(usr.espada != 0)
						return
					usr.espada = 2
					src.vestida = 1
					usr.ForcaPontos += 10
					usr.overlays += 'espada2u.dmi'
					usr << "Você está usando [src.name]."
		Click()
			set src in oview(1)
			if(src in oview(1,usr))
				Move(usr)
	EspadaKisame
		name = "Espada-Kisame"
		icon = 'KisameSword2.dmi'
		icon_state = ""
		density = 1
		layer = MOB_LAYER + 1000
		verb
			Usar()

				if(src.vestida == 1)
					src.vestida = 0
					usr.espada = 0
					usr.ForcaPontos -= 45
					usr.overlays -= 'KisameSword.dmi'
					usr << "Você removeu [src.name]."
				else
					if(usr.espada == null)
						usr.espada = 2
						src.vestida = 1
						usr.ForcaPontos += 45
						usr.overlays += 'KisameSword.dmi'
						usr << "Você está usando [src.name]."
						return
					if(usr.espada != 0)
						return
					usr.espada = 2
					src.vestida = 1
					usr.ForcaPontos += 45
					usr.overlays += 'KisameSword.dmi'
					usr << "Você está usando [src.name]."
		Click()

			set src in oview(1)
			if(src in oview(1,usr))
				Move(usr)
	ArmaAsuma
		name = "Arma-Asuma"
		icon = 'armaasuma.dmi'
		vestida = 0
		icon_state = ""
		density = 1
		layer = MOB_LAYER + 1000
		verb
			Usar()

				if(src.vestida == 1)
					src.vestida = 0
					usr.overlays -= 'armaasuma.dmi'
					usr.ForcaPontos -= 150
					usr << "Você removeu  [src.name]."
				else
					src.vestida = 1
					usr.overlays += 'armaasuma.dmi'
					usr.ForcaPontos += 150
					usr << "Você esta usando  [src.name]."
			Jogar()

				if(src.vestida == 1)
					usr << "Você está usando ela."
				else
					src.loc=locate(usr.x,usr.y+1,usr.z)
		Click()

			set src in oview(1)
			Move(usr)
	EspadaZabuza
		name = "Espada-Zabuza"
		icon = 'EspadaZabuza2.dmi'
		icon_state = ""
		density = 1
		layer = MOB_LAYER + 1000
		verb
			Usar()

				if(src.vestida == 1)
					src.vestida = 0
					usr.espada = 0
					usr.ForcaPontos -= 35
					usr.overlays -= 'EspadaZabuza.dmi'
					usr << "Você removeu [src.name]."
				else
					if(usr.espada == null)
						usr.espada = 2
						src.vestida = 1
						usr.ForcaPontos += 35
						usr.overlays += 'EspadaZabuza.dmi'
						usr << "Você está usando [src.name]."
						return
					if(usr.espada != 0)
						return
					usr.espada = 2
					src.vestida = 1
					usr.ForcaPontos += 35
					usr.overlays += 'EspadaZabuza.dmi'
					usr << "Você está usando [src.name]."
		Click()

			set src in oview(1)
			if(src in oview(1,usr))
				Move(usr)
	EspadaNindaime
		name = "Espada-Nindaime"
		icon = 'EspadaNindaime2.dmi'
		icon_state = ""
		density = 1
		layer = MOB_LAYER + 1000
		verb
			Usar()

				if(src.vestida == 1)
					src.vestida = 0
					usr.espada = 0
					usr.ForcaPontos -= 20
					usr.overlays -= 'EspadaNindaime.dmi'
					usr << "Você removeu [src.name]."
				else
					if(usr.espada == null)
						usr.espada = 2
						src.vestida = 1
						usr.ForcaPontos += 20
						usr.overlays += 'EspadaNindaime.dmi'
						usr << "Você está usando [src.name]."
						return
					if(usr.espada != 0)
						return
					usr.espada = 2
					src.vestida = 1
					usr.ForcaPontos += 20
					usr.overlays += 'EspadaNindaime.dmi'
					usr << "Você está usando [src.name]."
		Click()

			set src in oview(1)
			if(src in oview(1,usr))
				Move(usr)
	EspadaSamurai
		name = "Espada-Samurai"
		icon = 'espadasamurai2.dmi'
		icon_state = ""
		density = 1
		layer = MOB_LAYER + 1000
		verb
			Usar()

				if(src.vestida == 1)
					src.vestida = 0
					usr.espada = 0
					usr.ForcaPontos -= 15
					usr.overlays -= 'espadasamurai.dmi'
					usr << "Você removeu [src.name]."
				else
					if(usr.espada == null)
						usr.espada = 2
						src.vestida = 1
						usr.ForcaPontos += 15
						usr.overlays += 'espadasamurai.dmi'
						usr << "Você está usando [src.name]."
						return
					if(usr.espada != 0)
						return
					usr.espada = 2
					src.vestida = 1
					usr.ForcaPontos += 15
					usr.overlays += 'espadasamurai.dmi'
					usr << "Você está usando [src.name]."
		Click()

			set src in oview(1)
			if(src in oview(1,usr))
				Move(usr)
	EspadaHidan
		name = "Foice-Hidan"
		icon = 'LancaHidan2.dmi'
		icon_state = ""
		density = 1
		layer = MOB_LAYER + 1000
		verb
			Usar()

				if(src.vestida == 1)
					src.vestida = 0
					usr.espada = 0
					usr.ForcaPontos -= 25
					usr.overlays -= 'LancaHidan.dmi'
					usr << "Você removeu [src.name]."
				else
					if(usr.espada == null)
						usr.espada = 2
						src.vestida = 1
						usr.ForcaPontos += 25
						usr.overlays += 'LancaHidan.dmi'
						usr << "Você está usando [src.name]."
						return
					if(usr.espada != 0)
						return
					usr.espada = 2
					src.vestida = 1
					usr.ForcaPontos += 25
					usr.overlays += 'LancaHidan.dmi'
					usr << "Você está usando [src.name]."
		Click()

			set src in oview(1)
			if(src in oview(1,usr))
				Move(usr)
	Peso
		name = "Peso Iniciante"
		icon = 'peso.dmi'
		icon_state = ""
		density = 1
		layer = MOB_LAYER + 1000
		verb
			Usar()

				if(usr.peso == 1)
					src.vestida = 0
					usr.peso = 0
					usr.overlays -= 'peso.dmi'
					usr.velocidade = 2
					usr << "Você removeu [src.name]."
					return
				if(usr.peso2 == 1 || usr.peso3 == 1)
					usr << "Você já está usando um peso!"
					return
				else
					src.vestida = 1
					usr.peso = 1
					usr.velocidade = 4
					usr.overlays += 'peso.dmi'
					usr << "Você está usando [src.name]."
					return
			Jogar()

				if(usr.peso == 1)
					usr << "Você não pode jogar seu [src.name]!"
					return
				else
					src.loc=locate(usr.x,usr.y+1,usr.z)
					return
		Click()

			set src in oview(1)
			if(src in oview(1,usr))
				Move(usr)
	Peso2
		name = "Peso Medio"
		icon = 'peso.dmi'
		icon_state = ""
		density = 1
		layer = MOB_LAYER + 1000
		verb
			Usar()

				if((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos) < 300)
					usr << "Você nao pode usar peso medio!"
					return
				if(usr.peso2 == 1)
					src.vestida = 0
					usr.peso = 0
					usr.peso2 = 0
					usr.velocidade = 2
					usr.overlays -= 'peso.dmi'
					usr << "Você removeu [src.name]."
					return
				if(usr.peso == 1 || usr.peso3 == 1)
					usr << "Você já está usando um peso!"
					return
				else
					src.vestida = 1
					usr.peso = 0
					usr.peso2 = 1
					usr.peso3 = 0
					usr.velocidade = 5
					usr.overlays += 'peso.dmi'
					usr << "Você está usando [src.name]."
					return
			Jogar()

				if(usr.peso == 1)
					usr << "Você não pode jogar seu [src.name]!"
					return
				else
					src.loc=locate(usr.x,usr.y+1,usr.z)
					return
		Click()

			set src in oview(1)
			if(src in oview(1,usr))
				Move(usr)
	Peso3
		name = "Peso Avançado"
		icon = 'peso.dmi'
		icon_state = ""
		density = 1
		layer = MOB_LAYER + 1000
		verb
			Usar()

				if((usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos) < 500)
					usr << "Você nao pode usar peso avançado!"
					return
				if(usr.peso3 == 1)
					src.vestida = 0
					usr.peso3 = 0
					usr.peso2 = 0
					usr.peso = 0
					usr.velocidade = 2
					usr.overlays -= 'peso.dmi'
					usr << "Você removeu [src.name]."
					return
				if(usr.peso == 1 || usr.peso2 == 1)
					usr << "Você já está usando um peso!"
					return
				else
					src.vestida = 1
					usr.peso = 0
					usr.peso2 = 0
					usr.peso3 = 1
					usr.velocidade = 6
					usr.overlays += 'peso.dmi'
					usr << "Você está usando [src.name]."
					return
			Jogar()

				if(usr.peso == 1)
					usr << "Você não pode jogar seu [src.name]!"
					return
				else
					src.loc=locate(usr.x,usr.y+1,usr.z)
		Click()

			set src in oview(1)
			if(src in oview(1,usr))
				Move(usr)

obj
	var
		ownerbomba
obj/bomba
	bomba1
		icon = 'explosao.dmi'
		icon_state = "1"
		density = 0
	bomba2
		icon = 'explosao.dmi'
		icon_state = "2"
		density = 0
	bomba3
		icon = 'explosao.dmi'
		icon_state = "3"
		density = 0
	bomba4
		icon = 'explosao.dmi'
		icon_state = "4"
		density = 0
	bomba5
		icon = 'explosao.dmi'
		icon_state = "5"
		density = 0
	bomba6
		icon = 'explosao.dmi'
		icon_state = "6"
		density = 0
	bomba7
		icon = 'explosao.dmi'
		icon_state = "7"
		density = 0
	bomba8
		icon = 'explosao.dmi'
		icon_state = "8"
		density = 0
	bomba9
		icon = 'explosao.dmi'
		icon_state = "9"
		density = 0
obj/itens
	Selo
		name = "Selo de Bomba"
		icon = 'Bomba.dmi'
		icon_state = ""
		verb
			Armar()

				set name = "Soltar"
				set src in usr.contents
				var/mob/bomba = new /obj/obj/Selo(locate(usr.x,usr.y-1,usr.z))
				spawn(50)
					var/b1 = new /obj/bomba/bomba1(locate(bomba.x-1,bomba.y+1,bomba.z))
					var/b2 = new /obj/bomba/bomba2(locate(bomba.x,bomba.y+1,bomba.z))
					var/b3 = new /obj/bomba/bomba3(locate(bomba.x+1,bomba.y+1,bomba.z))
					var/b4 = new /obj/bomba/bomba4(locate(bomba.x-1,bomba.y,bomba.z))
					var/b5 = new /obj/bomba/bomba5(locate(bomba.x,bomba.y,bomba.z))
					var/b6 = new /obj/bomba/bomba6(locate(bomba.x+1,bomba.y,bomba.z))
					var/b7 = new /obj/bomba/bomba7(locate(bomba.x-1,bomba.y-1,bomba.z))
					var/b8 = new /obj/bomba/bomba8(locate(bomba.x,bomba.y-1,bomba.z))
					var/b9 = new /obj/bomba/bomba9(locate(bomba.x+1,bomba.y-1,bomba.z))
					for(var/mob/personagens/M in oview(2,b5))
						var/danoso = rand(30,60)
						M.hp -= danoso

						s_damage(M,danoso,"black")
						M.KO()
					spawn(10)
						del(bomba)
						del(b1)
						del(b2)
						del(b3)
						del(b4)
						del(b5)
						del(b6)
						del(b7)
						del(b8)
						del(b9)
				del(src)
		Click()

			set src in oview(1)
			if(src in oview(1,usr))
				Move(usr)
obj/obj
	Selo
		name = "Selo de Bomba"
		icon = 'Bomba.dmi'
		icon_state = ""
		density = 1
mob/treinamento/train
	Boneco
		icon = 'Boneco.dmi'
		icon_state = "Boneco"
		density = 1
mob/treinamento/train2
	Alvo
		icon = 'Boneco.dmi'
		icon_state = "Alvo"
		density = 1
mob/treinamento/train
	Madeira
		icon = 'Boneco.dmi'
		icon_state = "Madeira"
		density = 1
mob/treino
	Madeira
		icon = 'Boneco.dmi'
		icon_state = "Madeira3"
		density = 1
		verb
			Soltar()
				set src in usr.contents
				set category = "Soltar"
				for(var/mob/treino/M in usr.contents)
					M.loc = locate(usr.x,usr.y-1,usr.z)
				usr.contents -= /mob/treino/Madeira
			Pegar()
				set src in usr.contents
				set category = "Pegar"
				usr.contents += /mob/treino/Madeira
				for(var/mob/treino/M in oview(1))
					del(M)
mob/treinamento
	Madeira2
		icon = 'Boneco.dmi'
		icon_state = "Madeira2"
		density = 0
		layer = MOB_LAYER + 1000
mob/treinamento
	Saco2x
		icon = 'treino.dmi'
		icon_state = "saco2x"
		density = 0
		layer = MOB_LAYER + 1000
mob/treinamento
	Saco1x
		icon = 'treino.dmi'
		icon_state = "saco1x"
		density = 0
		layer = MOB_LAYER + 1000
mob/treinamento/train
	Poste1
		icon = 'Casa.dmi'
		icon_state = "Poste1"
		density = 1
mob/treinamento
	Poste2
		icon = 'Casa.dmi'
		icon_state = "Poste2"
		density = 0
		layer = MOB_LAYER + 1000
mob/treinamento
	Poste3
		icon = 'Casa.dmi'
		icon_state = "Poste3"
		density = 0
		layer = MOB_LAYER + 1000

obj/Bandana
	Bandana2
		icon = 'bandana_cintura.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
	Bandana3
		icon = 'BandanaKakashi.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
	Bandana4
		icon = 'bandanamulher.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000
	Bandana
		name = "Bandana"
		icon = 'bandana.dmi'
		vestida = 0
		layer = MOB_LAYER + 1000