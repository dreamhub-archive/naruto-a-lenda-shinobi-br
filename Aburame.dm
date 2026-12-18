mob/var
	aprendeuKikaichuuNoJutsu
	aprendeuKikaiBushinNoJutsu
	aprendeuMushikame
	clone
	aprendeuKikaichuuArareNoJutsu
	aprendeuKikaichuuTsumojiNoJutsu
mob/NPCClan
	Kaname
		name = "Kaname"
		icon = 'Mestres.dmi'
		icon_state = "Aburame"
		DblClick()
			set src in oview(2)
			if(usr.sclan == 0 && usr.sclan == 1)
				return
			if(usr.clan != "Aburame")
				return
			var/Ninjustu = ((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos))
			if(usr.aprendeuKikaichuuNoJutsu != 1)
				if(Ninjustu < 250)
					usr << "Você é fraco!"
					return
				usr.aprendeuKikaichuuNoJutsu = 1
				usr.verbs += /mob/Aburame/verb/KikaichuuNoJutsu
				usr << "Você aprendeu Kikaichuu no Jutsu!"
				return
			if(usr.aprendeuKikaiBushinNoJutsu != 1)
				if(Ninjustu < 400)
					usr << "Você é fraco!"
					return
				usr.aprendeuKikaiBushinNoJutsu = 1
				usr.verbs += /mob/Aburame/verb/KikaiBushinNoJutsu
				usr.verbs += /mob/Aburame/verb/Desfazer
				usr << "Você aprendeu Kikai Bunshin no Jutsu!"
				return
			if(usr.aprendeuMushikame != 1)
				if(Ninjustu < 700)
					usr << "Você é fraco!"
					return
				usr.aprendeuMushikame = 1
				usr.verbs += /mob/Aburame/verb/Mushikame
				usr << "Você aprendeu Mushikame!"
				return
			if(usr.aprendeuKikaiEscudonoJutsu != 1)
				if(Ninjustu < 1000)
					usr << "Você é fraco!"
					return
				usr.aprendeuKikaiEscudonoJutsu = 1
				usr.verbs += /mob/Aburame/verb/KikaiEscudonoJutsu
				usr << "Você aprendeu Kikai Escudo no Jutsu!"
				return
			if(usr.aprendeuKikaichuuArareNoJutsu != 1)
				if(Ninjustu < 1500)
					usr << "Você é fraco!"
					return
				usr.aprendeuKikaichuuArareNoJutsu = 1
				usr.verbs += /mob/Aburame/verb/KikaichuuArareNoJutsu
				usr << "Você aprendeu Kikaichuu Arare No Jutsu!"
				return
			if(usr.aprendeuKikaichuuTsumojiNoJutsu != 1)
				if(Ninjustu < 2000)
					usr << "Você é fraco!"
					return
				usr.aprendeuKikaichuuTsumojiNoJutsu = 1
				usr.verbs += /mob/Aburame/verb/KikaichuuTsumojiNoJutsu
				usr << "Você aprendeu Kikaichuu Tsumoji No Jutsu!"
				return

mob/Aburame/verb/KikaichuuNoJutsu()
	set category = "Jutsus"
	set name="Kikaichuu No Jutsu"
	if(usr.stamina <= 5)
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.chakra <= 15)
		usr << "Você está sem chakra"
		return
	if(usr.ko == 1)
		usr << "Você está agonizado!"
		return
	if(usr.antiflood == 1)
		spawn(20)
			usr.antiflood = 0
		return
	usr.antiflood = 1
	usr.chakra -= 15
	usr.stamina -= 5
	usr.icon_state = "selo"
	usr.overlays += /obj/selos/concentrando
	sleep(3)
	usr.overlays -= /obj/selos/concentrando
	usr.icon_state = ""
	usr.stamina -= rand(30)
	usr.chakra -= rand(50)
	view(10) << "[usr.name] falou:<font color=red><b>Kikaichuu no Jutsu!"
	if(((VelocidadePontos + ControlePontos + InteligenciaPontos)) < 150)
		return
	var/list/menux = new()
	for(var/mob/personagens/T in view(10))
		menux += T
	menux -= usr
	menux += "Nada"
	var/mob/M = input("Aburame", "Jutsus") in menux
	if(M == "Nada")
		return
	else
		var/teste = rand(1,3)
		if(teste == 1)
			M.chakra -= rand(80)
			var/dano3 = rand(50)
			M.hp -= dano3
			s_damage(M,dano3,"black")
			usr << "Você acertou os insetos!"
			M.overlays += /obj/Aburame/Kikai
			sleep(10)
			M.overlays -= /obj/Aburame/Kikai
			usr.antiflood = 0
			var/mob/i = new/obj/Aburame/insetos(locate(usr.x-1,usr.y,usr.z))
			walk_to(i,locate(M.x,M.y,M.z))
			sleep(30)
			del(i)
		else
			usr << "Você errou!"
			usr.antiflood = 0
obj/Aburame
	insetos
		icon = 'taca_baygon.dmi'
		icon_state = ""
		density = 0
		layer = MOB_LAYER + 1000
obj/Aburame
	Kikai
		icon = 'kikaibushin.dmi'
		icon_state = ""
		density = 1
mob/var
	kikai
mob/Aburame/verb/KikaiBushinNoJutsu()
	set category = "Jutsus"
	set name="Kikai Bushin No Jutsu"
	if(usr.stamina <= 5)
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.chakra <= 30)
		usr << "Você está sem chakra"
		return
	if(usr.ko == 1)
		usr << "Você está agonizado!"
		return
	if(usr.kikai == 1)
		usr << "Você já está usando essa tecnica!"
		return
	usr.chakra -= 30
	usr.stamina -= 5
	usr.icon_state = "selo"
	usr.overlays += /obj/selos/concentrando
	sleep(3)
	usr.overlays -= /obj/selos/concentrando
	usr.overlays += /obj/fumaca/fumaca
	spawn(5)
	usr.overlays -= /obj/fumaca/fumaca
	usr.icon_state = ""
	view(10) << "[usr.name] falou:<font color=red><b>Kikai Bushin No Jutsu!"
	if(((VelocidadePontos + ControlePontos + InteligenciaPontos)) < 200)
		return
	usr.kikai = 1
	var/mob/t = new/mob/personagens/clone2(locate(usr.x-1,usr.y,usr.z))
	t.overlays += /obj/Aburame/Kikai
	sleep(20)
	t.icon = usr.icon
	t.overlays = usr.overlays
	t.name = usr.name
	t.kikai = 1
	t.dono = usr
	usr.verbs += /mob/Aburame/verb/Norte
	usr.verbs += /mob/Aburame/verb/Sul
	usr.verbs += /mob/Aburame/verb/Leste
	usr.verbs += /mob/Aburame/verb/Oeste
	usr.verbs += /mob/Aburame/verb/Desfazer
	usr.verbs += /mob/Aburame/verb/Atacar
mob/Aburame
	verb/Atacar()
		set category = "Kikaichuu"
		set name="Atacar"
		for(var/mob/personagens/clone2/T in oview(50))
			if(T.dono == usr)
				for(var/mob/personagens/M in oview(1,T))
					if(T.dir == 1 && M.y == T.y+1 && M.x == T.x)
						if(M.ko == 1)
							return
						flick("sparfury",T)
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
							M.hp -= round(dano3)
							s_damage(M,dano3,"black")
							M.KO()
					if(T.dir == 2 && M.y == T.y-1 && M.x == T.x)
						if(M.ko == 1)
							return
						flick("sparfury",T)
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
							M.hp -= round(dano3)
							s_damage(M,dano3,"black")
							M.KO()
					if(T.dir == 4 && M.x == T.x+1 && M.y == T.y)
						if(M.ko == 1)
							return
						flick("sparfury",T)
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
							M.hp -= round(dano3)
							s_damage(M,dano3,"black")
							M.KO()
					if(T.dir == 8 && M.x == T.x-1 && M.y == T.y)
						if(M.ko == 1)
							return
						flick("sparfury",T)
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
							M.hp -= round(dano3)
							s_damage(M,dano3,"black")
							M.KO()
mob/Aburame/verb/Norte()
	set category = "Kikaichuu"
	set name="Norte"
	for(var/mob/personagens/clone2/M in world)
		if(M.kikai == 1)
			if(M.dono == usr)
				M.Move(locate(M.x,M.y+1,M.z))
mob/Aburame/verb/Sul()
	set category = "Kikaichuu"
	set name="Sul"
	for(var/mob/personagens/clone2/M in world)
		if(M.kikai == 1)
			if(M.dono == usr)
				M.Move(locate(M.x,M.y-1,M.z))
mob/Aburame/verb/Leste()
	set category = "Kikaichuu"
	set name="Leste"
	for(var/mob/personagens/clone2/M in world)
		if(M.kikai == 1)
			if(M.dono == usr)
				M.Move(locate(M.x+1,M.y,M.z))
mob/Aburame/verb/Oeste()
	set category = "Kikaichuu"
	set name="Oeste"
	for(var/mob/personagens/clone2/M in world)
		if(M.kikai == 1)
			if(M.dono == usr)
				M.Move(locate(M.x-1,M.y,M.z))
mob/Aburame/verb/Desfazer()
	set category = "Kikaichuu"
	set name="Desfazer"
	if(usr.kikai == 1)
		usr.verbs -= /mob/Aburame/verb/Norte
		usr.verbs -= /mob/Aburame/verb/Sul
		usr.verbs -= /mob/Aburame/verb/Leste
		usr.verbs -= /mob/Aburame/verb/Oeste
		usr.verbs -= /mob/Aburame/verb/Desfazer
		usr.kikai = 0
	for(var/mob/personagens/clone2/M in world)
		if(M.kikai == 1)
			if(M.dono == usr)
				del(M)
				usr.verbs -= /mob/Aburame/verb/Norte
				usr.verbs -= /mob/Aburame/verb/Sul
				usr.verbs -= /mob/Aburame/verb/Leste
				usr.verbs -= /mob/Aburame/verb/Oeste
				usr.verbs -= /mob/Aburame/verb/Desfazer
				usr.kikai = 0
mob/mushi
	mushi1
		icon = 'Mushikame.dmi'
		icon_state = "1"
		density = 1
	mushi2
		icon = 'Mushikame.dmi'
		icon_state = "2"
		density = 1
	mushi3
		icon = 'Mushikame.dmi'
		icon_state = "3"
		density = 1
	mushi4
		icon = 'Mushikame.dmi'
		icon_state = "4"
		density = 1
	mushi5
		icon = 'Mushikame.dmi'
		icon_state = "5"
		density = 1
	mushi6
		icon = 'Mushikame.dmi'
		icon_state = "6"
		density = 1
	mushi7
		icon = 'Mushikame.dmi'
		icon_state = "7"
		density = 1
	mushi8
		icon = 'Mushikame.dmi'
		icon_state = "8"
		density = 1
	mushi9
		icon = 'Mushikame.dmi'
		icon_state = "9"
		density = 1
mob/Aburame/verb/Mushikame()
	set category = "Jutsus"
	set name="Mushikame No Jutsu"
	if(usr.stamina <= 5)
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.chakra <= 40)
		usr << "Você está sem chakra"
		return
	if(usr.ko == 1)
		usr << "Você está agonizado!"
		return
	if(usr.antiflood == 1)
		spawn(20)
			usr.antiflood = 0
		return
	if(((VelocidadePontos + ControlePontos + InteligenciaPontos)) < 200)
		return
	usr.antiflood = 1
	usr.move = 0
	usr.chakra -= 40
	usr.icon_state = "selo"
	usr.overlays += /obj/selos/concentrando
	sleep(3)
	usr.overlays -= /obj/selos/concentrando
	usr.icon_state = ""
	view(10) << "[usr.name] falou:<font color=red><b>Mushikame No Jutsu!"
	var/mob/mushi1 = new/mob/mushi/mushi1(locate(usr.x-1,usr.y+1,usr.z))
	var/mob/mushi2 = new/mob/mushi/mushi2(locate(usr.x,usr.y+1,usr.z))
	var/mob/mushi3 = new/mob/mushi/mushi3(locate(usr.x+1,usr.y+1,usr.z))
	var/mob/mushi4 = new/mob/mushi/mushi4(locate(usr.x-1,usr.y,usr.z))
	var/mob/mushi5 = new/mob/mushi/mushi5(locate(usr.x,usr.y,usr.z))
	var/mob/mushi6 = new/mob/mushi/mushi6(locate(usr.x+1,usr.y,usr.z))
	var/mob/mushi7 = new/mob/mushi/mushi7(locate(usr.x-1,usr.y-1,usr.z))
	var/mob/mushi8 = new/mob/mushi/mushi8(locate(usr.x,usr.y-1,usr.z))
	var/mob/mushi9 = new/mob/mushi/mushi9(locate(usr.x+1,usr.y-1,usr.z))
	spawn(120)
		usr.move = 1
		usr.antiflood = 1
		del(mushi1)
		del(mushi2)
		del(mushi3)
		del(mushi4)
		del(mushi5)
		del(mushi6)
		del(mushi7)
		del(mushi8)
		del(mushi9)
obj/aburame
	escudo
		icon = 'aburameescudo.dmi'
		icon_state = ""
		layer = MOB_LAYER + 10

mob/Aburame/verb/KikaiEscudonoJutsu()
	set category = "Jutsus"
	set name="Kikai Escudo no Jutsu"
	if(usr.stamina <= 5)
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.chakra <= 15)
		usr << "Você está sem chakra"
		return
	if(usr.ko == 1)
		usr << "Você está agonizado!"
		return
	if(usr.escudo == 1)
		usr.overlays -= /obj/aburame/escudo
		usr.escudo = 0
		usr << "Escudo removido"
		return
	if(usr.antiflood == 1)
		spawn(20)
			usr.antiflood = 0
		return
	usr.antiflood = 1
	usr.chakra -= 15
	usr.stamina -= 5
	usr.icon_state = "selo"
	usr.overlays += /obj/selos/concentrando
	sleep(3)
	usr.overlays -= /obj/selos/concentrando
	usr.icon_state = ""
	usr.stamina -= rand(5)
	usr.chakra -= rand(15)
	view(10) << "[usr.name] falou:<font color=red><b>Kikai Escudo no Jutsu!"
	if(((VelocidadePontos + ControlePontos + InteligenciaPontos)) < 150)
		usr.antiflood = 0
		return
	usr.escudo = 1
	usr.overlays += /obj/aburame/escudo
	usr.antiflood = 0
	spawn(600)
		usr.escudo = 0
		usr.overlays -= /obj/aburame/escudo

mob/Aburame/verb/KikaichuuArareNoJutsu()
	set category = "Jutsus"
	set name="Kikaichuu Arare no Jutsu"
	if(usr.stamina <= 50)
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.chakra <= 70)
		usr << "Você está sem chakra"
		return
	if(usr.ko == 1)
		usr << "Você está agonizado!"
		return
	usr.stamina -= 80
	usr.chakra -= 200
	usr.antiflood = 1
	usr.icon_state = "selo"
	usr.overlays += /obj/selos/concentrando
	sleep(3)
	usr.overlays -= /obj/selos/concentrando
	usr.icon_state = ""
	view(10) << "[usr.name] falou:<font color=red><b>Kikaichuu Arare no Jutsu!"
	if(((ControlePontos + InteligenciaPontos + FolegoPontos)) < 450)
		var/randomkh = rand(1,2)
		if(randomkh == 1)
			if(usr.dir == 1)
				var/mob/doryu = new/mob/Aburame/Kikaichuarare1(locate(usr.x,usr.y,usr.z))
				doryu.dono = usr
				if(usr.usandoSuimen == 1)
					doryu.usandoSuimen = 1
				walk(doryu,NORTH,1)
				spawn(150)
					del doryu
			if(usr.dir == 2)
				var/mob/doryu = new/mob/Aburame/Kikaichuarare2(locate(usr.x,usr.y,usr.z))
				doryu.dono = usr
				if(usr.usandoSuimen == 1)
					doryu.usandoSuimen = 1
				walk(doryu,SOUTH,1)
				spawn(150)
					del doryu
			if(usr.dir == 4)
				var/mob/doryu = new/mob/Aburame/Kikaichuarare3(locate(usr.x,usr.y,usr.z))
				doryu.dono = usr
				if(usr.usandoSuimen == 1)
					doryu.usandoSuimen = 1
				walk(doryu,EAST,1)
				spawn(150)
					del doryu
			if(usr.dir == 8)
				var/mob/doryu = new/mob/Aburame/Kikaichuarare4(locate(usr.x,usr.y,usr.z))
				doryu.dono = usr
				if(usr.usandoSuimen == 1)
					doryu.usandoSuimen = 1
				walk(doryu,WEST,1)
				spawn(150)
					del doryu
		else
			return
	else
		if(usr.dir == 1)
			var/mob/doryu = new/mob/Aburame/Kikaichuarare1(locate(usr.x,usr.y,usr.z))
			doryu.dono = usr
			if(usr.usandoSuimen == 1)
				doryu.usandoSuimen = 1
			walk(doryu,NORTH,1)
			spawn(150)
				del doryu
		if(usr.dir == 2)
			var/mob/doryu = new/mob/Aburame/Kikaichuarare2(locate(usr.x,usr.y,usr.z))
			doryu.dono = usr
			if(usr.usandoSuimen == 1)
				doryu.usandoSuimen = 1
			walk(doryu,SOUTH,1)
			spawn(150)
				del doryu
		if(usr.dir == 4)
			var/mob/doryu = new/mob/Aburame/Kikaichuarare3(locate(usr.x,usr.y,usr.z))
			doryu.dono = usr
			if(usr.usandoSuimen == 1)
				doryu.usandoSuimen = 1
			walk(doryu,EAST,1)
			spawn(150)
				del doryu
		if(usr.dir == 8)
			var/mob/doryu = new/mob/Aburame/Kikaichuarare4(locate(usr.x,usr.y,usr.z))
			doryu.dono = usr
			if(usr.usandoSuimen == 1)
				doryu.usandoSuimen = 1
			walk(doryu,WEST,1)
			spawn(150)
				del doryu



mob/Aburame
	Kikaichuarare1
		icon = 'kikaichuarare.dmi'
		icon_state = ""
		density = 1
		dir = 1
		Bump(atom/movable/O)
			if(istype(O, /mob/Kaiten))
				if(usr.y > O.y || usr.dir == 2)
					usr.Move(locate(usr.x-1,usr.y,usr.z))
				if(usr.y < O.y || usr.dir == 1)
					usr.Move(locate(usr.x+1,usr.y,usr.z))
				if(usr.x > O.x || usr.dir == 8)
					usr.Move(locate(usr.x,usr.y+1,usr.z))
				if(usr.x < O.x || usr.dir == 4)
					usr.Move(locate(usr.x,usr.y-1,usr.z))
				return
			if(istype(O, /turf))
				del(usr)
				return
			if(O.golpeado == 1)
				if(O == dono)
					return
				else
					if(O.HakkeshouKaiten == 1)
						if(usr.y > O.y || usr.dir == 2)
							usr.Move(locate(usr.x-1,usr.y,usr.z))
						if(usr.y < O.y || usr.dir == 1)
							usr.Move(locate(usr.x+1,usr.y,usr.z))
						if(usr.x > O.x || usr.dir == 8)
							usr.Move(locate(usr.x,usr.y+1,usr.z))
						if(usr.x < O.x || usr.dir == 4)
							usr.Move(locate(usr.x,usr.y-1,usr.z))
						return
					if(O.usandoSharingan1 == 1 || O.usandoSharingan2 == 1 || O.usandoSharingan3 == 1)
						if(O.VelocidadePontos > usr.dono.VelocidadePontos)
							if(O.usandoSharingan1 == 1)
								var/randoms = rand(1,2)
								if(randoms == 1)
									if(usr.y > O.y || usr.dir == 2)
										O.Move(locate(O.x-1,O.y,O.z))
										sleep(20)
										del(usr)
									if(usr.y < O.y || usr.dir == 1)
										O.Move(locate(O.x+1,O.y,O.z))
										sleep(20)
										del(usr)
									if(usr.x > O.x || usr.dir == 8)
										O.Move(locate(O.x,O.y+1,O.z))
										sleep(10)
										del(usr)
									if(usr.x < O.x || usr.dir == 4)
										O.Move(locate(O.x,O.y-1,O.z))
										sleep(20)
										del(usr)
								else
							if(O.usandoSharingan2 == 1)
								if(usr.y > O.y || usr.dir == 2)
									O.Move(locate(O.x-1,O.y,O.z))
									sleep(20)
									del(usr)
								if(usr.y < O.y || usr.dir == 1)
									O.Move(locate(O.x+1,O.y,O.z))
									sleep(20)
									del(usr)
								if(usr.x > O.x || usr.dir == 8)
									O.Move(locate(O.x,O.y+1,O.z))
									sleep(10)
									del(usr)
								if(usr.x < O.x || usr.dir == 4)
									O.Move(locate(O.x,O.y-1,O.z))
									sleep(20)
									del(usr)
								return
						else
							var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ControlePontos + usr.dono.InteligenciaPontos)/50)
							var/dano2 = round((usr.dono.VelocidadePontos / 10))
							var/dano = (dano1 * dano2)
							if(dano > 200)
								O.chakra -= O.chakra/2
								O.hp -= dano
								s_damage(O,200,"black")
								del(usr)
								KO(O)
								return
							O.hp -= dano
							s_damage(O,dano,"black")
							del(usr)
							KO(O)
					else
						var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ControlePontos + usr.dono.InteligenciaPontos)/50)
						var/dano2 = round((usr.dono.VelocidadePontos / 10))
						var/dano = (dano1 * dano2)
						if(dano > 200)
							O.chakra -= O.chakra/2
							O.hp -= dano
							s_damage(O,200,"black")
							del(usr)
							KO(O)
							return
						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/Aburame
	Kikaichuarare2
		icon = 'kikaichuarare.dmi'
		icon_state = ""
		density = 1
		dir = 2
		Bump(atom/movable/O)
			if(istype(O, /mob/Kaiten))
				if(usr.y > O.y || usr.dir == 2)
					usr.Move(locate(usr.x-1,usr.y,usr.z))
				if(usr.y < O.y || usr.dir == 1)
					usr.Move(locate(usr.x+1,usr.y,usr.z))
				if(usr.x > O.x || usr.dir == 8)
					usr.Move(locate(usr.x,usr.y+1,usr.z))
				if(usr.x < O.x || usr.dir == 4)
					usr.Move(locate(usr.x,usr.y-1,usr.z))
				return
			if(istype(O, /turf))
				del(usr)
				return
			if(O.golpeado == 1)
				if(O == dono)
					return
				else
					if(O.HakkeshouKaiten == 1)
						if(usr.y > O.y || usr.dir == 2)
							usr.Move(locate(usr.x-1,usr.y,usr.z))
						if(usr.y < O.y || usr.dir == 1)
							usr.Move(locate(usr.x+1,usr.y,usr.z))
						if(usr.x > O.x || usr.dir == 8)
							usr.Move(locate(usr.x,usr.y+1,usr.z))
						if(usr.x < O.x || usr.dir == 4)
							usr.Move(locate(usr.x,usr.y-1,usr.z))
						return
					if(O.usandoSharingan1 == 1 || O.usandoSharingan2 == 1 || O.usandoSharingan3 == 1)
						if(O.VelocidadePontos > usr.dono.VelocidadePontos)
							if(O.usandoSharingan1 == 1)
								var/randoms = rand(1,2)
								if(randoms == 1)
									if(usr.y > O.y || usr.dir == 2)
										O.Move(locate(O.x-1,O.y,O.z))
										sleep(20)
										del(usr)
									if(usr.y < O.y || usr.dir == 1)
										O.Move(locate(O.x+1,O.y,O.z))
										sleep(20)
										del(usr)
									if(usr.x > O.x || usr.dir == 8)
										O.Move(locate(O.x,O.y+1,O.z))
										sleep(10)
										del(usr)
									if(usr.x < O.x || usr.dir == 4)
										O.Move(locate(O.x,O.y-1,O.z))
										sleep(20)
										del(usr)
								else
							if(O.usandoSharingan2 == 1)
								if(usr.y > O.y || usr.dir == 2)
									O.Move(locate(O.x-1,O.y,O.z))
									sleep(20)
									del(usr)
								if(usr.y < O.y || usr.dir == 1)
									O.Move(locate(O.x+1,O.y,O.z))
									sleep(20)
									del(usr)
								if(usr.x > O.x || usr.dir == 8)
									O.Move(locate(O.x,O.y+1,O.z))
									sleep(10)
									del(usr)
								if(usr.x < O.x || usr.dir == 4)
									O.Move(locate(O.x,O.y-1,O.z))
									sleep(20)
									del(usr)
								return
						else
							var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ControlePontos + usr.dono.InteligenciaPontos)/50)
							var/dano2 = round((usr.dono.VelocidadePontos / 10))
							var/dano = (dano1 * dano2)
							if(dano > 200)
								O.chakra -= O.chakra/2
								O.hp -= dano
								s_damage(O,200,"black")
								del(usr)
								KO(O)
								return
							s_damage(O,dano,"black")
							del(usr)
							KO(O)
					else
						var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ControlePontos + usr.dono.InteligenciaPontos)/50)
						var/dano2 = round((usr.dono.VelocidadePontos / 10))
						var/dano = (dano1 * dano2)
						if(dano > 200)
							O.chakra -= O.chakra/2
							O.hp -= dano
							s_damage(O,200,"black")
							del(usr)
							KO(O)
							return
						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/Aburame
	Kikaichuarare3
		icon = 'kikaichuarare.dmi'
		icon_state = ""
		density = 1
		dir = 4
		Bump(atom/movable/O)
			if(istype(O, /mob/Kaiten))
				if(usr.y > O.y || usr.dir == 2)
					usr.Move(locate(usr.x-1,usr.y,usr.z))
				if(usr.y < O.y || usr.dir == 1)
					usr.Move(locate(usr.x+1,usr.y,usr.z))
				if(usr.x > O.x || usr.dir == 8)
					usr.Move(locate(usr.x,usr.y+1,usr.z))
				if(usr.x < O.x || usr.dir == 4)
					usr.Move(locate(usr.x,usr.y-1,usr.z))
				return
			if(istype(O, /turf))
				del(usr)
				return
			if(O.golpeado == 1)
				if(O == dono)
					return
				else
					if(O.HakkeshouKaiten == 1)
						if(usr.y > O.y || usr.dir == 2)
							usr.Move(locate(usr.x-1,usr.y,usr.z))
						if(usr.y < O.y || usr.dir == 1)
							usr.Move(locate(usr.x+1,usr.y,usr.z))
						if(usr.x > O.x || usr.dir == 8)
							usr.Move(locate(usr.x,usr.y+1,usr.z))
						if(usr.x < O.x || usr.dir == 4)
							usr.Move(locate(usr.x,usr.y-1,usr.z))
						return
					if(O.usandoSharingan1 == 1 || O.usandoSharingan2 == 1 || O.usandoSharingan3 == 1)
						if(O.VelocidadePontos > usr.dono.VelocidadePontos)
							if(O.usandoSharingan1 == 1)
								var/randoms = rand(1,2)
								if(randoms == 1)
									if(usr.y > O.y || usr.dir == 2)
										O.Move(locate(O.x-1,O.y,O.z))
										sleep(20)
										del(usr)
									if(usr.y < O.y || usr.dir == 1)
										O.Move(locate(O.x+1,O.y,O.z))
										sleep(20)
										del(usr)
									if(usr.x > O.x || usr.dir == 8)
										O.Move(locate(O.x,O.y+1,O.z))
										sleep(10)
										del(usr)
									if(usr.x < O.x || usr.dir == 4)
										O.Move(locate(O.x,O.y-1,O.z))
										sleep(20)
										del(usr)
								else
							if(O.usandoSharingan2 == 1)
								if(usr.y > O.y || usr.dir == 2)
									O.Move(locate(O.x-1,O.y,O.z))
									sleep(20)
									del(usr)
								if(usr.y < O.y || usr.dir == 1)
									O.Move(locate(O.x+1,O.y,O.z))
									sleep(20)
									del(usr)
								if(usr.x > O.x || usr.dir == 8)
									O.Move(locate(O.x,O.y+1,O.z))
									sleep(10)
									del(usr)
								if(usr.x < O.x || usr.dir == 4)
									O.Move(locate(O.x,O.y-1,O.z))
									sleep(20)
									del(usr)
								return
						else
							var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ControlePontos + usr.dono.InteligenciaPontos)/50)
							var/dano2 = round((usr.dono.VelocidadePontos / 10))
							var/dano = (dano1 * dano2)
							if(dano > 200)
								O.chakra -= O.chakra/2
								O.hp -= dano
								s_damage(O,200,"black")
								del(usr)
								KO(O)
								return
							s_damage(O,dano,"black")
							del(usr)
							KO(O)
					else
						var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ControlePontos + usr.dono.InteligenciaPontos)/50)
						var/dano2 = round((usr.dono.VelocidadePontos / 10))
						var/dano = (dano1 * dano2)
						if(dano > 200)
							O.chakra -= O.chakra/2
							O.hp -= dano
							s_damage(O,200,"black")
							del(usr)
							KO(O)
							return
						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/Aburame
	Kikaichuarare4
		icon = 'kikaichuarare.dmi'
		icon_state = ""
		density = 1
		dir = 8
		Bump(atom/movable/O)
			if(istype(O, /mob/Kaiten))
				if(usr.y > O.y || usr.dir == 2)
					usr.Move(locate(usr.x-1,usr.y,usr.z))
				if(usr.y < O.y || usr.dir == 1)
					usr.Move(locate(usr.x+1,usr.y,usr.z))
				if(usr.x > O.x || usr.dir == 8)
					usr.Move(locate(usr.x,usr.y+1,usr.z))
				if(usr.x < O.x || usr.dir == 4)
					usr.Move(locate(usr.x,usr.y-1,usr.z))
				return
			if(istype(O, /turf))
				del(usr)
				return
			if(O.golpeado == 1)
				if(O == dono)
					return
				else
					if(O.HakkeshouKaiten == 1)
						if(usr.y > O.y || usr.dir == 2)
							usr.Move(locate(usr.x-1,usr.y,usr.z))
						if(usr.y < O.y || usr.dir == 1)
							usr.Move(locate(usr.x+1,usr.y,usr.z))
						if(usr.x > O.x || usr.dir == 8)
							usr.Move(locate(usr.x,usr.y+1,usr.z))
						if(usr.x < O.x || usr.dir == 4)
							usr.Move(locate(usr.x,usr.y-1,usr.z))
						return
					if(O.usandoSharingan1 == 1 || O.usandoSharingan2 == 1 || O.usandoSharingan3 == 1)
						if(O.VelocidadePontos > usr.dono.VelocidadePontos)
							if(O.usandoSharingan1 == 1)
								var/randoms = rand(1,2)
								if(randoms == 1)
									if(usr.y > O.y || usr.dir == 2)
										O.Move(locate(O.x-1,O.y,O.z))
										sleep(20)
										del(usr)
									if(usr.y < O.y || usr.dir == 1)
										O.Move(locate(O.x+1,O.y,O.z))
										sleep(20)
										del(usr)
									if(usr.x > O.x || usr.dir == 8)
										O.Move(locate(O.x,O.y+1,O.z))
										sleep(10)
										del(usr)
									if(usr.x < O.x || usr.dir == 4)
										O.Move(locate(O.x,O.y-1,O.z))
										sleep(20)
										del(usr)
								else
							if(O.usandoSharingan2 == 1)
								if(usr.y > O.y || usr.dir == 2)
									O.Move(locate(O.x-1,O.y,O.z))
									sleep(20)
									del(usr)
								if(usr.y < O.y || usr.dir == 1)
									O.Move(locate(O.x+1,O.y,O.z))
									sleep(20)
									del(usr)
								if(usr.x > O.x || usr.dir == 8)
									O.Move(locate(O.x,O.y+1,O.z))
									sleep(10)
									del(usr)
								if(usr.x < O.x || usr.dir == 4)
									O.Move(locate(O.x,O.y-1,O.z))
									sleep(20)
									del(usr)
								return
						else
							var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ControlePontos + usr.dono.InteligenciaPontos)/50)
							var/dano2 = round((usr.dono.VelocidadePontos / 10))
							var/dano = (dano1 * dano2)
							if(dano > 200)
								O.chakra -= O.chakra/2
								O.hp -= dano
								s_damage(O,200,"black")
								del(usr)
								KO(O)
								return
							s_damage(O,dano,"black")
							del(usr)
							KO(O)
					else
						var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ControlePontos + usr.dono.InteligenciaPontos)/50)
						var/dano2 = round((usr.dono.VelocidadePontos / 10))
						var/dano = (dano1 * dano2)
						if(dano > 200)
							O.chakra -= O.chakra/2
							O.hp -= dano
							s_damage(O,200,"black")
							del(usr)
							KO(O)
							return
						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)

mob/Aburame/verb/KikaichuuTsumojiNoJutsu()
	set category = "Jutsus"
	set name="Kikaichuu Tsumoji no Jutsu"
	if(usr.stamina <= 100)
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.chakra <= 150)
		usr << "Você está sem chakra"
		return
	if(usr.ko == 1)
		usr << "Você está agonizado!"
		return
	usr.stamina -= 80
	usr.chakra -= 200
	usr.antiflood = 1
	usr.icon_state = "selo"
	usr.overlays += /obj/selos/concentrando
	sleep(3)
	usr.overlays -= /obj/selos/concentrando
	usr.icon_state = ""
	view(10) << "[usr.name] falou:<font color=red><b>Kikaichuu Tsumoji no Jutsu!"
	if(((ControlePontos + InteligenciaPontos + FolegoPontos)) < 550)
		var/randomkh = rand(1,2)
		if(randomkh == 1)
			if(usr.dir == 1)
				var/mob/doryu = new/mob/Aburame/Kikaichutsumoji1(locate(usr.x,usr.y,usr.z))
				doryu.dono = usr
				if(usr.usandoSuimen == 1)
					doryu.usandoSuimen = 1
				walk(doryu,NORTH,1)
				spawn(150)
					del doryu
			if(usr.dir == 2)
				var/mob/doryu = new/mob/Aburame/Kikaichutsumoji2(locate(usr.x,usr.y,usr.z))
				doryu.dono = usr
				if(usr.usandoSuimen == 1)
					doryu.usandoSuimen = 1
				walk(doryu,SOUTH,1)
				spawn(150)
					del doryu
			if(usr.dir == 4)
				var/mob/doryu = new/mob/Aburame/Kikaichutsumoji3(locate(usr.x,usr.y,usr.z))
				doryu.dono = usr
				if(usr.usandoSuimen == 1)
					doryu.usandoSuimen = 1
				walk(doryu,EAST,1)
				spawn(150)
					del doryu
			if(usr.dir == 8)
				var/mob/doryu = new/mob/Aburame/Kikaichutsumoji4(locate(usr.x,usr.y,usr.z))
				doryu.dono = usr
				if(usr.usandoSuimen == 1)
					doryu.usandoSuimen = 1
				walk(doryu,WEST,1)
				spawn(150)
					del doryu
		else
			return
	else
		if(usr.dir == 1)
			var/mob/doryu = new/mob/Aburame/Kikaichutsumoji1(locate(usr.x,usr.y,usr.z))
			doryu.dono = usr
			if(usr.usandoSuimen == 1)
				doryu.usandoSuimen = 1
			walk(doryu,NORTH,1)
			spawn(150)
				del doryu
		if(usr.dir == 2)
			var/mob/doryu = new/mob/Aburame/Kikaichutsumoji2(locate(usr.x,usr.y,usr.z))
			doryu.dono = usr
			if(usr.usandoSuimen == 1)
				doryu.usandoSuimen = 1
			walk(doryu,SOUTH,1)
			spawn(150)
				del doryu
		if(usr.dir == 4)
			var/mob/doryu = new/mob/Aburame/Kikaichutsumoji3(locate(usr.x,usr.y,usr.z))
			doryu.dono = usr
			if(usr.usandoSuimen == 1)
				doryu.usandoSuimen = 1
			walk(doryu,EAST,1)
			spawn(150)
				del doryu
		if(usr.dir == 8)
			var/mob/doryu = new/mob/Aburame/Kikaichutsumoji4(locate(usr.x,usr.y,usr.z))
			doryu.dono = usr
			if(usr.usandoSuimen == 1)
				doryu.usandoSuimen = 1
			walk(doryu,WEST,1)
			spawn(150)
				del doryu



mob/Aburame
	Kikaichutsumoji1
		icon = 'tsumoji.dmi'
		icon_state = ""
		density = 1
		dir = 1
		Bump(atom/movable/O)
			if(istype(O, /mob/Kaiten))
				if(usr.y > O.y || usr.dir == 2)
					usr.Move(locate(usr.x-1,usr.y,usr.z))
				if(usr.y < O.y || usr.dir == 1)
					usr.Move(locate(usr.x+1,usr.y,usr.z))
				if(usr.x > O.x || usr.dir == 8)
					usr.Move(locate(usr.x,usr.y+1,usr.z))
				if(usr.x < O.x || usr.dir == 4)
					usr.Move(locate(usr.x,usr.y-1,usr.z))
				return
			if(istype(O, /turf))
				del(usr)
				return
			if(O.golpeado == 1)
				if(O == dono)
					return
				else
					if(O.HakkeshouKaiten == 1)
						if(usr.y > O.y || usr.dir == 2)
							usr.Move(locate(usr.x-1,usr.y,usr.z))
						if(usr.y < O.y || usr.dir == 1)
							usr.Move(locate(usr.x+1,usr.y,usr.z))
						if(usr.x > O.x || usr.dir == 8)
							usr.Move(locate(usr.x,usr.y+1,usr.z))
						if(usr.x < O.x || usr.dir == 4)
							usr.Move(locate(usr.x,usr.y-1,usr.z))
						return
					if(O.usandoSharingan1 == 1 || O.usandoSharingan2 == 1 || O.usandoSharingan3 == 1)
						if(O.VelocidadePontos > usr.dono.VelocidadePontos)
							if(O.usandoSharingan1 == 1)
								var/randoms = rand(1,2)
								if(randoms == 1)
									if(usr.y > O.y || usr.dir == 2)
										O.Move(locate(O.x-1,O.y,O.z))
										sleep(20)
										del(usr)
									if(usr.y < O.y || usr.dir == 1)
										O.Move(locate(O.x+1,O.y,O.z))
										sleep(20)
										del(usr)
									if(usr.x > O.x || usr.dir == 8)
										O.Move(locate(O.x,O.y+1,O.z))
										sleep(10)
										del(usr)
									if(usr.x < O.x || usr.dir == 4)
										O.Move(locate(O.x,O.y-1,O.z))
										sleep(20)
										del(usr)
								else
							if(O.usandoSharingan2 == 1)
								if(usr.y > O.y || usr.dir == 2)
									O.Move(locate(O.x-1,O.y,O.z))
									sleep(20)
									del(usr)
								if(usr.y < O.y || usr.dir == 1)
									O.Move(locate(O.x+1,O.y,O.z))
									sleep(20)
									del(usr)
								if(usr.x > O.x || usr.dir == 8)
									O.Move(locate(O.x,O.y+1,O.z))
									sleep(10)
									del(usr)
								if(usr.x < O.x || usr.dir == 4)
									O.Move(locate(O.x,O.y-1,O.z))
									sleep(20)
									del(usr)
								return
						else
							var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ControlePontos + usr.dono.InteligenciaPontos)/30)
							var/dano2 = round((usr.dono.VelocidadePontos / 10))
							var/dano = (dano1 * dano2)
							if(dano > 200)
								O.chakra -= O.chakra/2
								O.hp -= dano
								s_damage(O,200,"black")
								del(usr)
								KO(O)
								return
							O.hp -= dano
							s_damage(O,dano,"black")
							del(usr)
							KO(O)
					else
						var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ControlePontos + usr.dono.InteligenciaPontos)/30)
						var/dano2 = round((usr.dono.VelocidadePontos / 10))
						var/dano = (dano1 * dano2)
						if(dano > 200)
							O.chakra -= O.chakra/2
							O.hp -= dano
							s_damage(O,200,"black")
							del(usr)
							KO(O)
							return
						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/Aburame
	Kikaichutsumoji2
		icon = 'tsumoji.dmi'
		icon_state = ""
		density = 1
		dir = 2
		Bump(atom/movable/O)
			if(istype(O, /mob/Kaiten))
				if(usr.y > O.y || usr.dir == 2)
					usr.Move(locate(usr.x-1,usr.y,usr.z))
				if(usr.y < O.y || usr.dir == 1)
					usr.Move(locate(usr.x+1,usr.y,usr.z))
				if(usr.x > O.x || usr.dir == 8)
					usr.Move(locate(usr.x,usr.y+1,usr.z))
				if(usr.x < O.x || usr.dir == 4)
					usr.Move(locate(usr.x,usr.y-1,usr.z))
				return
			if(istype(O, /turf))
				del(usr)
				return
			if(O.golpeado == 1)
				if(O == dono)
					return
				else
					if(O.HakkeshouKaiten == 1)
						if(usr.y > O.y || usr.dir == 2)
							usr.Move(locate(usr.x-1,usr.y,usr.z))
						if(usr.y < O.y || usr.dir == 1)
							usr.Move(locate(usr.x+1,usr.y,usr.z))
						if(usr.x > O.x || usr.dir == 8)
							usr.Move(locate(usr.x,usr.y+1,usr.z))
						if(usr.x < O.x || usr.dir == 4)
							usr.Move(locate(usr.x,usr.y-1,usr.z))
						return
					if(O.usandoSharingan1 == 1 || O.usandoSharingan2 == 1 || O.usandoSharingan3 == 1)
						if(O.VelocidadePontos > usr.dono.VelocidadePontos)
							if(O.usandoSharingan1 == 1)
								var/randoms = rand(1,2)
								if(randoms == 1)
									if(usr.y > O.y || usr.dir == 2)
										O.Move(locate(O.x-1,O.y,O.z))
										sleep(20)
										del(usr)
									if(usr.y < O.y || usr.dir == 1)
										O.Move(locate(O.x+1,O.y,O.z))
										sleep(20)
										del(usr)
									if(usr.x > O.x || usr.dir == 8)
										O.Move(locate(O.x,O.y+1,O.z))
										sleep(10)
										del(usr)
									if(usr.x < O.x || usr.dir == 4)
										O.Move(locate(O.x,O.y-1,O.z))
										sleep(20)
										del(usr)
								else
							if(O.usandoSharingan2 == 1)
								if(usr.y > O.y || usr.dir == 2)
									O.Move(locate(O.x-1,O.y,O.z))
									sleep(20)
									del(usr)
								if(usr.y < O.y || usr.dir == 1)
									O.Move(locate(O.x+1,O.y,O.z))
									sleep(20)
									del(usr)
								if(usr.x > O.x || usr.dir == 8)
									O.Move(locate(O.x,O.y+1,O.z))
									sleep(10)
									del(usr)
								if(usr.x < O.x || usr.dir == 4)
									O.Move(locate(O.x,O.y-1,O.z))
									sleep(20)
									del(usr)
								return
						else
							var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ControlePontos + usr.dono.InteligenciaPontos)/30)
							var/dano2 = round((usr.dono.VelocidadePontos / 10))
							var/dano = (dano1 * dano2)
							if(dano > 200)
								O.chakra -= O.chakra/2
								O.hp -= dano
								s_damage(O,200,"black")
								del(usr)
								KO(O)
								return
							s_damage(O,dano,"black")
							del(usr)
							KO(O)
					else
						var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ControlePontos + usr.dono.InteligenciaPontos)/30)
						var/dano2 = round((usr.dono.VelocidadePontos / 10))
						var/dano = (dano1 * dano2)
						if(dano > 200)
							O.chakra -= O.chakra/2
							O.hp -= dano
							s_damage(O,200,"black")
							del(usr)
							KO(O)
							return
						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/Aburame
	Kikaichutsumoji3
		icon = 'tsumoji.dmi'
		icon_state = ""
		density = 1
		dir = 4
		Bump(atom/movable/O)
			if(istype(O, /mob/Kaiten))
				if(usr.y > O.y || usr.dir == 2)
					usr.Move(locate(usr.x-1,usr.y,usr.z))
				if(usr.y < O.y || usr.dir == 1)
					usr.Move(locate(usr.x+1,usr.y,usr.z))
				if(usr.x > O.x || usr.dir == 8)
					usr.Move(locate(usr.x,usr.y+1,usr.z))
				if(usr.x < O.x || usr.dir == 4)
					usr.Move(locate(usr.x,usr.y-1,usr.z))
				return
			if(istype(O, /turf))
				del(usr)
				return
			if(O.golpeado == 1)
				if(O == dono)
					return
				else
					if(O.HakkeshouKaiten == 1)
						if(usr.y > O.y || usr.dir == 2)
							usr.Move(locate(usr.x-1,usr.y,usr.z))
						if(usr.y < O.y || usr.dir == 1)
							usr.Move(locate(usr.x+1,usr.y,usr.z))
						if(usr.x > O.x || usr.dir == 8)
							usr.Move(locate(usr.x,usr.y+1,usr.z))
						if(usr.x < O.x || usr.dir == 4)
							usr.Move(locate(usr.x,usr.y-1,usr.z))
						return
					if(O.usandoSharingan1 == 1 || O.usandoSharingan2 == 1 || O.usandoSharingan3 == 1)
						if(O.VelocidadePontos > usr.dono.VelocidadePontos)
							if(O.usandoSharingan1 == 1)
								var/randoms = rand(1,2)
								if(randoms == 1)
									if(usr.y > O.y || usr.dir == 2)
										O.Move(locate(O.x-1,O.y,O.z))
										sleep(20)
										del(usr)
									if(usr.y < O.y || usr.dir == 1)
										O.Move(locate(O.x+1,O.y,O.z))
										sleep(20)
										del(usr)
									if(usr.x > O.x || usr.dir == 8)
										O.Move(locate(O.x,O.y+1,O.z))
										sleep(10)
										del(usr)
									if(usr.x < O.x || usr.dir == 4)
										O.Move(locate(O.x,O.y-1,O.z))
										sleep(20)
										del(usr)
								else
							if(O.usandoSharingan2 == 1)
								if(usr.y > O.y || usr.dir == 2)
									O.Move(locate(O.x-1,O.y,O.z))
									sleep(20)
									del(usr)
								if(usr.y < O.y || usr.dir == 1)
									O.Move(locate(O.x+1,O.y,O.z))
									sleep(20)
									del(usr)
								if(usr.x > O.x || usr.dir == 8)
									O.Move(locate(O.x,O.y+1,O.z))
									sleep(10)
									del(usr)
								if(usr.x < O.x || usr.dir == 4)
									O.Move(locate(O.x,O.y-1,O.z))
									sleep(20)
									del(usr)
								return
						else
							var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ControlePontos + usr.dono.InteligenciaPontos)/30)
							var/dano2 = round((usr.dono.VelocidadePontos / 10))
							var/dano = (dano1 * dano2)
							if(dano > 200)
								O.chakra -= O.chakra/2
								O.hp -= dano
								s_damage(O,200,"black")
								del(usr)
								KO(O)
								return
							s_damage(O,dano,"black")
							del(usr)
							KO(O)
					else
						var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ControlePontos + usr.dono.InteligenciaPontos)/30)
						var/dano2 = round((usr.dono.VelocidadePontos / 10))
						var/dano = (dano1 * dano2)
						if(dano > 200)
							O.chakra -= O.chakra/2
							O.hp -= dano
							s_damage(O,200,"black")
							del(usr)
							KO(O)
							return
						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/Aburame
	Kikaichutsumoji4
		icon = 'tsumoji.dmi'
		icon_state = ""
		density = 1
		dir = 8
		Bump(atom/movable/O)
			if(istype(O, /mob/Kaiten))
				if(usr.y > O.y || usr.dir == 2)
					usr.Move(locate(usr.x-1,usr.y,usr.z))
				if(usr.y < O.y || usr.dir == 1)
					usr.Move(locate(usr.x+1,usr.y,usr.z))
				if(usr.x > O.x || usr.dir == 8)
					usr.Move(locate(usr.x,usr.y+1,usr.z))
				if(usr.x < O.x || usr.dir == 4)
					usr.Move(locate(usr.x,usr.y-1,usr.z))
				return
			if(istype(O, /turf))
				del(usr)
				return
			if(O.golpeado == 1)
				if(O == dono)
					return
				else
					if(O.HakkeshouKaiten == 1)
						if(usr.y > O.y || usr.dir == 2)
							usr.Move(locate(usr.x-1,usr.y,usr.z))
						if(usr.y < O.y || usr.dir == 1)
							usr.Move(locate(usr.x+1,usr.y,usr.z))
						if(usr.x > O.x || usr.dir == 8)
							usr.Move(locate(usr.x,usr.y+1,usr.z))
						if(usr.x < O.x || usr.dir == 4)
							usr.Move(locate(usr.x,usr.y-1,usr.z))
						return
					if(O.usandoSharingan1 == 1 || O.usandoSharingan2 == 1 || O.usandoSharingan3 == 1)
						if(O.VelocidadePontos > usr.dono.VelocidadePontos)
							if(O.usandoSharingan1 == 1)
								var/randoms = rand(1,2)
								if(randoms == 1)
									if(usr.y > O.y || usr.dir == 2)
										O.Move(locate(O.x-1,O.y,O.z))
										sleep(20)
										del(usr)
									if(usr.y < O.y || usr.dir == 1)
										O.Move(locate(O.x+1,O.y,O.z))
										sleep(20)
										del(usr)
									if(usr.x > O.x || usr.dir == 8)
										O.Move(locate(O.x,O.y+1,O.z))
										sleep(10)
										del(usr)
									if(usr.x < O.x || usr.dir == 4)
										O.Move(locate(O.x,O.y-1,O.z))
										sleep(20)
										del(usr)
								else
							if(O.usandoSharingan2 == 1)
								if(usr.y > O.y || usr.dir == 2)
									O.Move(locate(O.x-1,O.y,O.z))
									sleep(20)
									del(usr)
								if(usr.y < O.y || usr.dir == 1)
									O.Move(locate(O.x+1,O.y,O.z))
									sleep(20)
									del(usr)
								if(usr.x > O.x || usr.dir == 8)
									O.Move(locate(O.x,O.y+1,O.z))
									sleep(10)
									del(usr)
								if(usr.x < O.x || usr.dir == 4)
									O.Move(locate(O.x,O.y-1,O.z))
									sleep(20)
									del(usr)
								return
						else
							var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ControlePontos + usr.dono.InteligenciaPontos)/30)
							var/dano2 = round((usr.dono.VelocidadePontos / 10))
							var/dano = (dano1 * dano2)
							if(dano > 200)
								O.chakra -= O.chakra/2
								O.hp -= dano
								s_damage(O,200,"black")
								del(usr)
								KO(O)
								return
							s_damage(O,dano,"black")
							del(usr)
							KO(O)
					else
						var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ControlePontos + usr.dono.InteligenciaPontos)/30)
						var/dano2 = round((usr.dono.VelocidadePontos / 10))
						var/dano = (dano1 * dano2)
						if(dano > 200)
							O.chakra -= O.chakra/2
							O.hp -= dano
							s_damage(O,200,"black")
							del(usr)
							KO(O)
							return
						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)