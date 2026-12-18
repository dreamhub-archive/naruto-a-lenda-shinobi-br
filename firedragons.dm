mob/FireDragons
	dragao1
		icon = 'FireDragons.dmi'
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
										spawn(20)
											del(usr)
									if(usr.y < O.y || usr.dir == 1)
										O.Move(locate(O.x+1,O.y,O.z))
										spawn(20)
											del(usr)
									if(usr.x > O.x || usr.dir == 8)
										O.Move(locate(O.x,O.y+1,O.z))
										spawn(20)
											del(usr)
									if(usr.x < O.x || usr.dir == 4)
										O.Move(locate(O.x,O.y-1,O.z))
										spawn(20)
											del(usr)
								else
							if(O.usandoSharingan2 == 1)
								if(usr.y > O.y || usr.dir == 2)
									O.Move(locate(O.x-1,O.y,O.z))
									spawn(20)
										del(usr)
								if(usr.y < O.y || usr.dir == 1)
									O.Move(locate(O.x+1,O.y,O.z))
									spawn(20)
										del(usr)
								if(usr.x > O.x || usr.dir == 8)
									O.Move(locate(O.x,O.y+1,O.z))
									spawn(20)
										del(usr)
								if(usr.x < O.x || usr.dir == 4)
									O.Move(locate(O.x,O.y-1,O.z))
									spawn(20)
										del(usr)
								return
						else
							var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ForcaPontos + usr.dono.InteligenciaPontos)/100)
							var/dano2 = round((usr.dono.VelocidadePontos / 10))
							var/dano = ((dano1 * dano2) * 2)
							O.hp -= dano


							s_damage(O,dano,"black")
							del(usr)
							KO(O)
					else
						var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ForcaPontos + usr.dono.InteligenciaPontos)/100)
						var/dano2 = round((usr.dono.VelocidadePontos / 10))
						var/dano = ((dano1 * dano2) * 2)
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/FireDragons
	dragao2
		icon = 'FireDragons.dmi'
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
										spawn(20)
											del(usr)
									if(usr.y < O.y || usr.dir == 1)
										O.Move(locate(O.x+1,O.y,O.z))
										spawn(20)
											del(usr)
									if(usr.x > O.x || usr.dir == 8)
										O.Move(locate(O.x,O.y+1,O.z))
										spawn(20)
											del(usr)
									if(usr.x < O.x || usr.dir == 4)
										O.Move(locate(O.x,O.y-1,O.z))
										spawn(20)
											del(usr)
								else
							if(O.usandoSharingan2 == 1)
								if(usr.y > O.y || usr.dir == 2)
									O.Move(locate(O.x-1,O.y,O.z))
									spawn(20)
										del(usr)
								if(usr.y < O.y || usr.dir == 1)
									O.Move(locate(O.x+1,O.y,O.z))
									spawn(20)
										del(usr)
								if(usr.x > O.x || usr.dir == 8)
									O.Move(locate(O.x,O.y+1,O.z))
									spawn(20)
										del(usr)
								if(usr.x < O.x || usr.dir == 4)
									O.Move(locate(O.x,O.y-1,O.z))
									spawn(20)
										del(usr)
								return
						else
							var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ForcaPontos + usr.dono.InteligenciaPontos)/100)
							var/dano2 = round((usr.dono.VelocidadePontos / 10))
							var/dano = ((dano1 * dano2) * 2)
							O.hp -= dano


							s_damage(O,dano,"black")
							del(usr)
							KO(O)
					else
						var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ForcaPontos + usr.dono.InteligenciaPontos)/100)
						var/dano2 = round((usr.dono.VelocidadePontos / 10))
						var/dano = ((dano1 * dano2) * 2)
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/FireDragons
	dragao3
		icon = 'FireDragons.dmi'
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
										spawn(20)
											del(usr)
									if(usr.y < O.y || usr.dir == 1)
										O.Move(locate(O.x+1,O.y,O.z))
										spawn(20)
											del(usr)
									if(usr.x > O.x || usr.dir == 8)
										O.Move(locate(O.x,O.y+1,O.z))
										spawn(20)
											del(usr)
									if(usr.x < O.x || usr.dir == 4)
										O.Move(locate(O.x,O.y-1,O.z))
										spawn(20)
											del(usr)
								else
							if(O.usandoSharingan2 == 1)
								if(usr.y > O.y || usr.dir == 2)
									O.Move(locate(O.x-1,O.y,O.z))
									spawn(20)
										del(usr)
								if(usr.y < O.y || usr.dir == 1)
									O.Move(locate(O.x+1,O.y,O.z))
									spawn(20)
										del(usr)
								if(usr.x > O.x || usr.dir == 8)
									O.Move(locate(O.x,O.y+1,O.z))
									spawn(20)
										del(usr)
								if(usr.x < O.x || usr.dir == 4)
									O.Move(locate(O.x,O.y-1,O.z))
									spawn(20)
										del(usr)
								return
						else
							var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ForcaPontos + usr.dono.InteligenciaPontos)/100)
							var/dano2 = round((usr.dono.VelocidadePontos / 10))
							var/dano = ((dano1 * dano2) * 2)
							O.hp -= dano


							s_damage(O,dano,"black")
							del(usr)
							KO(O)
					else
						var/dano1 = ((usr.dono.VelocidadePontos + usr.dono.ControlePontos + usr.dono.InteligenciaPontos)/100)
						var/dano2 = round((usr.dono.VelocidadePontos / 10))
						var/dano = ((dano1 * dano2) * 2)
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/FireDragons
	dragao4
		icon = 'FireDragons.dmi'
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
										spawn(20)
											del(usr)
									if(usr.y < O.y || usr.dir == 1)
										O.Move(locate(O.x+1,O.y,O.z))
										spawn(20)
											del(usr)
									if(usr.x > O.x || usr.dir == 8)
										O.Move(locate(O.x,O.y+1,O.z))
										spawn(20)
											del(usr)
									if(usr.x < O.x || usr.dir == 4)
										O.Move(locate(O.x,O.y-1,O.z))
										spawn(20)
											del(usr)
								else
							if(O.usandoSharingan2 == 1)
								if(usr.y > O.y || usr.dir == 2)
									O.Move(locate(O.x-1,O.y,O.z))
									spawn(20)
										del(usr)
								if(usr.y < O.y || usr.dir == 1)
									O.Move(locate(O.x+1,O.y,O.z))
									spawn(20)
										del(usr)
								if(usr.x > O.x || usr.dir == 8)
									O.Move(locate(O.x,O.y+1,O.z))
									spawn(20)
										del(usr)
								if(usr.x < O.x || usr.dir == 4)
									O.Move(locate(O.x,O.y-1,O.z))
									spawn(20)
										del(usr)
								return
						else
							var/dano1 = ((VelocidadePontos + ForcaPontos + FolegoPontos))
							var/dano2 = round((usr.dono.VelocidadePontos / 10))
							var/dano = ((dano1 * dano2) * 2)
							O.hp -= dano


							s_damage(O,dano,"black")
							del(usr)
							KO(O)
					else
						var/dano1 = ((VelocidadePontos + ForcaPontos + FolegoPontos))
						var/dano2 = round((usr.dono.VelocidadePontos / 10))
						var/dano = ((dano1 * dano2) * 2)
						O.hp -= dano


						s_damage(O,dano,"black")
						del(usr)
						KO(O)
			else
				del(usr)
mob/firedragons/verb/FireDragonNoJutsu()
	set category = "Jutsus"
	set name="Fire Dragon No Jutsu"
	if(usr.stamina <=5)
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
	usr.stamina -= 5

	usr.chakra -= 40

	sleep(10)
	view(10) << "[usr.name] falou:<font color=red><b> Fire Dragon No Jutsu!"
	if(((ControlePontos + InteligenciaPontos + FolegoPontos)) < 150)
		var/randomkh = rand(1,2)
		if(randomkh == 1)
			if(usr.dir == 1)
				var/mob/katon = new/mob/FireDragons/dragao1(locate(usr.x,usr.y,usr.z))
				katon.dono = usr
				if(usr.usandoSuimen == 1)
					katon.usandoSuimen = 1
				walk(katon,NORTH,1)
			if(usr.dir == 2)
				var/mob/katon = new/mob/FireDragons/dragao2(locate(usr.x,usr.y,usr.z))
				katon.dono = usr
				if(usr.usandoSuimen == 1)
					katon.usandoSuimen = 1
				walk(katon,SOUTH,1)
			if(usr.dir == 4)
				var/mob/katon = new/mob/FireDragons/dragao3(locate(usr.x,usr.y,usr.z))
				katon.dono = usr
				if(usr.usandoSuimen == 1)
					katon.usandoSuimen = 1
				walk(katon,EAST,1)
			if(usr.dir == 8)
				var/mob/katon = new/mob/FireDragons/dragao4(locate(usr.x,usr.y,usr.z))
				katon.dono = usr
				if(usr.usandoSuimen == 1)
					katon.usandoSuimen = 1
				walk(katon,WEST,1)
		else
			return
	else
		if(usr.dir == 1)
			var/mob/katon = new/mob/FireDragons/dragao1(locate(usr.x,usr.y,usr.z))
			katon.dono = usr
			if(usr.usandoSuimen == 1)
				katon.usandoSuimen = 1
			walk(katon,NORTH,1)
		if(usr.dir == 2)
			var/mob/katon = new/mob/FireDragons/dragao2(locate(usr.x,usr.y,usr.z))
			katon.dono = usr
			if(usr.usandoSuimen == 1)
				katon.usandoSuimen = 1
			walk(katon,SOUTH,1)
		if(usr.dir == 4)
			var/mob/katon = new/mob/FireDragons/dragao3(locate(usr.x,usr.y,usr.z))
			katon.dono = usr
			if(usr.usandoSuimen == 1)
				katon.usandoSuimen = 1
			walk(katon,EAST,1)
		if(usr.dir == 8)
			var/mob/katon = new/mob/FireDragons/dragao4(locate(usr.x,usr.y,usr.z))
			katon.dono = usr
			if(usr.usandoSuimen == 1)
				katon.usandoSuimen = 1
			walk(katon,WEST,1)