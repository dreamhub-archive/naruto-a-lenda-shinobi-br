atom/movable
	var
		SaveMob
		GMlevel
		move
		status
		falar
		eye
		npp=0
		bsh
		random
		npc=0
		clan
		vestida
		hair
		nvl
		key
		src.mob
		descansando
		nomec
		humano
		chacado
		kawamiri
		cabelo = "#000000"
		ko
		SunaBunshin
		usandoSuimen
		usandoSharingan1
		usandoSharingan2
		usandoSharingan3
		inagua
		zanzoken
		HakkeshouKaiten
		Jyuuken
		NikudanSensha
		golpeado
		Byakugan
		team
		radar
		ninja
		speak
		peso
		peso2
		peso3

		/* Portões */
		portao

		/* Dados */

		vila
		nome
		vermelho
		verde
		azul
		stamina
		maxstamina
		hp
		hpmax
		dinheiro
		dinb
		chakra
		chakramax
		corpoc
		cabeloc
		size
		aprendeupersonagens
		aprendeuHenge
		aprendeuKawamiri
		aprendeuKatonHousenka
		aprendeuDoryu
		aprendeuSuimen
		aprendeuSharigan1
		aprendeuSharigan2
		aprendeuSharigan3
		aprendeuSuiryuudanNoJutsu
		aprendeuKonohaShurikenNoJutsu
		aprendeuKinibori
		aprendeuKawaraShuriken
		socos
		sclan
		incachoeira
		inagua2
		inarvore


		daisan
		fazendo
		fazendo1
		fazendo2
		fazendo3
		oversold
		iconx
		henge
		kawamirix
		kyuu
		FireDragonNoJutsu

		/* Atributos */
		ControleNvl
		ForcaNvl
		VelocidadeNvl
		InteligenciaNvl
		ChakraNvl
		FolegoNvl

		ControlePontos
		ForcaPontos
		VelocidadePontos
		InteligenciaPontos
		ChakraPontos
		FolegoPontos

		ControlePontosS
		ForcaPontosS
		VelocidadePontosS
		InteligenciaPontosS
		ChakraPontosS
		FolegoPontosS

		ControleExp
		ForcaExp
		VelocidadeExp
		InteligenciaExp
		ChakraExp
		FolegoExp

		ControleExpMax
		ForcaExpMax
		VelocidadeExpMax
		InteligenciaExpMax
		ChakraExpMax
		FolegoExpMax
		antiflood

obj/var
	checado
mob
	proc
		LevelUp()
			if(usr.ChakraExp > usr.ChakraExpMax)
				usr.ChakraNvl += 1
				usr.ChakraExp = (usr.ChakraExp - usr.ChakraExpMax)
				usr.ChakraExpMax = usr.ChakraNvl * 50
				usr.hpmax += 1

				usr.chakramax += 1

				usr << "Você passou um nivel de Chakra e HP!"
			if(usr.VelocidadeExp > usr.VelocidadeExpMax)
				usr.VelocidadeNvl += 1
				usr.VelocidadeExp = (usr.VelocidadeExp - usr.VelocidadeExpMax)
				usr.VelocidadeExpMax = usr.VelocidadeNvl * 50
				usr.VelocidadePontos += 1
				usr << "Você passou um nivel de Velocidade!"
			if(usr.InteligenciaExp > usr.InteligenciaExpMax)
				usr.InteligenciaNvl += 1
				usr.InteligenciaExp = (usr.InteligenciaExp - usr.InteligenciaExpMax)
				usr.InteligenciaExpMax = usr.InteligenciaNvl * 50
				usr.InteligenciaPontos += 1
				usr << "Você passou um nivel de Inteligencia!"
			if(usr.ForcaExp > usr.ForcaExpMax)
				usr.ForcaNvl += 1
				usr.ForcaExp = (usr.ForcaExp - usr.ForcaExpMax)
				usr.ForcaExpMax = usr.ForcaNvl * 50
				usr.ForcaPontos += 1
				usr << "Você passou um nivel de Forca!"
			if(usr.FolegoExp > usr.FolegoExpMax)
				usr.FolegoNvl += 1
				usr.FolegoExp = (usr.FolegoExp - usr.FolegoExpMax)
				usr.FolegoExpMax = usr.FolegoNvl * 50
				usr.FolegoPontos += 1
				usr << "Você passou um nivel de Folego!"
				var/randfol = rand(1,2)
				if(randfol == 2)
					usr.maxstamina += 1

			if(usr.ControleExp > usr.ControleExpMax)
				usr.ControleNvl += 1
				usr.ControleExp = (usr.ControleExp - usr.ControleExpMax)
				usr.ControleExpMax = usr.ControleNvl * 50
				usr.ControlePontos += 1
				usr << "Você passou um nivel de Controle!"
			if(usr.sclan == 0 && usr.sclan == 1)
				return
			if(usr.clan == "Uchiha")
				if((VelocidadePontos + ControlePontos + InteligenciaPontos) > 300)
					if(usr.aprendeuSharigan1 == 1)
						..()
					else
						usr << "Você desenvolveu Sharingan!"
						usr.aprendeuSharigan1 = 1
						usr.verbs += /mob/uchiha/verb/Sharingan
				if((VelocidadePontos + ControlePontos + InteligenciaPontos) > 500)
					if(usr.aprendeuSharigan2 == 1)
						..()
					else
						usr << "Você desenvolveu Sharingan Nivel 2!"
						usr.aprendeuSharigan2 = 1
						usr.verbs += /mob/uchiha/verb/Sharingan

				if((VelocidadePontos + ControlePontos + InteligenciaPontos) > 800)
					if(usr.aprendeuSharigan3 == 1)
						..()
					else
						usr << "Você desenvolveu Sharingan Nivel 3!"
						usr.aprendeuSharigan3 = 1
						usr.verbs += /mob/uchiha/verb/Sharingan
obj
	jogar_din
		icon = 'dinheiro.dmi'
		icon_state = "saco"
		name = "Yens"
		verb
			JogarYen()
				set name = "Jogar Yens"
				var/dropgold = input("Quanto você quer jogar?","Jogar Yens",) as num
				if(dropgold<=0)
					usr << "Você tem que jogar mais de 1 de dinheiro!"
					return
				if(dropgold>usr.dinheiro)
					usr << "Você não tem essa quantidade."
					return
				else
					var/O = new /obj/dinheiro/goldbag(locate(usr.x,usr.y+1,usr.z))
					O:dinheiro = dropgold
					usr.dinheiro -= dropgold
					O:addressx = usr.client.address
					O:dono = usr
					usr << "Você jogou <B>[dropgold]</b> yens"
					return
mob
	var
		gen
		tai
		nin
		rankd
		rankc
		rankb
		ranka
		ranks
	Stat()
		statpanel("[src]'s Status")
		stat(src)
		stat("")
		stat("** [src.name]", "")
		stat("")
		stat("   HP:","[usr.hp]/[usr.hpmax]")
		stat("   Chakra:","[usr.chakra]/[usr.chakramax]")
		stat("   Energia:","[round(stamina)]%")
		stat("   Cordenada:","[usr.x],[usr.y],[usr.z]")
		stat("")
		stat("** Atributos", "")
		stat("")
		usr.nin = (VelocidadePontos + ControlePontos + InteligenciaPontos)
		usr.tai = (VelocidadePontos + ForcaPontos + FolegoPontos)
		usr.gen = (ControlePontos + InteligenciaPontos + FolegoPontos)
		stat("   Ninjutsu:","[((VelocidadePontos + ControlePontos + InteligenciaPontos))]")
		stat("   Genjutsu:","[((ControlePontos + InteligenciaPontos + FolegoPontos))]")
		stat("   Taijutsu:","[((VelocidadePontos + ForcaPontos + FolegoPontos))]")
		stat("")
		stat("** Pontos", "")
		stat("")
		stat("   Controle:","[usr.ControlePontos]/[usr.ControlePontos]")
		stat("   Folego:","[usr.FolegoPontos]/[usr.FolegoPontos]")
		stat("   Força:","[usr.ForcaPontos]/[usr.ForcaPontos]")
		stat("   Inteligencia:","[usr.InteligenciaPontos]/[usr.InteligenciaPontos]")
		stat("   Velocidade:","[usr.VelocidadePontos]/[usr.VelocidadePontos]")
		stat("")
		stat("** Exp", "")
		stat("")
		stat("   Controle:","[usr.ControleExp]/[usr.ControleExpMax] - [usr.ControleNvl]")
		stat("   Folego:","[usr.FolegoExp]/[usr.FolegoExpMax] - [usr.FolegoNvl]")
		stat("   Força:","[usr.ForcaExp]/[usr.ForcaExpMax] - [usr.ForcaNvl]")
		stat("   Inteligencia:","[usr.InteligenciaExp]/[usr.InteligenciaExpMax] - [usr.InteligenciaNvl]")
		stat("   Velocidade:","[usr.VelocidadeExp]/[usr.VelocidadeExpMax] - [usr.VelocidadeNvl]")
		stat("   Chakra:","[usr.ChakraExp]/[usr.ChakraExpMax ]- [usr.ChakraNvl]")
		stat("")
		stat("** Missoes", "")
		stat("")
		stat("   Rank-D:","[usr.rankd]")
		stat("   Rank-C:","[usr.rankc]")
		stat("   Rank-B:","[usr.rankb]")
		stat("   Rank-A:","[usr.ranka]")
		stat("   Rank-S:","[usr.ranks]")
		stat("   Musgos:","[usr.questmusgo]")
		stat("   Rounnins:","[usr.rounninq]")
		stat("")
		statpanel("Itens")
		for(var/obj/itens/O in usr.contents)
			O.checado=0
		for(var/obj/itens/O in usr.contents)
			if(O.checado==0)
				O.checado=1
				var/contagi=1
				if(O.vestida==1)
					O.suffix="Equipado"
				if(O.vestida==0)
					O.suffix=""
				for(var/obj/itens/E in usr.contents)
					if(O.type==E.type)
						if(E.checado) continue
						contagi++
						E.checado=1
						O.suffix="[contagi]"
				stat(O)
		for(var/obj/chunnin/O in usr.contents)
			O.checado=0
		for(var/obj/chunnin/O in usr.contents)
			if(O.checado==0)
				O.checado=1
				var/contagi=1
				for(var/obj/chunnin/E in usr.contents)
					if(O.type==E.type)
						if(E.checado) continue
						contagi++
						E.checado=1
						O.suffix="[contagi]"
				stat(O)
		stat("")
		stat("")
		var/obj/S = new /obj/jogar_din
		S.Move(usr)
		S.suffix = "[round(dinheiro)]"
		stat(S)
		stat("")
		if(!usr.client)
			return

obj/var
	saved_x
	saved_y
	saved_z
	owned
	pass
client/Move()
	if(usr.move==2)
		usr << "Você está travado por um GM!"
		return
	if(usr.descansando == 1)
		return
	if(usr.ko == 1)
		return
	if(usr.chakra < 1)
		return
	if(usr.hp < 1)
		return
	if(usr.stamina < 1)
		usr << "Você precisa descansar!"
		return
	if(usr.chakra < 1)
		usr << "Você precisa descansar!"
		return
	if(usr.hp < 1)
		usr << "Você precisa descansar!"
		return
	if(usr.NoKori == 1)
		step_rand(usr)
		return
	if(usr.daisan == 1)
		for(var/mob/aareia/M in view(30))
			if(M.dono == usr)
				step(M,NORTH)
		return
	if(usr.move == 0)
		return
	else
		if(usr.stamina < 1)
			usr << "Você precisa descansar!"
			return
		if(usr.chakra < 1)
			usr << "Você precisa descansar!"
			return
		if(usr.hp < 1)
			usr << "Você precisa descansar!"
			return
		if(usr.peso == 1)
			if(usr.VelocidadeNvl < 60)
				usr.VelocidadeExp += usr.xp * rand(1,4)
				usr.ForcaExp += usr.xp * rand(1,2)
				usr.FolegoExp += usr.xp * rand(1,3)
				usr.LevelUp()
				usr.stamina -= rand(1,10)

				usr.chakra -= rand(1,2)

		if(usr.peso2 == 1)
			if(usr.VelocidadeNvl > 59)
				usr.VelocidadeExp += usr.xp * rand(1,6)
				usr.ForcaExp += usr.xp * rand(1,4)
				usr.FolegoExp += usr.xp * rand(1,5)
				usr.LevelUp()
				usr.stamina -= rand(1,15)

				usr.chakra -= rand(1,2)

		if(usr.peso3 == 1)
			if(usr.VelocidadeNvl > 120)
				usr.VelocidadeExp += usr.xp * rand(1,12)
				usr.ForcaExp += usr.xp * rand(1,8)
				usr.FolegoExp += usr.xp * rand(1,10)
				usr.LevelUp()
				usr.stamina -= rand(1,20)

				usr.chakra -= rand(1,2)

		if(usr.espada == null)
			usr.espada = 0
/*		for(var/mob/personagens/M in oview(8))
			if(usr.dono == M && usr.usandokage == 1)
				M.move = 1
				M.Move(locate(M.x,M.y+1,M.z))
				M.client.eye = (M.loc)
				M.move = 0
				usr.chakra -= rand(1,4)
				usr.stamina -= rand(1,3)
				M.usandoSuimen = 0
				usr.usandoSuimen = 0*/
		..()
		usr.client.eye = usr.loc

client/North()
	if(usr.descansando == 1)
		return
	if(usr.ko == 1)
		return
	if(usr.chakra < 1)
		return
	if(usr.hp < 1)
		return
	if(usr.daisan == 1)
		for(var/mob/aareia/M in view(30))
			if(M.dono == usr)
				step(M,NORTH)
		return
	if(usr.move == 0)
		return
	else
		if(usr.stamina < 1)
			usr << "Você precisa descansar!"
			return
		if(usr.chakra < 1)
			usr << "Você precisa descansar!"
			return
		if(usr.hp < 1)
			usr << "Você precisa descansar!"
			return
		if(usr.peso == 1)
			if(usr.VelocidadeNvl < 60)
				usr.VelocidadeExp += usr.xp * rand(1,4)
				usr.ForcaExp += usr.xp * rand(1,2)
				usr.FolegoExp += usr.xp * rand(1,3)
				usr.LevelUp()
				usr.stamina -= rand(1,10)

				usr.chakra -= rand(1,2)

		if(usr.peso2 == 1)
			if(usr.VelocidadeNvl > 60 && usr.VelocidadeNvl < 120)
				usr.VelocidadeExp += usr.xp * rand(1,6)
				usr.ForcaExp += usr.xp * rand(1,4)
				usr.FolegoExp += usr.xp * rand(1,5)
				usr.LevelUp()
				usr.stamina -= rand(1,15)

				usr.chakra -= rand(1,2)

		if(usr.peso3 == 1)
			if(usr.VelocidadeNvl > 120)
				usr.VelocidadeExp += usr.xp * rand(1,12)
				usr.ForcaExp += usr.xp * rand(1,8)
				usr.FolegoExp += usr.xp * rand(1,10)
				usr.LevelUp()
				usr.stamina -= rand(1,20)

				usr.chakra -= rand(1,2)

		if(usr.espada == null)
			usr.espada = 0
		for(var/mob/personagens/M in oview(8))
			if(usr.dono == M && usr.usandokage == 1)
				M.move = 1
				M.Move(locate(M.x,M.y+1,M.z))
				M.client.eye = (M.loc)
				M.move = 0
				usr.chakra -= rand(1,4)

				usr.stamina -= rand(1,3)

				M.usandoSuimen = 0
				usr.usandoSuimen = 0
		..()
		usr.client.eye = usr.loc

client/South()
	if(usr.descansando == 1)
		return
	if(usr.ko == 1)
		return
	if(usr.chakra < 1)
		return
	if(usr.hp < 1)
		return
	if(usr.daisan == 1)
		for(var/mob/aareia/M in view(30))
			if(M.dono == usr)
				step(M,SOUTH)
		return
	if(usr.move == 0)
		return
	else
		if(usr.stamina < 1)
			usr << "Você precisa descansar!"
			return
		if(usr.chakra < 1)
			usr << "Você precisa descansar!"
			return
		if(usr.hp < 1)
			usr << "Você precisa descansar!"
			return
		if(usr.peso == 1)
			if(usr.VelocidadeNvl < 60)
				usr.VelocidadeExp += usr.xp * rand(1,4)
				usr.ForcaExp += usr.xp * rand(1,2)
				usr.FolegoExp += usr.xp * rand(1,3)
				usr.LevelUp()
				usr.stamina -= rand(1,10)

				usr.chakra -= rand(1,2)

		if(usr.peso2 == 1)
			if(usr.VelocidadeNvl > 60 && usr.VelocidadeNvl < 120)
				usr.VelocidadeExp += usr.xp * rand(1,6)
				usr.ForcaExp += usr.xp * rand(1,4)
				usr.FolegoExp += usr.xp * rand(1,5)
				usr.LevelUp()
				usr.stamina -= rand(1,15)

				usr.chakra -= rand(1,2)

		if(usr.peso3 == 1)
			if(usr.VelocidadeNvl > 120)
				usr.VelocidadeExp += usr.xp * rand(1,12)
				usr.ForcaExp += usr.xp * rand(1,8)
				usr.FolegoExp += usr.xp * rand(1,10)
				usr.LevelUp()
				usr.stamina -= rand(1,20)

				usr.chakra -= rand(1,2)

		if(usr.espada == null)
			usr.espada = 0
		for(var/mob/personagens/M in oview(8))
			if(usr.dono == M && usr.usandokage == 1)
				M.move = 1
				M.Move(locate(M.x,M.y-1,M.z))
				M.client.eye = (M.loc)
				M.move = 0
				usr.chakra -= rand(1,4)

				usr.stamina -= rand(1,3)

				M.usandoSuimen = 0
				usr.usandoSuimen = 0
		..()
		usr.client.eye = usr.loc

client/West()
	if(usr.descansando == 1)
		return
	if(usr.ko == 1)
		return
	if(usr.chakra < 1)
		return
	if(usr.hp < 1)
		return
	if(usr.daisan == 1)
		for(var/mob/aareia/M in view(30))
			if(M.dono == usr)
				step(M,WEST)
		return
	if(usr.move == 0)
		return
	else
		if(usr.stamina < 1)
			usr << "Você precisa descansar!"
			return
		if(usr.chakra < 1)
			usr << "Você precisa descansar!"
			return
		if(usr.hp < 1)
			usr << "Você precisa descansar!"
			return
		if(usr.peso == 1)
			if(usr.VelocidadeNvl < 60)
				usr.VelocidadeExp += usr.xp * rand(1,4)
				usr.ForcaExp += usr.xp * rand(1,2)
				usr.FolegoExp += usr.xp * rand(1,3)
				usr.LevelUp()
				usr.stamina -= rand(1,10)

				usr.chakra -= rand(1,2)

		if(usr.peso2 == 1)
			if(usr.VelocidadeNvl > 60 && usr.VelocidadeNvl < 120)
				usr.VelocidadeExp += usr.xp * rand(1,6)
				usr.ForcaExp += usr.xp * rand(1,4)
				usr.FolegoExp += usr.xp * rand(1,5)
				usr.LevelUp()
				usr.stamina -= rand(1,15)

				usr.chakra -= rand(1,2)

		if(usr.peso3 == 1)
			if(usr.VelocidadeNvl > 120)
				usr.VelocidadeExp += usr.xp * rand(1,12)
				usr.ForcaExp += usr.xp * rand(1,8)
				usr.FolegoExp += usr.xp * rand(1,10)
				usr.LevelUp()
				usr.stamina -= rand(1,20)

				usr.chakra -= rand(1,2)

		if(usr.espada == null)
			usr.espada = 0
		for(var/mob/personagens/M in oview(8))
			if(usr.dono == M && usr.usandokage == 1)
				M.move = 1
				M.Move(locate(M.x-1,M.y,M.z))
				M.client.eye = (M.loc)
				M.move = 0
				usr.chakra -= rand(1,4)

				usr.stamina -= rand(1,3)

				M.usandoSuimen = 0
				usr.usandoSuimen = 0
		..()
		usr.client.eye = usr.loc

client/East()
	if(usr.descansando == 1)
		return
	if(usr.ko == 1)
		return
	if(usr.chakra < 1)
		return
	if(usr.hp < 1)
		return
	if(usr.daisan == 1)
		for(var/mob/aareia/M in view(30))
			if(M.dono == usr)
				step(M,EAST)
		return
	if(usr.move == 0)
		return
	else
		if(usr.stamina < 1)
			usr << "Você precisa descansar!"
			return
		if(usr.chakra < 1)
			usr << "Você precisa descansar!"
			return
		if(usr.hp < 1)
			usr << "Você precisa descansar!"
			return
		if(usr.peso == 1)
			if(usr.VelocidadeNvl < 60)
				usr.VelocidadeExp += usr.xp * rand(1,4)
				usr.ForcaExp += usr.xp * rand(1,2)
				usr.FolegoExp += usr.xp * rand(1,3)
				usr.LevelUp()
				usr.stamina -= rand(1,10)

				usr.chakra -= rand(1,2)

		if(usr.peso2 == 1)
			if(usr.VelocidadeNvl > 60 && usr.VelocidadeNvl < 120)
				usr.VelocidadeExp += usr.xp * rand(1,6)
				usr.ForcaExp += usr.xp * rand(1,4)
				usr.FolegoExp += usr.xp * rand(1,5)
				usr.LevelUp()
				usr.stamina -= rand(1,15)

				usr.chakra -= rand(1,2)

		if(usr.peso3 == 1)
			if(usr.VelocidadeNvl > 120)
				usr.VelocidadeExp += usr.xp * rand(1,12)
				usr.ForcaExp += usr.xp * rand(1,8)
				usr.FolegoExp += usr.xp * rand(1,10)
				usr.LevelUp()
				usr.stamina -= rand(1,20)

				usr.chakra -= rand(1,2)

		if(usr.espada == null)
			usr.espada = 0
		for(var/mob/personagens/M in oview(8))
			if(usr.dono == M && usr.usandokage == 1)
				M.move = 1
				M.Move(locate(M.x+1,M.y,M.z))
				M.client.eye = (M.loc)
				M.move = 0
				M.usandoSuimen = 0
				usr.usandoSuimen = 0
		..()
		usr.client.eye = usr.loc
client/Northeast()
	return
client/Northwest()
	return
client/Southeast()
	return
client/Southwest()
	return

atom/proc/bigicon(icon/I,state)
	var
		obj/O = new()
		list/L
		maxx
	if(isfile(I))
		L = list(I)
	else
		L = I
	src.overlays = null
	src.pixel_x =  0
	O.layer = FLOAT_LAYER
	for(var/X in L)
		O.icon = X
		for(var/i in icon_states(O.icon))
			if(findtext(i,","))
				O.icon_state = copytext(i,1,4)+((!L[X]) ? state : L[X])
				O.pixel_x = 32*text2num(copytext(i,1,findtext(i,",")))
				maxx = max(maxx,text2num(copytext(i,1,findtext(i,","))))
				O.pixel_y = 32*text2num(copytext(i,findtext(i,",")+1))
				src.overlays += O
	src.pixel_x -= maxx*16
	spawn del(O)
atom/proc/gamabunta(icon/I,state)
	var
		obj/O = new()
		list/L
		maxx
	if(isfile(I))
		L = list(I)
	else
		L = I
	src.overlays = null
	src.pixel_x =  0
	O.layer = MOB_LAYER - 1
	for(var/X in L)
		O.icon = X
		for(var/i in icon_states(O.icon))
			if(findtext(i,","))
				O.icon_state = copytext(i,1,4)+((!L[X]) ? state : L[X])
				var/c = text2num(copytext(i,1,findtext(i,",")))
				O.pixel_x = 32*c
				maxx = max(maxx,text2num(copytext(i,1,findtext(i,","))))
				var/d = text2num(copytext(i,findtext(i,",")+1))
				O.pixel_y = 32*d
				src.overlays += O
	src.pixel_x = 32
	src.pixel_y = 64
	spawn del(O)
atom/proc/tigre(icon/I,state)
	var
		obj/O = new()
		list/L
		maxx
	if(isfile(I))
		L = list(I)
	else
		L = I
	src.pixel_x =  0
	O.layer = MOB_LAYER - 1
	for(var/X in L)
		O.icon = X
		for(var/i in icon_states(O.icon))
			if(findtext(i,","))
				O.icon_state = copytext(i,1,4)+((!L[X]) ? state : L[X])
				var/c = text2num(copytext(i,1,findtext(i,",")))
				O.pixel_x = 32*c
				maxx = max(maxx,text2num(copytext(i,1,findtext(i,","))))
				var/d = text2num(copytext(i,findtext(i,",")+1))
				O.pixel_y = 32*d
				src.overlays += O
	spawn del(O)
	return
atom/proc/garouga(icon/I,state)
	var
		obj/O = new()
		list/L
		maxx
	if(isfile(I))
		L = list(I)
	else
		L = I
	src.overlays = null
	src.pixel_x =  0
	O.layer = MOB_LAYER - 1
	for(var/X in L)
		O.icon = X
		for(var/i in icon_states(O.icon))
			if(findtext(i,","))
				O.icon_state = copytext(i,1,4)+((!L[X]) ? state : L[X])
				var/c = text2num(copytext(i,1,findtext(i,",")))
				O.pixel_x = 32*c
				maxx = max(maxx,text2num(copytext(i,1,findtext(i,","))))
				var/d = text2num(copytext(i,findtext(i,",")+1))
				O.pixel_y = 32*d
				src.overlays += O

	spawn del(O)
mob
	LOJAS
		Yatoshabi
			name = "Yatoshabi"
			icon = 'Mestres.dmi'
			icon_state = "Ramen"
			npc = 1
			density = 1
			DblClick()
				set src in oview(3)
				switch(input("Olá! O que você deseja comprar?", "Vendedor",text) in list ("Ramen","Ramen de Porco","Yakisoba","Miojo","Miojo do Mortuan","Nada"))
					if("Ramen")
						if(usr.dinheiro < 10)
							usr << "<b>Você precisa 10 de yens!"
						if(usr.dinheiro > 9)
							usr.dinheiro -= 10
							usr << "<b>Você está comendo Ramen!"
							usr.move = 0
							sleep(150)
							usr << "<b>Você terminou de comer! Você está recuperado!"
							usr.ko = 0
							usr.hp += 30

							usr.stamina += 30

							usr.move = 1
					if("Ramen de Porco")
						if(usr.dinheiro < 15)
							usr << "<b>Você precisa 15 de yens!"
						if(usr.dinheiro > 14)
							usr.dinheiro -= 15
							usr << "<b>Você está comendo Ramen de Porco!"
							usr.move = 0
							sleep(150)
							usr << "<b>Você terminou de comer! Você está recuperado!"
							usr.ko = 0
							usr.hp += 40

							usr.stamina += 40

							usr.move = 1
					if("Yakisoba")
						if(usr.dinheiro < 5)
							usr << "<b>Você precisa 5 de yens!"
						if(usr.dinheiro > 4)
							usr.dinheiro -= 5
							usr << "<b>Você está comendo Yakisoba!"
							usr.move = 0
							sleep(150)
							usr << "<b>Você terminou de comer! Você está recuperado!"
							usr.ko = 0
							usr.hp += 15

							usr.stamina += 15

							usr.move = 1
					if("Miojo")
						if(usr.dinheiro < 10)
							usr << "<b>Você precisa 10 de yens!"
						if(usr.dinheiro > 9)
							usr.dinheiro -= 10
							usr << "<b>Você está comendo Miojo!"
							usr.move = 0
							sleep(150)
							usr << "<b>Você terminou de comer! Você está recuperado!"
							usr.ko = 0
							usr.hp += 25

							usr.stamina += 25

							usr.move = 1
					if("Miojo do Mortuan")
						if(usr.dinheiro < 50)
							usr << "<b>Você precisa 50 de yens!"
						if(usr.dinheiro > 49)
							usr.dinheiro -= 50
							usr << "<b>Você está comendo Miojo do Mortuan!"
							usr.move = 0
							sleep(150)
							usr << "<b>Você terminou de comer! Você está recuperado!"
							usr.ko = 0
							usr.hp += 100

							usr.stamina += 100

							usr.move = 1
					if("Nada")
						return
		Saruti
			icon = 'Mestres.dmi'
			icon_state = "Comida"
			npc = 1
			density = 1
			DblClick()
				set src in oview(3)
				switch(input("Olá! O que você deseja comprar?", "Vendedor",text) in list ("Ramen","Ramen de Porco","Yakisoba","Miojo","Nada"))
					if("Ramen")
						if(usr.dinheiro < 10)
							usr << "<b>Você precisa 10 de yens!"
						if(usr.dinheiro > 9)
							usr.dinheiro -= 10
							usr << "<b>Você está comendo Ramen!"
							usr.move = 0
							sleep(150)
							usr << "<b>Você terminou de comer! Você está recuperado!"
							usr.ko = 0
							usr.hp += 15

							usr.stamina += 15

							usr.move = 1
					if("Ramen de Porco")
						if(usr.dinheiro < 15)
							usr << "<b>Você precisa 15 de yens!"
						if(usr.dinheiro > 14)
							usr.dinheiro -= 15
							usr << "<b>Você está comendo Ramen de Porco!"
							usr.move = 0
							sleep(150)
							usr << "<b>Você terminou de comer! Você está recuperado!"
							usr.ko = 0
							usr.hp += 20

							usr.stamina += 20

							usr.move = 1
					if("Yakisoba")
						if(usr.dinheiro < 5)
							usr << "<b>Você precisa 5 de yens!"
						if(usr.dinheiro > 4)
							usr.dinheiro -= 5
							usr << "<b>Você está comendo Yakisoba!"
							usr.move = 0
							sleep(150)
							usr << "<b>Você terminou de comer! Você está recuperado!"
							usr.ko = 0
							usr.hp += 10

							usr.stamina += 10

							usr.move = 1
					if("Miojo")
						if(usr.dinheiro < 10)
							usr << "<b>Você precisa 10 de yens!"
						if(usr.dinheiro > 9)
							usr.dinheiro -= 10
							usr << "<b>Você está comendo Miojo!"
							usr.move = 0
							sleep(150)
							usr << "<b>Você terminou de comer! Você está recuperado!"
							usr.ko = 0
							usr.hp += 15

							usr.stamina += 15

							usr.move = 1
					if("Nada")
						return
		Saiyuki
			icon = 'Mestres.dmi'
			icon_state = "Arma"
			npc = 1
			density = 1
			DblClick()
				set src in oview(3)
				switch(input("Olá! O que você deseja comprar?", "Vendedor",text) in list ("Shuriken","Kunai","Fumma Shuriken","Espada","Espada-Kisame","Espada-Zabuza","Foice-Hidan","Espada-Nindaime","Espada-Samurai","Arma-Asuma","Peso Iniciante","Peso Medio","Peso Avançado","Selo Explosivo","10 Agulhas","Nada"))
					if("Shuriken")
						if(usr.dinheiro < 5)
							usr << "<b>Você precisa 5 de yens!"
						if(usr.dinheiro > 4)
							usr.dinheiro -= 5
							var/c = new/obj/itens/Shuriken
							usr.contents += c
							usr << "<b>Você comprou uma Shuriken!"
					if("Kunai")
						if(usr.dinheiro < 7)
							usr << "<b>Você precisa 7 de yens!"
						if(usr.dinheiro > 6)
							usr.dinheiro -= 7
							var/c = new/obj/itens/Kunai
							usr.contents += c
							usr << "<b>Você comprou uma Kunai!"
					if("Fumma Shuriken")
						if(usr.dinheiro < 50)
							usr << "<b>Você precisa 50 de yens!"
						if(usr.dinheiro > 49)
							usr.dinheiro -= 50
							var/c = new/obj/itens/FummaShuriken
							usr.contents += c
							usr << "<b>Você comprou uma Fumma Shuriken!"
					if("Espada")
						if(usr.dinheiro < 300)
							usr << "<b>Você precisa 300 de yens!"
						if(usr.dinheiro > 299)
							usr.dinheiro -= 300
							var/c = new/obj/itens/Espada
							usr.contents += c
							usr << "<b>Você comprou uma Espada!"
					if("Espada-Kisame")
						if(usr.dinheiro < 4500)
							usr << "<b>Você precisa 4500 de yens!"
						if(usr.dinheiro > 4499)
							usr.dinheiro -= 4500
							var/c = new/obj/itens/EspadaKisame
							usr.contents += c
							usr << "<b>Você comprou uma Espada!"
					if("Espada-Zabuza")
						if(usr.dinheiro < 3500)
							usr << "<b>Você precisa 3500 de yens!"
						if(usr.dinheiro > 3499)
							usr.dinheiro -= 3500
							var/c = new/obj/itens/EspadaZabuza
							usr.contents += c
							usr << "<b>Você comprou uma Espada!"
					if("Espada-Nindaime")
						if(usr.dinheiro < 2500)
							usr << "<b>Você precisa 2500 de yens!"
						if(usr.dinheiro > 2499)
							usr.dinheiro -= 2500
							var/c = new/obj/itens/EspadaNindaime
							usr.contents += c
							usr << "<b>Você comprou uma Espada!"
					if("Espada-Samurai")
						if(usr.dinheiro < 2000)
							usr << "<b>Você precisa 2000 de yens!"
						if(usr.dinheiro > 1999)
							usr.dinheiro -= 2000
							var/c = new/obj/itens/EspadaSamurai
							usr.contents += c
							usr << "<b>Você comprou uma Espada!"
					if("Foice-Hidan")
						if(usr.dinheiro < 1500)
							usr << "<b>Você precisa 1500 de yens!"
						if(usr.dinheiro > 1499)
							usr.dinheiro -= 1500
							var/c = new/obj/itens/EspadaHidan
							usr.contents += c
							usr << "<b>Você comprou uma Foice!"
					if("Arma-Asuma")
						if(usr.dinheiro < 8000)
							usr << "<b>Você precisa 8000 de yens!"
						if(usr.dinheiro > 7999)
							usr.dinheiro -= 8000
							var/c = new/obj/itens/ArmaAsuma
							usr.contents += c
							usr << "<b>Você comprou a Arma-Asuma!"
					if("Peso Iniciante")
						if(usr.dinheiro < 100)
							usr << "<b>Você precisa 100 de yens!"
						if(usr.dinheiro > 99)
							usr.dinheiro -= 100
							var/c = new/obj/itens/Peso
							usr.contents += c
							usr << "<b>Você comprou um Peso!"
					if("Peso Medio")
						if(usr.dinheiro < 500)
							usr << "<b>Você precisa 500 de yens!"
						if(usr.dinheiro > 499)
							usr.dinheiro -= 500
							var/c = new/obj/itens/Peso2
							usr.contents += c
							usr << "<b>Você comprou um Peso!"
					if("Peso Avançado")
						if(usr.dinheiro < 10000)
							usr << "<b>Você precisa 10000 de yens!"
						if(usr.dinheiro > 9999)
							usr.dinheiro -= 10000
							var/c = new/obj/itens/Peso3
							usr.contents += c
							usr << "<b>Você comprou um Peso Avançado!"
					if("Selo Explosivo")
						if(usr.dinheiro < 250)
							usr << "<b>Você precisa 250 de yens!"
						if(usr.dinheiro > 249)
							usr.dinheiro -= 250
							var/c = new/obj/itens/Selo
							usr.contents += c
							usr << "<b>Você comprou uma Selo Explosivo!"
					if("10 Agulhas")
						if(usr.sclan == 1)
							if(usr.dinheiro < 1)
								usr << "<b>Você precisa 1 de yens!"
							if(usr.dinheiro > 0)
								usr.dinheiro -= 1
								var/c1 = new/obj/itens/Agulhas
								var/c2 = new/obj/itens/Agulhas
								var/c3 = new/obj/itens/Agulhas
								var/c4 = new/obj/itens/Agulhas
								var/c6 = new/obj/itens/Agulhas
								var/c5 = new/obj/itens/Agulhas
								var/c7 = new/obj/itens/Agulhas
								var/c8 = new/obj/itens/Agulhas
								var/c9 = new/obj/itens/Agulhas
								var/c10 = new/obj/itens/Agulhas
								usr.contents += c1
								usr.contents += c2
								usr.contents += c3
								usr.contents += c4
								usr.contents += c5
								usr.contents += c6
								usr.contents += c7
								usr.contents += c8
								usr.contents += c9
								usr.contents += c10
								usr << "<b>Você comprou 10 Agulhas!"
						if(usr.sclan == 5)
							if(usr.dinheiro < 1)
								usr << "<b>Você precisa 1 de yens!"
							if(usr.dinheiro > 0)
								usr.dinheiro -= 1
								var/c1 = new/obj/itens/Agulhas
								var/c2 = new/obj/itens/Agulhas
								var/c3 = new/obj/itens/Agulhas
								var/c4 = new/obj/itens/Agulhas
								var/c6 = new/obj/itens/Agulhas
								var/c5 = new/obj/itens/Agulhas
								var/c7 = new/obj/itens/Agulhas
								var/c8 = new/obj/itens/Agulhas
								var/c9 = new/obj/itens/Agulhas
								var/c10 = new/obj/itens/Agulhas
								usr.contents += c1
								usr.contents += c2
								usr.contents += c3
								usr.contents += c4
								usr.contents += c5
								usr.contents += c6
								usr.contents += c7
								usr.contents += c8
								usr.contents += c9
								usr.contents += c10
								usr << "<b>Você comprou 10 Agulhas!"
					if("Nada")
						return
		Mafutto
			icon = 'Mestres.dmi'
			icon_state = "konoha6"
			npc = 1
			density = 1
			DblClick()
				set src in oview(3)
				switch(input("Olá! O que você deseja comprar?", "Vendedor",text) in list ("Pergaminho do Katon Housenka No Jutsu","Pergaminho do Doton Doryu Dango No Jutsu","Pergaminho do Suimen Hokou no gyou","Pergaminho do Kinibori","Pergaminho do Konoha Shuriken No Jutsu","Pergaminho do Suiton Suihui no Jutsu","Pergaminho do Kawara Shuriken no Jutsu","Pergaminho do Pergaminho do Kage Bunshin","Nada"))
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
					if("Pergaminho do Suiton Suihui no Jutsu")
						if(usr.dinheiro < 100)
							usr << "<b>Você precisa 100 de yens!"
						if(usr.dinheiro > 99)
							usr.dinheiro -= 100
							var/c = new/obj/itens/PergaminhoSuitonSuihui
							usr.contents += c
							usr << "<b>Você comprou uma Pergaminho do Suiton Suihui No Jutsu!"
					if("Pergaminho do Kawara Shuriken no Jutsu")
						if(usr.dinheiro < 150)
							usr << "<b>Você precisa 100 de yens!"
						if(usr.dinheiro > 149)
							usr.dinheiro -= 150
							var/c = new/obj/itens/PergaminhoKawaraShuriken
							usr.contents += c
							usr << "<b>Você comprou uma Pergaminho do Kawara Shuriken No Jutsu!"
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
					if("Pergaminho do Fire Dragon No Jutsu")
						if(usr.dinheiro < 100)
							usr << "<b>Você precisa 100 de yens!"
						if(usr.dinheiro > 99)
							usr.dinheiro -= 100
							var/c = new/obj/itens/PergaminhoFireDragon
							usr.contents += c
							usr << "<b>Você comprou um Pergaminho do Fire Dragon No Jutsu!"
					if("Pergaminho do Pergaminho do Kage Bunshin")
						if(usr.dinheiro < 700)
							usr << "<b>Você precisa 700 de yens!"
						if(usr.dinheiro > 699)
							usr.dinheiro -= 700
							var/c = new/obj/itens/PergaminhoKage
							usr.contents += c
							usr << "<b>Você comprou um Pergaminho do Kage Bunshin!"
					if("Nada")
						return
						return
		Jouson
			icon = 'Mestres.dmi'
			icon_state = "suna6"
			npc = 1
			density = 1
			DblClick()
				set src in oview(3)
				switch(input("Olá! O que você deseja comprar?", "Vendedor",text) in list ("Pergaminho do Katon Housenka No Jutsu","Pergaminho do Doton Doryu Dango No Jutsu","Pergaminho do Suimen Hokou no gyou","Pergaminho do Kinibori","Pergaminho do Konoha Shuriken No Jutsu","Pergaminho do Suiton Suihui no Jutsu","Pergaminho do Kawara Shuriken no Jutsu","Pergaminho do Pergaminho do Kage Bunshin","Nada"))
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
					if("Pergaminho do Suiton Suihui no Jutsu")
						if(usr.dinheiro < 100)
							usr << "<b>Você precisa 100 de yens!"
						if(usr.dinheiro > 99)
							usr.dinheiro -= 100
							var/c = new/obj/itens/PergaminhoSuitonSuihui
							usr.contents += c
							usr << "<b>Você comprou uma Pergaminho do Suiton Suihui No Jutsu!"
					if("Pergaminho do Kawara Shuriken no Jutsu")
						if(usr.dinheiro < 150)
							usr << "<b>Você precisa 100 de yens!"
						if(usr.dinheiro > 149)
							usr.dinheiro -= 150
							var/c = new/obj/itens/PergaminhoKawaraShuriken
							usr.contents += c
							usr << "<b>Você comprou uma Pergaminho do Kawara Shuriken No Jutsu!"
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
					if("Pergaminho do Fire Dragon No Jutsu")
						if(usr.dinheiro < 100)
							usr << "<b>Você precisa 100 de yens!"
						if(usr.dinheiro > 99)
							usr.dinheiro -= 100
							var/c = new/obj/itens/PergaminhoFireDragon
							usr.contents += c
							usr << "<b>Você comprou um Pergaminho do Fire Dragon No Jutsu!"
					if("Pergaminho do Pergaminho do Kage Bunshin")
						if(usr.dinheiro < 700)
							usr << "<b>Você precisa 700 de yens!"
						if(usr.dinheiro > 699)
							usr.dinheiro -= 700
							var/c = new/obj/itens/PergaminhoKage
							usr.contents += c
							usr << "<b>Você comprou um Pergaminho do Kage Bunshin!"
					if("Nada")
						return

		Tsunade
			icon = 'medico.dmi'
			icon_state = ""
			npc = 1
			density = 1
			DblClick()
				set src in oview(3)
				if(usr.hp == usr.hpmax)
					return
				if(usr.dinheiro > 59)
					usr.dinheiro -= 60
					loop
					if(usr.hp == usr.hpmax)
						usr << "Você está recuperado!"
						return
					usr.hp += 5

					goto loop
				else
					usr << "Você precisa de 60 yens para se recuperar!"
		Cabeleleiro
			icon = 'Cabeloleiro.dmi'
			icon_state = ""
			npc = 1
			density = 1
			DblClick()
				set src in oview(2)
				switch(input("Voce Deseja Corta O Cabelo??", "Cabeleleiro",text) in list ("Raspado","Short","Spike","Longo","Medio","Longo2","Grande","Uchiha","Nara","Naruto","Playboy","Kakashi","Nenhum"))
					if("Raspado")
						usr.overt()
						usr.cabeloc = 1
						usr.hair = "raspado"
						usr.bsh = ""
						usr << "Agora Sua Careca Ta Brilhando!"
						usr.over()
						return
					if("Short")
						usr.cabelo = input("Insira Aqui O Codigo HTML da Sua Nova Cor De Cabelo Ex:Branco=#FFFFF !!") as text
						usr.overt()
						density = 1
						usr.cabeloc = 1
						usr.hair = "short"
						usr.bsh = 'hair_black_short.dmi'
						usr.invisibility = 0
						usr.over()
						return
					if("Spike")
						usr.cabelo = input("Insira Aqui O Codigo HTML da Sua Nova Cor De Cabelo Ex:Branco=#FFFFF !!") as text
						usr.overt()
						density = 1
						usr.cabeloc = 1
						usr.hair = "spikey"
						usr.bsh = 'hair_black_spikey.dmi'
						usr.invisibility = 0
						usr.over()
						return
					if("Longo")
						usr.cabelo = input("Insira Aqui O Codigo HTML da Sua Nova Cor De Cabelo Ex:Branco=#FFFFF !!") as text
						usr.overt()
						density = 1
						usr.cabeloc = 1
						usr.hair = "longo"
						usr.bsh = 'hair_black_long.dmi'
						usr.invisibility = 0
						usr.over()
						return
					if("Medio")
						usr.cabelo = input("Insira Aqui O Codigo HTML da Sua Nova Cor De Cabelo Ex:Branco=#FFFFF !!") as text
						usr.overt()
						density = 1
						usr.cabeloc = 1
						usr.hair = "medio"
						usr.bsh = 'hair_black_longs.dmi'
						usr.invisibility = 0
						usr.over()
						return
					if("Longo2")
						usr.cabelo = input("Insira Aqui O Codigo HTML da Sua Nova Cor De Cabelo Ex:Branco=#FFFFF !!") as text
						usr.overt()
						density = 1
						usr.cabeloc = 1
						usr.hair = "longo preto"
						usr.bsh = 'cabelo_pretol.dmi'
						usr.invisibility = 0
						usr.over()
						return
					if("Grande")
						usr.cabelo = input("Insira Aqui O Codigo HTML da Sua Nova Cor De Cabelo Ex:Branco=#FFFFF !!") as text
						usr.overt()
						density = 1
						usr.cabeloc = 1
						usr.hair = "show"
						usr.bsh = 'hair_show.dmi'
						usr.invisibility = 0
						usr.over()
						return
					if("Uchiha")
						usr.cabelo = input("Insira Aqui O Codigo HTML da Sua Nova Cor De Cabelo Ex:Branco=#FFFFF !!") as text
						usr.overt()
						density = 1
						usr.cabeloc = 1
						usr.hair = "uchiha"
						usr.bsh = 'cabelo_uchiha.dmi'
						usr.invisibility = 0
						usr.over()
						return
					if("Nara")
						usr.cabelo = input("Insira Aqui O Codigo HTML da Sua Nova Cor De Cabelo Ex:Branco=#FFFFF !!") as text
						usr.overt()
						density = 1
						usr.cabeloc = 1
						usr.hair = "nara"
						usr.bsh = 'cabelo_nara.dmi'
						usr.invisibility = 0
						usr.over()
						return
					if("Naruto")
						usr.cabelo = input("Insira Aqui O Codigo HTML da Sua Nova Cor De Cabelo Ex:Branco=#FFFFF !!") as text
						usr.overt()
						density = 1
						usr.cabeloc = 1
						usr.hair = "Naruto"
						usr.bsh = 'cabelo_naruto.dmi'
						usr.invisibility = 0
						usr.over()
						return
					if("Playboy")
						usr.cabelo = input("Insira Aqui O Codigo HTML da Sua Nova Cor De Cabelo Ex:Branco=#FFFFF !!") as text
						usr.overt()
						density = 1
						usr.cabeloc = 1
						usr.hair = "Playboy"
						usr.bsh = 'Playboy.dmi'
						usr.invisibility = 0
						usr.over()
						return
					if("Kakashi")
						usr.cabelo = input("Insira Aqui O Codigo HTML da Sua Nova Cor De Cabelo Ex:Branco=#FFFFF !!") as text
						usr.overt()
						density = 1
						usr.cabeloc = 1
						usr.hair = "Kakashi"
						usr.bsh = 'cabelo_kakashi.dmi'
						usr.invisibility = 0
						usr.over()
						return
					if("Nenhum")
						usr << "Voce Nao Trocou De Cabelo!"
						return

mob/NPCS
	NPC1
		icon = 'Mestres.dmi'
		icon_state = "1"
	NPC2
		icon = 'Mestres.dmi'
		icon_state = "2"
	NPC3
		icon = 'Mestres.dmi'
		icon_state = "3"
	NPC4
		icon = 'Mestres.dmi'
		icon_state = "4"
	NPC5
		icon = 'Mestres.dmi'
		icon_state = "5"
	NPC6
		icon = 'Mestres.dmi'
		icon_state = "6"
	NPC7
		icon = 'Mestres.dmi'
		icon_state = "7"
	NPC8
		icon = 'Mestres.dmi'
		icon_state = "8"
	NPC9
		icon = 'Mestres.dmi'
		icon_state = "9"
	NPC10
		icon = 'Mestres.dmi'
		icon_state = "10"
	Jounnin1
		icon = 'Mestres.dmi'
		icon_state = "konoha1"
	Jounnin2
		icon = 'Mestres.dmi'
		icon_state = "konoha2"
	Jounnin3
		icon = 'Mestres.dmi'
		icon_state = "konoha3"
	Jounnin4
		icon = 'Mestres.dmi'
		icon_state = "konoha4"
	Jounnin5
		icon = 'Mestres.dmi'
		icon_state = "suna1"
	Jounnin6
		icon = 'Mestres.dmi'
		icon_state = "suna2"
	Jounnin7
		icon = 'Mestres.dmi'
		icon_state = "suna3"
	Jounnin8
		icon = 'Mestres.dmi'
		icon_state = "nevoa1"
	Jounnin9
		icon = 'Mestres.dmi'
		icon_state = "nevoa2"
	Jounnin10
		icon = 'Mestres.dmi'
		icon_state = "nevoa3"
	New()
		spawn(60) src.Clicloandar()
	proc/Clicloandar()
		var/moverand = rand(1,4)
		if(moverand == 1)
			src.Move(locate(src.x+1,src.y,src.z))
		if(moverand == 2)
			src.Move(locate(src.x-1,src.y,src.z))
		if(moverand == 3)
			src.Move(locate(src.x,src.y+1,src.z))
		if(moverand == 4)
			src.Move(locate(src.x,src.y-1,src.z))
		spawn(100)
			src.Clicloandar()

mob/var/rhair
mob/var/ghair
mob/var/bhair
mob/var/Ohair
mob/var/rounninq