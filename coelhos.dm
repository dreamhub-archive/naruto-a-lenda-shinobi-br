mob/Huina/verb/Coelhos()
	set category = "Jutsus"
	set name="COELHOS FOFINHOS"
	if(usr.stamina <= usr.stamina/10)
		usr << "Você está sem energia!"
		return
	if(usr.descansando == 1)
		usr << "Você está descansando!"
		return
	if(usr.chakra <= usr.chakra/10)
		usr << "Você está sem chakra"
		return
	if(usr.ko == 1)
		usr << "Você está agonizado!"
		return
	if(usr.antiflood == 1)
		return
	usr.antiflood = 1
	sleep(5)
	usr.antiflood = 0
	usr.stamina -= usr.stamina/10

	usr.chakra -= usr.chakra/10

	sleep(20)
	view(10) << "[usr.name] falou:<font color=Silver><b> Kuchyose No Jutsu!"
	view(10) << "[usr.name] falou:<font color=Silver><font size='4'><b> ATAQUE DOS SUPER COELHOS FOFINHOS!"
	if(((ControlePontos + InteligenciaPontos + FolegoPontos)) < 150)
		flick("leke",usr)
		if(usr.dir == 1)
			var/mob/CoelhoFofinho = new/mob/Huina/Coelho1(locate(usr.x,usr.y,usr.z))
			var/mob/CoelhoFofinho2 = new/mob/Huina/Coelho1(locate(usr.x+1,usr.y,usr.z))
			var/mob/CoelhoFofinho3 = new/mob/Huina/Coelho1(locate(usr.x-1,usr.y,usr.z))
			var/mob/CoelhoFofinho4 = new/mob/Huina/Coelho1(locate(usr.x+2,usr.y,usr.z))
			var/mob/CoelhoFofinho5 = new/mob/Huina/Coelho1(locate(usr.x-2,usr.y,usr.z))
			var/mob/CoelhoFofinho6 = new/mob/Huina/Coelho1(locate(usr.x+3,usr.y,usr.z))
			var/mob/CoelhoFofinho7 = new/mob/Huina/Coelho1(locate(usr.x-3,usr.y,usr.z))
			var/mob/CoelhoFofinho8 = new/mob/Huina/Coelho1(locate(usr.x+4,usr.y,usr.z))
			var/mob/CoelhoFofinho9 = new/mob/Huina/Coelho1(locate(usr.x-4,usr.y,usr.z))
			var/mob/CoelhoFofinho10 = new/mob/Huina/Coelho1(locate(usr.x+5,usr.y,usr.z))
			var/mob/CoelhoFofinho11 = new/mob/Huina/Coelho1(locate(usr.x-5,usr.y,usr.z))
			var/mob/CoelhoFofinho12 = new/mob/Huina/Coelho1(locate(usr.x+6,usr.y,usr.z))
			var/mob/CoelhoFofinho13 = new/mob/Huina/Coelho1(locate(usr.x-6,usr.y,usr.z))
			var/mob/CoelhoFofinho14 = new/mob/Huina/Coelho1(locate(usr.x+7,usr.y,usr.z))
			var/mob/CoelhoFofinho15 = new/mob/Huina/Coelho1(locate(usr.x-7,usr.y,usr.z))
			var/mob/CoelhoFofinho16 = new/mob/Huina/Coelho1(locate(usr.x+8,usr.y,usr.z))
			var/mob/CoelhoFofinho17 = new/mob/Huina/Coelho1(locate(usr.x-8,usr.y,usr.z))
			var/mob/CoelhoFofinho18 = new/mob/Huina/Coelho1(locate(usr.x+9,usr.y,usr.z))
			var/mob/CoelhoFofinho19 = new/mob/Huina/Coelho1(locate(usr.x-9,usr.y,usr.z))
			CoelhoFofinho.dono = usr
			CoelhoFofinho2.dono = usr
			CoelhoFofinho3.dono = usr
			CoelhoFofinho4.dono = usr
			CoelhoFofinho5.dono = usr
			CoelhoFofinho6.dono = usr
			CoelhoFofinho7.dono = usr
			CoelhoFofinho8.dono = usr
			CoelhoFofinho9.dono = usr
			CoelhoFofinho10.dono = usr
			CoelhoFofinho11.dono = usr
			CoelhoFofinho12.dono = usr
			CoelhoFofinho13.dono = usr
			CoelhoFofinho14.dono = usr
			CoelhoFofinho15.dono = usr
			CoelhoFofinho16.dono = usr
			CoelhoFofinho17.dono = usr
			CoelhoFofinho18.dono = usr
			CoelhoFofinho19.dono = usr
			if(usr.usandoSuimen == 1)
				CoelhoFofinho.usandoSuimen = 1
				CoelhoFofinho2.usandoSuimen = 1
				CoelhoFofinho3.usandoSuimen = 1
				CoelhoFofinho4.usandoSuimen = 1
				CoelhoFofinho5.usandoSuimen = 1
				CoelhoFofinho6.usandoSuimen = 1
				CoelhoFofinho7.usandoSuimen = 1
				CoelhoFofinho8.usandoSuimen = 1
				CoelhoFofinho9.usandoSuimen = 1
				CoelhoFofinho10.usandoSuimen = 1
				CoelhoFofinho11.usandoSuimen = 1
				CoelhoFofinho12.usandoSuimen = 1
				CoelhoFofinho13.usandoSuimen = 1
				CoelhoFofinho14.usandoSuimen = 1
				CoelhoFofinho15.usandoSuimen = 1
				CoelhoFofinho16.usandoSuimen = 1
				CoelhoFofinho17.usandoSuimen = 1
				CoelhoFofinho18.usandoSuimen = 1
				CoelhoFofinho19.usandoSuimen = 1
			walk(CoelhoFofinho,NORTH,1)
			walk(CoelhoFofinho2,NORTH,1)
			walk(CoelhoFofinho3,NORTH,1)
			walk(CoelhoFofinho4,NORTH,1)
			walk(CoelhoFofinho5,NORTH,1)
			walk(CoelhoFofinho6,NORTH,1)
			walk(CoelhoFofinho7,NORTH,1)
			walk(CoelhoFofinho8,NORTH,1)
			walk(CoelhoFofinho9,NORTH,1)
			walk(CoelhoFofinho10,NORTH,1)
			walk(CoelhoFofinho11,NORTH,1)
			walk(CoelhoFofinho12,NORTH,1)
			walk(CoelhoFofinho13,NORTH,1)
			walk(CoelhoFofinho14,NORTH,1)
			walk(CoelhoFofinho15,NORTH,1)
			walk(CoelhoFofinho16,NORTH,1)
			walk(CoelhoFofinho17,NORTH,1)
			walk(CoelhoFofinho18,NORTH,1)
			walk(CoelhoFofinho19,NORTH,1)
		if(usr.dir == 2)
			var/mob/CoelhoFofinho = new/mob/Huina/Coelho2(locate(usr.x,usr.y,usr.z))
			var/mob/CoelhoFofinho2 = new/mob/Huina/Coelho2(locate(usr.x+1,usr.y,usr.z))
			var/mob/CoelhoFofinho3 = new/mob/Huina/Coelho2(locate(usr.x-1,usr.y,usr.z))
			var/mob/CoelhoFofinho4 = new/mob/Huina/Coelho2(locate(usr.x+2,usr.y,usr.z))
			var/mob/CoelhoFofinho5 = new/mob/Huina/Coelho2(locate(usr.x-2,usr.y,usr.z))
			var/mob/CoelhoFofinho6 = new/mob/Huina/Coelho2(locate(usr.x+3,usr.y,usr.z))
			var/mob/CoelhoFofinho7 = new/mob/Huina/Coelho2(locate(usr.x-3,usr.y,usr.z))
			var/mob/CoelhoFofinho8 = new/mob/Huina/Coelho2(locate(usr.x+4,usr.y,usr.z))
			var/mob/CoelhoFofinho9 = new/mob/Huina/Coelho2(locate(usr.x-4,usr.y,usr.z))
			var/mob/CoelhoFofinho10 = new/mob/Huina/Coelho2(locate(usr.x+5,usr.y,usr.z))
			var/mob/CoelhoFofinho11 = new/mob/Huina/Coelho2(locate(usr.x-5,usr.y,usr.z))
			var/mob/CoelhoFofinho12 = new/mob/Huina/Coelho2(locate(usr.x+6,usr.y,usr.z))
			var/mob/CoelhoFofinho13 = new/mob/Huina/Coelho2(locate(usr.x-6,usr.y,usr.z))
			var/mob/CoelhoFofinho14 = new/mob/Huina/Coelho2(locate(usr.x+7,usr.y,usr.z))
			var/mob/CoelhoFofinho15 = new/mob/Huina/Coelho2(locate(usr.x-7,usr.y,usr.z))
			var/mob/CoelhoFofinho16 = new/mob/Huina/Coelho2(locate(usr.x+8,usr.y,usr.z))
			var/mob/CoelhoFofinho17 = new/mob/Huina/Coelho2(locate(usr.x-8,usr.y,usr.z))
			var/mob/CoelhoFofinho18 = new/mob/Huina/Coelho2(locate(usr.x+9,usr.y,usr.z))
			var/mob/CoelhoFofinho19 = new/mob/Huina/Coelho2(locate(usr.x-9,usr.y,usr.z))
			CoelhoFofinho.dono = usr
			CoelhoFofinho2.dono = usr
			CoelhoFofinho3.dono = usr
			CoelhoFofinho4.dono = usr
			CoelhoFofinho5.dono = usr
			CoelhoFofinho6.dono = usr
			CoelhoFofinho7.dono = usr
			CoelhoFofinho8.dono = usr
			CoelhoFofinho9.dono = usr
			CoelhoFofinho10.dono = usr
			CoelhoFofinho11.dono = usr
			CoelhoFofinho12.dono = usr
			CoelhoFofinho13.dono = usr
			CoelhoFofinho14.dono = usr
			CoelhoFofinho15.dono = usr
			CoelhoFofinho16.dono = usr
			CoelhoFofinho17.dono = usr
			CoelhoFofinho18.dono = usr
			CoelhoFofinho19.dono = usr
			if(usr.usandoSuimen == 1)
				CoelhoFofinho.usandoSuimen = 1
				CoelhoFofinho2.usandoSuimen = 1
				CoelhoFofinho3.usandoSuimen = 1
				CoelhoFofinho4.usandoSuimen = 1
				CoelhoFofinho5.usandoSuimen = 1
				CoelhoFofinho6.usandoSuimen = 1
				CoelhoFofinho7.usandoSuimen = 1
				CoelhoFofinho8.usandoSuimen = 1
				CoelhoFofinho9.usandoSuimen = 1
				CoelhoFofinho10.usandoSuimen = 1
				CoelhoFofinho11.usandoSuimen = 1
				CoelhoFofinho12.usandoSuimen = 1
				CoelhoFofinho13.usandoSuimen = 1
				CoelhoFofinho14.usandoSuimen = 1
				CoelhoFofinho15.usandoSuimen = 1
				CoelhoFofinho16.usandoSuimen = 1
				CoelhoFofinho17.usandoSuimen = 1
				CoelhoFofinho18.usandoSuimen = 1
				CoelhoFofinho19.usandoSuimen = 1
			walk(CoelhoFofinho,SOUTH,1)
			walk(CoelhoFofinho2,SOUTH,1)
			walk(CoelhoFofinho3,SOUTH,1)
			walk(CoelhoFofinho4,SOUTH,1)
			walk(CoelhoFofinho5,SOUTH,1)
			walk(CoelhoFofinho6,SOUTH,1)
			walk(CoelhoFofinho7,SOUTH,1)
			walk(CoelhoFofinho8,SOUTH,1)
			walk(CoelhoFofinho9,SOUTH,1)
			walk(CoelhoFofinho10,SOUTH,1)
			walk(CoelhoFofinho11,SOUTH,1)
			walk(CoelhoFofinho12,SOUTH,1)
			walk(CoelhoFofinho13,SOUTH,1)
			walk(CoelhoFofinho14,SOUTH,1)
			walk(CoelhoFofinho15,SOUTH,1)
			walk(CoelhoFofinho16,SOUTH,1)
			walk(CoelhoFofinho17,SOUTH,1)
			walk(CoelhoFofinho18,SOUTH,1)
			walk(CoelhoFofinho19,SOUTH,1)

		if(usr.dir == 4)
			var/mob/CoelhoFofinho = new/mob/Huina/Coelho3(locate(usr.x,usr.y,usr.z))
			var/mob/CoelhoFofinho2 = new/mob/Huina/Coelho3(locate(usr.x,usr.y+1,usr.z))
			var/mob/CoelhoFofinho3 = new/mob/Huina/Coelho3(locate(usr.x,usr.y-1,usr.z))
			var/mob/CoelhoFofinho4 = new/mob/Huina/Coelho3(locate(usr.x,usr.y+2,usr.z))
			var/mob/CoelhoFofinho5 = new/mob/Huina/Coelho3(locate(usr.x,usr.y-2,usr.z))
			var/mob/CoelhoFofinho6 = new/mob/Huina/Coelho3(locate(usr.x,usr.y+3,usr.z))
			var/mob/CoelhoFofinho7 = new/mob/Huina/Coelho3(locate(usr.x,usr.y-3,usr.z))
			var/mob/CoelhoFofinho8 = new/mob/Huina/Coelho3(locate(usr.x,usr.y+4,usr.z))
			var/mob/CoelhoFofinho9 = new/mob/Huina/Coelho3(locate(usr.x,usr.y-4,usr.z))
			var/mob/CoelhoFofinho10 = new/mob/Huina/Coelho3(locate(usr.x,usr.y+5,usr.z))
			var/mob/CoelhoFofinho11 = new/mob/Huina/Coelho3(locate(usr.x,usr.y-5,usr.z))
			var/mob/CoelhoFofinho12 = new/mob/Huina/Coelho3(locate(usr.x,usr.y+6,usr.z))
			var/mob/CoelhoFofinho13 = new/mob/Huina/Coelho3(locate(usr.x,usr.y-6,usr.z))
			var/mob/CoelhoFofinho14 = new/mob/Huina/Coelho3(locate(usr.x,usr.y+7,usr.z))
			var/mob/CoelhoFofinho15 = new/mob/Huina/Coelho3(locate(usr.x,usr.y-7,usr.z))
			var/mob/CoelhoFofinho16 = new/mob/Huina/Coelho3(locate(usr.x,usr.y+8,usr.z))
			var/mob/CoelhoFofinho17 = new/mob/Huina/Coelho3(locate(usr.x,usr.y-8,usr.z))
			var/mob/CoelhoFofinho18 = new/mob/Huina/Coelho3(locate(usr.x,usr.y+9,usr.z))
			var/mob/CoelhoFofinho19 = new/mob/Huina/Coelho3(locate(usr.x,usr.y-9,usr.z))
			CoelhoFofinho.dono = usr
			CoelhoFofinho2.dono = usr
			CoelhoFofinho3.dono = usr
			CoelhoFofinho4.dono = usr
			CoelhoFofinho5.dono = usr
			CoelhoFofinho6.dono = usr
			CoelhoFofinho7.dono = usr
			CoelhoFofinho8.dono = usr
			CoelhoFofinho9.dono = usr
			CoelhoFofinho10.dono = usr
			CoelhoFofinho11.dono = usr
			CoelhoFofinho12.dono = usr
			CoelhoFofinho13.dono = usr
			CoelhoFofinho14.dono = usr
			CoelhoFofinho15.dono = usr
			CoelhoFofinho16.dono = usr
			CoelhoFofinho17.dono = usr
			CoelhoFofinho18.dono = usr
			CoelhoFofinho19.dono = usr
			if(usr.usandoSuimen == 1)
				CoelhoFofinho.usandoSuimen = 1
				CoelhoFofinho2.usandoSuimen = 1
				CoelhoFofinho3.usandoSuimen = 1
				CoelhoFofinho4.usandoSuimen = 1
				CoelhoFofinho5.usandoSuimen = 1
				CoelhoFofinho6.usandoSuimen = 1
				CoelhoFofinho7.usandoSuimen = 1
				CoelhoFofinho8.usandoSuimen = 1
				CoelhoFofinho9.usandoSuimen = 1
				CoelhoFofinho10.usandoSuimen = 1
				CoelhoFofinho11.usandoSuimen = 1
				CoelhoFofinho12.usandoSuimen = 1
				CoelhoFofinho13.usandoSuimen = 1
				CoelhoFofinho14.usandoSuimen = 1
				CoelhoFofinho15.usandoSuimen = 1
				CoelhoFofinho16.usandoSuimen = 1
				CoelhoFofinho17.usandoSuimen = 1
				CoelhoFofinho18.usandoSuimen = 1
				CoelhoFofinho19.usandoSuimen = 1
			walk(CoelhoFofinho,EAST,1)
			walk(CoelhoFofinho2,EAST,1)
			walk(CoelhoFofinho3,EAST,1)
			walk(CoelhoFofinho4,EAST,1)
			walk(CoelhoFofinho5,EAST,1)
			walk(CoelhoFofinho6,EAST,1)
			walk(CoelhoFofinho7,EAST,1)
			walk(CoelhoFofinho8,EAST,1)
			walk(CoelhoFofinho9,EAST,1)
			walk(CoelhoFofinho10,EAST,1)
			walk(CoelhoFofinho11,EAST,1)
			walk(CoelhoFofinho12,EAST,1)
			walk(CoelhoFofinho13,EAST,1)
			walk(CoelhoFofinho15,EAST,1)
			walk(CoelhoFofinho14,EAST,1)
			walk(CoelhoFofinho16,EAST,1)
			walk(CoelhoFofinho17,EAST,1)
			walk(CoelhoFofinho18,EAST,1)
			walk(CoelhoFofinho19,EAST,1)
		if(usr.dir == 8)
			var/mob/CoelhoFofinho = new/mob/Huina/Coelho4(locate(usr.x,usr.y,usr.z))
			var/mob/CoelhoFofinho2 = new/mob/Huina/Coelho4(locate(usr.x,usr.y+1,usr.z))
			var/mob/CoelhoFofinho3 = new/mob/Huina/Coelho4(locate(usr.x,usr.y-1,usr.z))
			var/mob/CoelhoFofinho4 = new/mob/Huina/Coelho4(locate(usr.x,usr.y+2,usr.z))
			var/mob/CoelhoFofinho5 = new/mob/Huina/Coelho4(locate(usr.x,usr.y-2,usr.z))
			var/mob/CoelhoFofinho6 = new/mob/Huina/Coelho4(locate(usr.x,usr.y+3,usr.z))
			var/mob/CoelhoFofinho7 = new/mob/Huina/Coelho4(locate(usr.x,usr.y-3,usr.z))
			var/mob/CoelhoFofinho8 = new/mob/Huina/Coelho4(locate(usr.x,usr.y+4,usr.z))
			var/mob/CoelhoFofinho9 = new/mob/Huina/Coelho4(locate(usr.x,usr.y-4,usr.z))
			var/mob/CoelhoFofinho10 = new/mob/Huina/Coelho4(locate(usr.x,usr.y+5,usr.z))
			var/mob/CoelhoFofinho11 = new/mob/Huina/Coelho4(locate(usr.x,usr.y-5,usr.z))
			var/mob/CoelhoFofinho12 = new/mob/Huina/Coelho4(locate(usr.x,usr.y+6,usr.z))
			var/mob/CoelhoFofinho13 = new/mob/Huina/Coelho4(locate(usr.x,usr.y-6,usr.z))
			var/mob/CoelhoFofinho14 = new/mob/Huina/Coelho4(locate(usr.x,usr.y+7,usr.z))
			var/mob/CoelhoFofinho15 = new/mob/Huina/Coelho4(locate(usr.x,usr.y-7,usr.z))
			var/mob/CoelhoFofinho16 = new/mob/Huina/Coelho4(locate(usr.x,usr.y+8,usr.z))
			var/mob/CoelhoFofinho17 = new/mob/Huina/Coelho4(locate(usr.x,usr.y-8,usr.z))
			var/mob/CoelhoFofinho18 = new/mob/Huina/Coelho4(locate(usr.x,usr.y+9,usr.z))
			var/mob/CoelhoFofinho19 = new/mob/Huina/Coelho4(locate(usr.x,usr.y-9,usr.z))
			CoelhoFofinho.dono = usr
			CoelhoFofinho2.dono = usr
			CoelhoFofinho3.dono = usr
			CoelhoFofinho4.dono = usr
			CoelhoFofinho5.dono = usr
			CoelhoFofinho6.dono = usr
			CoelhoFofinho7.dono = usr
			CoelhoFofinho8.dono = usr
			CoelhoFofinho9.dono = usr
			CoelhoFofinho10.dono = usr
			CoelhoFofinho11.dono = usr
			CoelhoFofinho12.dono = usr
			CoelhoFofinho13.dono = usr
			CoelhoFofinho14.dono = usr
			CoelhoFofinho15.dono = usr
			CoelhoFofinho16.dono = usr
			CoelhoFofinho17.dono = usr
			CoelhoFofinho18.dono = usr
			CoelhoFofinho19.dono = usr
			if(usr.usandoSuimen == 1)
				CoelhoFofinho.usandoSuimen = 1
				CoelhoFofinho2.usandoSuimen = 1
				CoelhoFofinho3.usandoSuimen = 1
				CoelhoFofinho4.usandoSuimen = 1
				CoelhoFofinho5.usandoSuimen = 1
				CoelhoFofinho6.usandoSuimen = 1
				CoelhoFofinho7.usandoSuimen = 1
				CoelhoFofinho8.usandoSuimen = 1
				CoelhoFofinho9.usandoSuimen = 1
				CoelhoFofinho10.usandoSuimen = 1
				CoelhoFofinho11.usandoSuimen = 1
				CoelhoFofinho12.usandoSuimen = 1
				CoelhoFofinho13.usandoSuimen = 1
				CoelhoFofinho14.usandoSuimen = 1
				CoelhoFofinho15.usandoSuimen = 1
				CoelhoFofinho16.usandoSuimen = 1
				CoelhoFofinho17.usandoSuimen = 1
				CoelhoFofinho18.usandoSuimen = 1
				CoelhoFofinho19.usandoSuimen = 1
			walk(CoelhoFofinho,WEST,1)
			walk(CoelhoFofinho2,WEST,1)
			walk(CoelhoFofinho3,WEST,1)
			walk(CoelhoFofinho4,WEST,1)
			walk(CoelhoFofinho5,WEST,1)
			walk(CoelhoFofinho6,WEST,1)
			walk(CoelhoFofinho7,WEST,1)
			walk(CoelhoFofinho8,WEST,1)
			walk(CoelhoFofinho9,WEST,1)
			walk(CoelhoFofinho10,WEST,1)
			walk(CoelhoFofinho11,WEST,1)
			walk(CoelhoFofinho12,WEST,1)
			walk(CoelhoFofinho13,WEST,1)
			walk(CoelhoFofinho14,WEST,1)
			walk(CoelhoFofinho15,WEST,1)
			walk(CoelhoFofinho16,WEST,1)
			walk(CoelhoFofinho17,WEST,1)
			walk(CoelhoFofinho18,WEST,1)
			walk(CoelhoFofinho19,WEST,1)
		else
			return
	else
		flick("leke",usr)
		if(usr.dir == 1)
			var/mob/CoelhoFofinho = new/mob/Huina/Coelho1(locate(usr.x,usr.y,usr.z))
			var/mob/CoelhoFofinho2 = new/mob/Huina/Coelho1(locate(usr.x+1,usr.y,usr.z))
			var/mob/CoelhoFofinho3 = new/mob/Huina/Coelho1(locate(usr.x-1,usr.y,usr.z))
			var/mob/CoelhoFofinho4 = new/mob/Huina/Coelho1(locate(usr.x+2,usr.y,usr.z))
			var/mob/CoelhoFofinho5 = new/mob/Huina/Coelho1(locate(usr.x-2,usr.y,usr.z))
			var/mob/CoelhoFofinho6 = new/mob/Huina/Coelho1(locate(usr.x+3,usr.y,usr.z))
			var/mob/CoelhoFofinho7 = new/mob/Huina/Coelho1(locate(usr.x-3,usr.y,usr.z))
			var/mob/CoelhoFofinho8 = new/mob/Huina/Coelho1(locate(usr.x+4,usr.y,usr.z))
			var/mob/CoelhoFofinho9 = new/mob/Huina/Coelho1(locate(usr.x-4,usr.y,usr.z))
			var/mob/CoelhoFofinho10 = new/mob/Huina/Coelho1(locate(usr.x+5,usr.y,usr.z))
			var/mob/CoelhoFofinho11 = new/mob/Huina/Coelho1(locate(usr.x-5,usr.y,usr.z))
			var/mob/CoelhoFofinho12 = new/mob/Huina/Coelho1(locate(usr.x+6,usr.y,usr.z))
			var/mob/CoelhoFofinho13 = new/mob/Huina/Coelho1(locate(usr.x-6,usr.y,usr.z))
			var/mob/CoelhoFofinho14 = new/mob/Huina/Coelho1(locate(usr.x+7,usr.y,usr.z))
			var/mob/CoelhoFofinho15 = new/mob/Huina/Coelho1(locate(usr.x-7,usr.y,usr.z))
			var/mob/CoelhoFofinho16 = new/mob/Huina/Coelho1(locate(usr.x+8,usr.y,usr.z))
			var/mob/CoelhoFofinho17 = new/mob/Huina/Coelho1(locate(usr.x-8,usr.y,usr.z))
			var/mob/CoelhoFofinho18 = new/mob/Huina/Coelho1(locate(usr.x+9,usr.y,usr.z))
			var/mob/CoelhoFofinho19 = new/mob/Huina/Coelho1(locate(usr.x-9,usr.y,usr.z))
			CoelhoFofinho.dono = usr
			CoelhoFofinho2.dono = usr
			CoelhoFofinho3.dono = usr
			CoelhoFofinho4.dono = usr
			CoelhoFofinho5.dono = usr
			CoelhoFofinho6.dono = usr
			CoelhoFofinho7.dono = usr
			CoelhoFofinho8.dono = usr
			CoelhoFofinho9.dono = usr
			CoelhoFofinho10.dono = usr
			CoelhoFofinho11.dono = usr
			CoelhoFofinho12.dono = usr
			CoelhoFofinho13.dono = usr
			CoelhoFofinho14.dono = usr
			CoelhoFofinho15.dono = usr
			CoelhoFofinho16.dono = usr
			CoelhoFofinho17.dono = usr
			CoelhoFofinho18.dono = usr
			CoelhoFofinho19.dono = usr
			if(usr.usandoSuimen == 1)
				CoelhoFofinho.usandoSuimen = 1
				CoelhoFofinho2.usandoSuimen = 1
				CoelhoFofinho3.usandoSuimen = 1
				CoelhoFofinho4.usandoSuimen = 1
				CoelhoFofinho5.usandoSuimen = 1
				CoelhoFofinho6.usandoSuimen = 1
				CoelhoFofinho7.usandoSuimen = 1
				CoelhoFofinho8.usandoSuimen = 1
				CoelhoFofinho9.usandoSuimen = 1
				CoelhoFofinho10.usandoSuimen = 1
				CoelhoFofinho11.usandoSuimen = 1
				CoelhoFofinho12.usandoSuimen = 1
				CoelhoFofinho13.usandoSuimen = 1
				CoelhoFofinho14.usandoSuimen = 1
				CoelhoFofinho15.usandoSuimen = 1
				CoelhoFofinho16.usandoSuimen = 1
				CoelhoFofinho17.usandoSuimen = 1
				CoelhoFofinho18.usandoSuimen = 1
				CoelhoFofinho19.usandoSuimen = 1
			walk(CoelhoFofinho,NORTH,1)
			walk(CoelhoFofinho2,NORTH,1)
			walk(CoelhoFofinho3,NORTH,1)
			walk(CoelhoFofinho4,NORTH,1)
			walk(CoelhoFofinho5,NORTH,1)
			walk(CoelhoFofinho6,NORTH,1)
			walk(CoelhoFofinho7,NORTH,1)
			walk(CoelhoFofinho8,NORTH,1)
			walk(CoelhoFofinho9,NORTH,1)
			walk(CoelhoFofinho10,NORTH,1)
			walk(CoelhoFofinho11,NORTH,1)
			walk(CoelhoFofinho12,NORTH,1)
			walk(CoelhoFofinho13,NORTH,1)
			walk(CoelhoFofinho14,NORTH,1)
			walk(CoelhoFofinho15,NORTH,1)
			walk(CoelhoFofinho16,NORTH,1)
			walk(CoelhoFofinho17,NORTH,1)
			walk(CoelhoFofinho18,NORTH,1)
			walk(CoelhoFofinho19,NORTH,1)
		if(usr.dir == 2)
			var/mob/CoelhoFofinho = new/mob/Huina/Coelho2(locate(usr.x,usr.y,usr.z))
			var/mob/CoelhoFofinho2 = new/mob/Huina/Coelho2(locate(usr.x+1,usr.y,usr.z))
			var/mob/CoelhoFofinho3 = new/mob/Huina/Coelho2(locate(usr.x-1,usr.y,usr.z))
			var/mob/CoelhoFofinho4 = new/mob/Huina/Coelho2(locate(usr.x+2,usr.y,usr.z))
			var/mob/CoelhoFofinho5 = new/mob/Huina/Coelho2(locate(usr.x-2,usr.y,usr.z))
			var/mob/CoelhoFofinho6 = new/mob/Huina/Coelho2(locate(usr.x+3,usr.y,usr.z))
			var/mob/CoelhoFofinho7 = new/mob/Huina/Coelho2(locate(usr.x-3,usr.y,usr.z))
			var/mob/CoelhoFofinho8 = new/mob/Huina/Coelho2(locate(usr.x+4,usr.y,usr.z))
			var/mob/CoelhoFofinho9 = new/mob/Huina/Coelho2(locate(usr.x-4,usr.y,usr.z))
			var/mob/CoelhoFofinho10 = new/mob/Huina/Coelho2(locate(usr.x+5,usr.y,usr.z))
			var/mob/CoelhoFofinho11 = new/mob/Huina/Coelho2(locate(usr.x-5,usr.y,usr.z))
			var/mob/CoelhoFofinho12 = new/mob/Huina/Coelho2(locate(usr.x+6,usr.y,usr.z))
			var/mob/CoelhoFofinho13 = new/mob/Huina/Coelho2(locate(usr.x-6,usr.y,usr.z))
			var/mob/CoelhoFofinho14 = new/mob/Huina/Coelho2(locate(usr.x+7,usr.y,usr.z))
			var/mob/CoelhoFofinho15 = new/mob/Huina/Coelho2(locate(usr.x-7,usr.y,usr.z))
			var/mob/CoelhoFofinho16 = new/mob/Huina/Coelho2(locate(usr.x+8,usr.y,usr.z))
			var/mob/CoelhoFofinho17 = new/mob/Huina/Coelho2(locate(usr.x-8,usr.y,usr.z))
			var/mob/CoelhoFofinho18 = new/mob/Huina/Coelho2(locate(usr.x+9,usr.y,usr.z))
			var/mob/CoelhoFofinho19 = new/mob/Huina/Coelho2(locate(usr.x-9,usr.y,usr.z))
			CoelhoFofinho.dono = usr
			CoelhoFofinho2.dono = usr
			CoelhoFofinho3.dono = usr
			CoelhoFofinho4.dono = usr
			CoelhoFofinho5.dono = usr
			CoelhoFofinho6.dono = usr
			CoelhoFofinho7.dono = usr
			CoelhoFofinho8.dono = usr
			CoelhoFofinho9.dono = usr
			CoelhoFofinho10.dono = usr
			CoelhoFofinho11.dono = usr
			CoelhoFofinho12.dono = usr
			CoelhoFofinho13.dono = usr
			CoelhoFofinho14.dono = usr
			CoelhoFofinho15.dono = usr
			CoelhoFofinho16.dono = usr
			CoelhoFofinho17.dono = usr
			CoelhoFofinho18.dono = usr
			CoelhoFofinho19.dono = usr
			if(usr.usandoSuimen == 1)
				CoelhoFofinho.usandoSuimen = 1
				CoelhoFofinho2.usandoSuimen = 1
				CoelhoFofinho3.usandoSuimen = 1
				CoelhoFofinho4.usandoSuimen = 1
				CoelhoFofinho5.usandoSuimen = 1
				CoelhoFofinho6.usandoSuimen = 1
				CoelhoFofinho7.usandoSuimen = 1
				CoelhoFofinho8.usandoSuimen = 1
				CoelhoFofinho9.usandoSuimen = 1
				CoelhoFofinho10.usandoSuimen = 1
				CoelhoFofinho11.usandoSuimen = 1
				CoelhoFofinho12.usandoSuimen = 1
				CoelhoFofinho13.usandoSuimen = 1
				CoelhoFofinho14.usandoSuimen = 1
				CoelhoFofinho15.usandoSuimen = 1
				CoelhoFofinho16.usandoSuimen = 1
				CoelhoFofinho17.usandoSuimen = 1
				CoelhoFofinho18.usandoSuimen = 1
				CoelhoFofinho19.usandoSuimen = 1
			walk(CoelhoFofinho,SOUTH,1)
			walk(CoelhoFofinho2,SOUTH,1)
			walk(CoelhoFofinho3,SOUTH,1)
			walk(CoelhoFofinho4,SOUTH,1)
			walk(CoelhoFofinho5,SOUTH,1)
			walk(CoelhoFofinho6,SOUTH,1)
			walk(CoelhoFofinho7,SOUTH,1)
			walk(CoelhoFofinho8,SOUTH,1)
			walk(CoelhoFofinho9,SOUTH,1)
			walk(CoelhoFofinho10,SOUTH,1)
			walk(CoelhoFofinho11,SOUTH,1)
			walk(CoelhoFofinho12,SOUTH,1)
			walk(CoelhoFofinho13,SOUTH,1)
			walk(CoelhoFofinho14,SOUTH,1)
			walk(CoelhoFofinho15,SOUTH,1)
			walk(CoelhoFofinho16,SOUTH,1)
			walk(CoelhoFofinho17,SOUTH,1)
			walk(CoelhoFofinho18,SOUTH,1)
			walk(CoelhoFofinho19,SOUTH,1)

		if(usr.dir == 4)
			var/mob/CoelhoFofinho = new/mob/Huina/Coelho3(locate(usr.x,usr.y,usr.z))
			var/mob/CoelhoFofinho2 = new/mob/Huina/Coelho3(locate(usr.x,usr.y+1,usr.z))
			var/mob/CoelhoFofinho3 = new/mob/Huina/Coelho3(locate(usr.x,usr.y-1,usr.z))
			var/mob/CoelhoFofinho4 = new/mob/Huina/Coelho3(locate(usr.x,usr.y+2,usr.z))
			var/mob/CoelhoFofinho5 = new/mob/Huina/Coelho3(locate(usr.x,usr.y-2,usr.z))
			var/mob/CoelhoFofinho6 = new/mob/Huina/Coelho3(locate(usr.x,usr.y+3,usr.z))
			var/mob/CoelhoFofinho7 = new/mob/Huina/Coelho3(locate(usr.x,usr.y-3,usr.z))
			var/mob/CoelhoFofinho8 = new/mob/Huina/Coelho3(locate(usr.x,usr.y+4,usr.z))
			var/mob/CoelhoFofinho9 = new/mob/Huina/Coelho3(locate(usr.x,usr.y-4,usr.z))
			var/mob/CoelhoFofinho10 = new/mob/Huina/Coelho3(locate(usr.x,usr.y+5,usr.z))
			var/mob/CoelhoFofinho11 = new/mob/Huina/Coelho3(locate(usr.x,usr.y-5,usr.z))
			var/mob/CoelhoFofinho12 = new/mob/Huina/Coelho3(locate(usr.x,usr.y+6,usr.z))
			var/mob/CoelhoFofinho13 = new/mob/Huina/Coelho3(locate(usr.x,usr.y-6,usr.z))
			var/mob/CoelhoFofinho14 = new/mob/Huina/Coelho3(locate(usr.x,usr.y+7,usr.z))
			var/mob/CoelhoFofinho15 = new/mob/Huina/Coelho3(locate(usr.x,usr.y-7,usr.z))
			var/mob/CoelhoFofinho16 = new/mob/Huina/Coelho3(locate(usr.x,usr.y+8,usr.z))
			var/mob/CoelhoFofinho17 = new/mob/Huina/Coelho3(locate(usr.x,usr.y-8,usr.z))
			var/mob/CoelhoFofinho18 = new/mob/Huina/Coelho3(locate(usr.x,usr.y+9,usr.z))
			var/mob/CoelhoFofinho19 = new/mob/Huina/Coelho3(locate(usr.x,usr.y-9,usr.z))
			CoelhoFofinho.dono = usr
			CoelhoFofinho2.dono = usr
			CoelhoFofinho3.dono = usr
			CoelhoFofinho4.dono = usr
			CoelhoFofinho5.dono = usr
			CoelhoFofinho6.dono = usr
			CoelhoFofinho7.dono = usr
			CoelhoFofinho8.dono = usr
			CoelhoFofinho9.dono = usr
			CoelhoFofinho10.dono = usr
			CoelhoFofinho11.dono = usr
			CoelhoFofinho12.dono = usr
			CoelhoFofinho13.dono = usr
			CoelhoFofinho14.dono = usr
			CoelhoFofinho15.dono = usr
			CoelhoFofinho16.dono = usr
			CoelhoFofinho17.dono = usr
			CoelhoFofinho18.dono = usr
			CoelhoFofinho19.dono = usr
			if(usr.usandoSuimen == 1)
				CoelhoFofinho.usandoSuimen = 1
				CoelhoFofinho2.usandoSuimen = 1
				CoelhoFofinho3.usandoSuimen = 1
				CoelhoFofinho4.usandoSuimen = 1
				CoelhoFofinho5.usandoSuimen = 1
				CoelhoFofinho6.usandoSuimen = 1
				CoelhoFofinho7.usandoSuimen = 1
				CoelhoFofinho8.usandoSuimen = 1
				CoelhoFofinho9.usandoSuimen = 1
				CoelhoFofinho10.usandoSuimen = 1
				CoelhoFofinho11.usandoSuimen = 1
				CoelhoFofinho12.usandoSuimen = 1
				CoelhoFofinho13.usandoSuimen = 1
				CoelhoFofinho14.usandoSuimen = 1
				CoelhoFofinho15.usandoSuimen = 1
				CoelhoFofinho16.usandoSuimen = 1
				CoelhoFofinho17.usandoSuimen = 1
				CoelhoFofinho18.usandoSuimen = 1
				CoelhoFofinho19.usandoSuimen = 1
			walk(CoelhoFofinho,EAST,1)
			walk(CoelhoFofinho2,EAST,1)
			walk(CoelhoFofinho3,EAST,1)
			walk(CoelhoFofinho4,EAST,1)
			walk(CoelhoFofinho5,EAST,1)
			walk(CoelhoFofinho6,EAST,1)
			walk(CoelhoFofinho7,EAST,1)
			walk(CoelhoFofinho8,EAST,1)
			walk(CoelhoFofinho9,EAST,1)
			walk(CoelhoFofinho10,EAST,1)
			walk(CoelhoFofinho11,EAST,1)
			walk(CoelhoFofinho12,EAST,1)
			walk(CoelhoFofinho13,EAST,1)
			walk(CoelhoFofinho15,EAST,1)
			walk(CoelhoFofinho14,EAST,1)
			walk(CoelhoFofinho16,EAST,1)
			walk(CoelhoFofinho17,EAST,1)
			walk(CoelhoFofinho18,EAST,1)
			walk(CoelhoFofinho19,EAST,1)
		if(usr.dir == 8)
			var/mob/CoelhoFofinho = new/mob/Huina/Coelho4(locate(usr.x,usr.y,usr.z))
			var/mob/CoelhoFofinho2 = new/mob/Huina/Coelho4(locate(usr.x,usr.y+1,usr.z))
			var/mob/CoelhoFofinho3 = new/mob/Huina/Coelho4(locate(usr.x,usr.y-1,usr.z))
			var/mob/CoelhoFofinho4 = new/mob/Huina/Coelho4(locate(usr.x,usr.y+2,usr.z))
			var/mob/CoelhoFofinho5 = new/mob/Huina/Coelho4(locate(usr.x,usr.y-2,usr.z))
			var/mob/CoelhoFofinho6 = new/mob/Huina/Coelho4(locate(usr.x,usr.y+3,usr.z))
			var/mob/CoelhoFofinho7 = new/mob/Huina/Coelho4(locate(usr.x,usr.y-3,usr.z))
			var/mob/CoelhoFofinho8 = new/mob/Huina/Coelho4(locate(usr.x,usr.y+4,usr.z))
			var/mob/CoelhoFofinho9 = new/mob/Huina/Coelho4(locate(usr.x,usr.y-4,usr.z))
			var/mob/CoelhoFofinho10 = new/mob/Huina/Coelho4(locate(usr.x,usr.y+5,usr.z))
			var/mob/CoelhoFofinho11 = new/mob/Huina/Coelho4(locate(usr.x,usr.y-5,usr.z))
			var/mob/CoelhoFofinho12 = new/mob/Huina/Coelho4(locate(usr.x,usr.y+6,usr.z))
			var/mob/CoelhoFofinho13 = new/mob/Huina/Coelho4(locate(usr.x,usr.y-6,usr.z))
			var/mob/CoelhoFofinho14 = new/mob/Huina/Coelho4(locate(usr.x,usr.y+7,usr.z))
			var/mob/CoelhoFofinho15 = new/mob/Huina/Coelho4(locate(usr.x,usr.y-7,usr.z))
			var/mob/CoelhoFofinho16 = new/mob/Huina/Coelho4(locate(usr.x,usr.y+8,usr.z))
			var/mob/CoelhoFofinho17 = new/mob/Huina/Coelho4(locate(usr.x,usr.y-8,usr.z))
			var/mob/CoelhoFofinho18 = new/mob/Huina/Coelho4(locate(usr.x,usr.y+9,usr.z))
			var/mob/CoelhoFofinho19 = new/mob/Huina/Coelho4(locate(usr.x,usr.y-9,usr.z))
			CoelhoFofinho.dono = usr
			CoelhoFofinho2.dono = usr
			CoelhoFofinho3.dono = usr
			CoelhoFofinho4.dono = usr
			CoelhoFofinho5.dono = usr
			CoelhoFofinho6.dono = usr
			CoelhoFofinho7.dono = usr
			CoelhoFofinho8.dono = usr
			CoelhoFofinho9.dono = usr
			CoelhoFofinho10.dono = usr
			CoelhoFofinho11.dono = usr
			CoelhoFofinho12.dono = usr
			CoelhoFofinho13.dono = usr
			CoelhoFofinho14.dono = usr
			CoelhoFofinho15.dono = usr
			CoelhoFofinho16.dono = usr
			CoelhoFofinho17.dono = usr
			CoelhoFofinho18.dono = usr
			CoelhoFofinho19.dono = usr
			if(usr.usandoSuimen == 1)
				CoelhoFofinho.usandoSuimen = 1
				CoelhoFofinho2.usandoSuimen = 1
				CoelhoFofinho3.usandoSuimen = 1
				CoelhoFofinho4.usandoSuimen = 1
				CoelhoFofinho5.usandoSuimen = 1
				CoelhoFofinho6.usandoSuimen = 1
				CoelhoFofinho7.usandoSuimen = 1
				CoelhoFofinho8.usandoSuimen = 1
				CoelhoFofinho9.usandoSuimen = 1
				CoelhoFofinho10.usandoSuimen = 1
				CoelhoFofinho11.usandoSuimen = 1
				CoelhoFofinho12.usandoSuimen = 1
				CoelhoFofinho13.usandoSuimen = 1
				CoelhoFofinho14.usandoSuimen = 1
				CoelhoFofinho15.usandoSuimen = 1
				CoelhoFofinho16.usandoSuimen = 1
				CoelhoFofinho17.usandoSuimen = 1
				CoelhoFofinho18.usandoSuimen = 1
				CoelhoFofinho19.usandoSuimen = 1
			walk(CoelhoFofinho,WEST,1)
			walk(CoelhoFofinho2,WEST,1)
			walk(CoelhoFofinho3,WEST,1)
			walk(CoelhoFofinho4,WEST,1)
			walk(CoelhoFofinho5,WEST,1)
			walk(CoelhoFofinho6,WEST,1)
			walk(CoelhoFofinho7,WEST,1)
			walk(CoelhoFofinho8,WEST,1)
			walk(CoelhoFofinho9,WEST,1)
			walk(CoelhoFofinho10,WEST,1)
			walk(CoelhoFofinho11,WEST,1)
			walk(CoelhoFofinho12,WEST,1)
			walk(CoelhoFofinho13,WEST,1)
			walk(CoelhoFofinho14,WEST,1)
			walk(CoelhoFofinho15,WEST,1)
			walk(CoelhoFofinho16,WEST,1)
			walk(CoelhoFofinho17,WEST,1)
			walk(CoelhoFofinho18,WEST,1)
			walk(CoelhoFofinho19,WEST,1)













mob/Huina
	Coelho1
		icon = 'Coelho.dmi'
		icon_state = ""
		density = 1
		dir = 1
		Bump(atom/movable/O)
			if(istype(O, /mob/treinamento/train2))
				usr.ForcaExp += usr.xp * rand(1,5)
				usr.FolegoExp += usr.xp * rand(1,8)
				usr.ChakraExp += usr.xp * rand(1,3)
				usr.VelocidadeExp += usr.xp * rand(1,6)
				usr.LevelUp()
				return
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
							var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ControlePontos + usr.dono.InteligenciaPontos)/100)
							var/dano2 = round((usr.dono.VelocidadePontos / 10))
							var/dano = (dano1 * dano2)
							if(dano > 4)
								O.hp -= 3000
								s_damage(O,3000,"black")
								del(usr)
								KO(O)
								return
							O.hp -= dano
							s_damage(O,dano,"black")
							del(usr)
							KO(O)
					else
						var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ControlePontos + usr.dono.InteligenciaPontos)/100)
						var/dano2 = round((usr.dono.VelocidadePontos / 10))
						var/dano = (dano1 * dano2)
						if(dano > 4)
							O.hp -= 3000


							s_damage(O,3000,"black")
							del(usr)
							KO(O)
							return
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/Huina
	Coelho2
		icon = 'Coelho.dmi'
		icon_state = ""
		density = 1
		dir = 2
		Bump(atom/movable/O)
			if(istype(O, /mob/treinamento/train2))
				usr.ForcaExp += usr.xp * rand(1,5)
				usr.FolegoExp += usr.xp * rand(1,8)
				usr.ChakraExp += usr.xp * rand(1,3)
				usr.VelocidadeExp += usr.xp * rand(1,6)
				usr.LevelUp()
				return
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
							var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ControlePontos + usr.dono.InteligenciaPontos)/100)
							var/dano2 = round((usr.dono.VelocidadePontos / 10))
							var/dano = (dano1 * dano2)
							if(dano > 4)
								O.hp -= 3000


								s_damage(O,3000,"black")
								del(usr)
								KO(O)
								return
							O.hp -= dano


							s_damage(O,dano,"black")
							del(usr)
							KO(O)
					else
						var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ControlePontos + usr.dono.InteligenciaPontos)/100)
						var/dano2 = round((usr.dono.VelocidadePontos / 10))
						var/dano = (dano1 * dano2)
						if(dano > 1)
							O.hp -= 3000


							s_damage(O,3000,"black")
							del(usr)
							KO(O)
							return
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/Huina
	Coelho3
		icon = 'Coelho.dmi'
		icon_state = ""
		density = 1
		dir = 4
		Bump(atom/movable/O)
			if(istype(O, /mob/treinamento/train2))
				usr.ForcaExp += usr.xp * rand(1,5)
				usr.FolegoExp += usr.xp * rand(1,8)
				usr.ChakraExp += usr.xp * rand(1,3)
				usr.VelocidadeExp += usr.xp * rand(1,6)
				usr.LevelUp()
				return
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
							var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ControlePontos + usr.dono.InteligenciaPontos)/100)
							var/dano2 = round((usr.dono.VelocidadePontos / 10))
							var/dano = (dano1 * dano2)
							if(dano > 4)
								O.hp -= 3000


								s_damage(O,3000,"black")
								del(usr)
								KO(O)
								return
							O.hp -= dano


							s_damage(O,dano,"black")
							del(usr)
							KO(O)
					else
						var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ControlePontos + usr.dono.InteligenciaPontos)/100)
						var/dano2 = round((usr.dono.VelocidadePontos / 10))
						var/dano = (dano1 * dano2)
						if(dano > 4)
							O.hp -= 3000


							s_damage(O,3000,"black")
							del(usr)
							KO(O)
							return
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/Huina
	Coelho4
		icon = 'Coelho.dmi'
		icon_state = ""
		density = 1
		dir = 8
		Bump(atom/movable/O)
			if(istype(O, /mob/treinamento/train2))
				usr.ForcaExp += usr.xp * rand(1,5)
				usr.FolegoExp += usr.xp * rand(1,8)
				usr.ChakraExp += usr.xp * rand(1,3)
				usr.VelocidadeExp += usr.xp * rand(1,6)
				usr.LevelUp()
				return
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
							var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ControlePontos + usr.dono.InteligenciaPontos)/100)
							var/dano2 = round((usr.dono.VelocidadePontos / 10))
							var/dano = (dano1 * dano2)
							if(dano > 1)
								O.hp -= 3000


								s_damage(O,3000,"black")
								del(usr)
								KO(O)
								return
							O.hp -= dano


							s_damage(O,dano,"black")
							del(usr)
							KO(O)
					else
						var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ControlePontos + usr.dono.InteligenciaPontos)/100)
						var/dano2 = round((usr.dono.VelocidadePontos / 10))
						var/dano = (dano1 * dano2)
						if(dano > 4)
							O.hp -= 3000


							s_damage(O,3000,"black")
							del(usr)
							KO(O)
							return
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
