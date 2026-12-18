mob/var
	Nota
mob/pergaminhos
	Irichimaru
		name = "Irichimaru"
		icon = 'Mestres.dmi'
		icon_state = "konoha2"
		DblClick()
			set src in oview(2)
			var/a = new/obj/itens/Pergaminho
			var/b = new/obj/itens/Pergaminho2
			var/c = new/obj/itens/Pergaminho3
			var/d = new/obj/itens/Pergaminho6
			if(a in usr.contents)
				return
			usr.contents += a
			usr.contents += b
			usr.contents += c
			usr.contents += d
			usr << "Você recebeu os Pergaminhos Iniciais"
mob/pergaminhos
	Konami
		name = "Konami"
		icon = 'Mestres.dmi'
		icon_state = "suna1"
		DblClick()
			set src in oview(2)
			var/a = new/obj/itens/Pergaminho
			var/b = new/obj/itens/Pergaminho2
			var/c = new/obj/itens/Pergaminho3
			var/d = new/obj/itens/Pergaminho6
			if(a in usr.contents)
				return
			usr.contents += a
			usr.contents += b
			usr.contents += c
			usr.contents += d
			usr << "Você recebeu os Pergaminhos Iniciais"
mob/var
	fazendogennin
mob/GenninNPC
	Jounnin
		name = "Jounnin"
		icon = 'Mestres.dmi'
		icon_state = "konoha1"
		DblClick()
			set src in oview(2)
			if(usr.ninja == "Gennin")
				usr << "Você ja é gennin!"
				return
			if(usr.fazendogennin == 1)
				return
			usr.Nota = 0
			usr.fazendogennin = 1
			var/clones = input(usr, "Quantos clones você quer fazer?", "Exame Gennin", "") as num
			if(clones > 3)
				usr.fazendogennin = 0
				return
			if(((clones / 2)) < ((ControlePontos + InteligenciaPontos + FolegoPontos) / 100))
				usr.Nota = 0
				usr.Nota += clones
				var/list/menux = new()
				for(var/mob/T in view(10))
					menux += T
				menux -= usr
				menux += "Nada"
				var/mob/M = input("Henge No Jutsu", "Exame Gennin") in menux
				if(M == "Nada")
					return
				view(10) << "[usr.name] falou:<font color=red><b>Henge No Jutsu!"
				if(((usr.ControlePontos + usr.InteligenciaPontos + usr.FolegoPontos)) < 100)
					usr.Nota -= 1
					usr.ControleExp += usr.xp * 10
					usr.ChakraExp += usr.xp * 5
					usr.InteligenciaExp += usr.xp * 10
					usr.LevelUp()
					usr.iconx = usr.icon
					usr.icon_state = "selo"
					usr.overlays += /obj/selos/concentrando
					sleep(3)
					usr.overlays -= /obj/selos/concentrando
					usr.overlays += /obj/fumaca/fumaca
					spawn(5)
					usr.overlays -= /obj/fumaca/fumaca
					usr.icon_state = ""
					sleep(10)
					usr.icon = icon
					usr.overlays = overlays
					sleep(30)
					usr.overlays = ""
					usr.over()
					for(var/obj/itens/T in usr.contents)
						if(T.vestida == 1)
							usr.overlays += T.icon
					usr.icon = usr.iconx
		/*var/savefile/xrandom = rand(1,2)
		if(xrandom == 1)
			return
		if(xrandom == 2)
			usr.oversold = ""
			usr.oversold += M.overlays
			usr.overlays = ""
			usr.overlays = M.overlays
			usr.henge = 1
			usr.icon = M.icon
			usr.fazendo2 = 0
			spawn(200)
				usr.overlays = usr.oversold
				usr.icon = usr.iconx
				usr.henge = 0
				usr.fazendo2 = 0*/
				else
					usr.Nota += 2
					usr.iconx = usr.icon
					usr.overlays += /obj/fumaca/fumaca
					sleep(5)
					usr.overlays -= /obj/fumaca/fumaca
					usr.oversold = usr.overlays
					usr.overlays = M.overlays
					usr.iconx = usr.icon
					usr.henge = 1
					usr.icon = M.icon
					usr.fazendo2 = 0
					sleep(50)
					usr.overlays = ""
					usr.over()
					for(var/obj/itens/T in usr.contents)
						if(T.vestida == 1)
							usr.overlays += T.icon
					usr.icon = usr.iconx
				sleep(30)
				if(((usr.ControlePontos + usr.InteligenciaPontos + usr.FolegoPontos)) < 150)
					usr.overlays += /obj/fumaca/fumaca
					sleep(5)
					usr.overlays -= /obj/fumaca/fumaca
					view(10) << "[usr.name] falou:<font color=red><b>Kawamiri No Jutsu!"
					usr.Nota -= 1
				else
					usr.Nota += 3
					usr.ControleExp += usr.xp * 20
					usr.ChakraExp += usr.xp * 10
					usr.InteligenciaExp += usr.xp * 5
					usr.LevelUp()
					view(10) << "[usr.name] falou:<font color=red><b>Kawamiri No Jutsu!"
					var/mob/t = new/mob/kawamiri/madeira(locate(usr.x,usr.y,usr.z))
					t.dono = usr.name
					t.name = usr.name
					t.icon = usr.icon
					t.overlays = usr.overlays
					var/ticon = usr.icon
					usr.overlays -= usr.overlays
					usr.icon = 'xmale.dmi'
					usr.icon_state = ""
					usr.invisibility = 1
					usr.Move(locate(usr.x+1,usr.y,usr.z))
					spawn(50)
						usr.invisibility = 0
						t.icon = 'kawarimi.dmi'
						t.overlays = ""
						sleep(5)
						t.overlays += /obj/fumaca/fumaca
						sleep(5)
						t.overlays -= /obj/fumaca/fumaca
						usr.kawamiri = 0
						del(t)
						usr.fazendo3 = 0
						usr.icon_state = ""
						usr.icon = ticon
						for(var/obj/itens/T in usr.contents)
							if(T.vestida == 1)
								usr.overlays += T.icon
				if(usr.Nota > 6.9)
					var/h = new/obj/itens/Bandana
					usr.contents += h
					world << "[usr.name] passou no exame gennin com nota [usr.Nota]!"
					usr.ninja = "Gennin"
					usr.fazendogennin = 0
			else
				usr.ControleExp += usr.xp * 20
				usr.ChakraExp += usr.xp * 5
				usr.InteligenciaExp += usr.xp * 10
				usr.LevelUp()
				view(10) << "[usr.name] falou:<font color=red><b>Bushin No Jutsu!"
				usr.icon_state = "selo"
				usr.overlays += /obj/selos/concentrando
				sleep(3)
				usr.overlays -= /obj/selos/concentrando
				usr.overlays += /obj/selos/rato
				sleep(3)
				usr.overlays -= /obj/selos/rato
				usr.overlays += /obj/selos/tigre
				sleep(3)
				usr.overlays -= /obj/selos/tigre
				usr.overlays += /obj/selos/cachorro
				sleep(3)
				usr.overlays -= /obj/selos/cachorro
				usr.overlays += /obj/selos/boi
				sleep(3)
				usr.overlays -= /obj/selos/boi
				usr.overlays += /obj/selos/tigre
				sleep(3)
				usr.overlays -= /obj/selos/tigre
				var/b = 0
				loop
				if(b == clones)
					goto loop2
				var/mob/c = new/mob/personagens/clone(locate(usr.x,usr.y,usr.z))
				c.icon = usr.icon
				c.overlays = usr.overlays
				c.name = usr.name
				b += 1
				goto loop
				loop2
				usr.Nota += clones
				var/list/menux = new()
				for(var/mob/T in view(10))
					menux += T
				menux -= usr
				menux += "Nada"
				var/mob/M = input("Henge No Jutsu", "Exame Gennin") in menux
				if(M == "Nada")
					return
				view(10) << "[usr.name] falou:<font color=red><b>Henge No Jutsu!"
				if(((usr.ControlePontos + usr.InteligenciaPontos + usr.FolegoPontos)) < 100)
					usr.Nota -= 1
					usr.ControleExp += usr.xp * 10
					usr.ChakraExp += usr.xp * 5
					usr.InteligenciaExp += usr.xp * 10
					usr.LevelUp()
					usr.iconx = usr.icon
					usr.icon_state = "selo"
					usr.overlays += /obj/selos/concentrando
					sleep(3)
					usr.overlays -= /obj/selos/concentrando
					usr.overlays += /obj/fumaca/fumaca
					spawn(5)
					usr.overlays -= /obj/fumaca/fumaca
					usr.icon_state = ""
					sleep(10)
					usr.icon = icon
					usr.overlays = overlays
					sleep(30)
					usr.overlays = ""
					usr.over()
					for(var/obj/itens/T in usr.contents)
						if(T.vestida == 1)
							usr.overlays += T.icon
					usr.icon = usr.iconx
		/*var/savefile/xrandom = rand(1,2)
		if(xrandom == 1)
			return
		if(xrandom == 2)
			usr.oversold = ""
			usr.oversold += M.overlays
			usr.overlays = ""
			usr.overlays = M.overlays
			usr.henge = 1
			usr.icon = M.icon
			usr.fazendo2 = 0
			spawn(200)
				usr.overlays = usr.oversold
				usr.icon = usr.iconx
				usr.henge = 0
				usr.fazendo2 = 0*/
				else
					usr.Nota += 2
					usr.iconx = usr.icon
					usr.overlays += /obj/fumaca/fumaca
					sleep(5)
					usr.overlays -= /obj/fumaca/fumaca
					usr.oversold = usr.overlays
					usr.overlays = M.overlays
					usr.iconx = usr.icon
					usr.henge = 1
					usr.icon = M.icon
					usr.fazendo2 = 0
					sleep(50)
					usr.overlays = ""
					usr.over()
					for(var/obj/itens/T in usr.contents)
						if(T.vestida == 1)
							usr.overlays += T.icon
					usr.icon = usr.iconx
				sleep(30)
				if(((usr.ControlePontos + usr.InteligenciaPontos + usr.FolegoPontos)) < 150)
					usr.overlays += /obj/fumaca/fumaca
					sleep(5)
					usr.overlays -= /obj/fumaca/fumaca
					view(10) << "[usr.name] falou:<font color=red><b>Kawamiri No Jutsu!"
					usr.Nota -= 1
				else
					usr.Nota += 3
					usr.ControleExp += usr.xp * 20
					usr.ChakraExp += usr.xp * 10
					usr.InteligenciaExp += usr.xp * 5
					usr.LevelUp()
					view(10) << "[usr.name] falou:<font color=red><b>Kawamiri No Jutsu!"
					var/mob/t = new/mob/kawamiri/madeira(locate(usr.x,usr.y,usr.z))
					t.dono = usr.name
					t.name = usr.name
					t.icon = usr.icon
					t.overlays = usr.overlays
					var/ticon = usr.icon
					usr.overlays -= usr.overlays
					usr.icon = 'xmale.dmi'
					usr.icon_state = ""
					usr.invisibility = 1
					usr.Move(locate(usr.x+1,usr.y,usr.z))
					spawn(50)
						usr.invisibility = 0
						t.icon = 'kawarimi.dmi'
						t.overlays = ""
						sleep(5)
						t.overlays += /obj/fumaca/fumaca
						sleep(5)
						t.overlays -= /obj/fumaca/fumaca
						usr.kawamiri = 0
						del(t)
						usr.fazendo3 = 0
						usr.icon_state = ""
						usr.icon = ticon
						for(var/obj/itens/T in usr.contents)
							if(T.vestida == 1)
								usr.overlays += T.icon
				if(usr.Nota < 6.9)
					world << "[usr.name] não passou no exame gennin. Sua nota foi: [usr.Nota]!"
					usr.fazendogennin = 0
				if(usr.Nota > 6.9)
					var/h = new/obj/itens/Bandana
					usr.contents += h
					world << "[usr.name] passou no exame gennin com nota [usr.Nota]!"
					usr.fazendogennin = 0
					usr.ninja = "Gennin"
				usr.icon_state = ""
				usr.overlays = ""
				usr.over()
				for(var/obj/itens/T in usr.contents)
					if(T.vestida == 1)
						usr.overlays += T.icon
				usr.icon = usr.iconx
mob/GenninNPC
	Jounnin
		name = "Jounnin"
		icon = 'Mestres.dmi'
		icon_state = "suna3"
		DblClick()
			set src in oview(2)
			if(usr.ninja == "Gennin")
				usr << "Você ja é gennin!"
				return
			usr.Nota = 0
			var/clones = input(usr, "Quantos clones você quer fazer?", "Exame Gennin", "") as num
			if(clones > 3)
				usr.fazendogennin = 1
				return
			if(((clones / 2)) < ((ControlePontos + InteligenciaPontos + FolegoPontos) / 100))
				usr.Nota = 0
				usr.Nota += clones
				var/list/menux = new()
				for(var/mob/T in view(10))
					menux += T
				menux -= usr
				menux += "Nada"
				var/mob/M = input("Henge No Jutsu", "Exame Gennin") in menux
				if(M == "Nada")
					return
				view(10) << "[usr.name] falou:<font color=red><b>Henge No Jutsu!"
				if(((usr.ControlePontos + usr.InteligenciaPontos + usr.FolegoPontos)) < 100)
					usr.Nota -= 1
					usr.ControleExp += usr.xp * 10
					usr.ChakraExp += usr.xp * 5
					usr.InteligenciaExp += usr.xp * 10
					usr.LevelUp()
					usr.iconx = usr.icon
					usr.icon_state = "selo"
					usr.overlays += /obj/selos/concentrando
					sleep(3)
					usr.overlays -= /obj/selos/concentrando
					usr.overlays += /obj/fumaca/fumaca
					spawn(5)
					usr.overlays -= /obj/fumaca/fumaca
					usr.icon_state = ""
					sleep(10)
					usr.icon = icon
					usr.overlays = overlays
					sleep(30)
					usr.overlays = ""
					usr.over()
					for(var/obj/itens/T in usr.contents)
						if(T.vestida == 1)
							usr.overlays += T.icon
					usr.icon = usr.iconx
		/*var/savefile/xrandom = rand(1,2)
		if(xrandom == 1)
			return
		if(xrandom == 2)
			usr.oversold = ""
			usr.oversold += M.overlays
			usr.overlays = ""
			usr.overlays = M.overlays
			usr.henge = 1
			usr.icon = M.icon
			usr.fazendo2 = 0
			spawn(200)
				usr.overlays = usr.oversold
				usr.icon = usr.iconx
				usr.henge = 0
				usr.fazendo2 = 0*/
				else
					usr.Nota += 2
					usr.iconx = usr.icon
					usr.overlays += /obj/fumaca/fumaca
					sleep(5)
					usr.overlays -= /obj/fumaca/fumaca
					usr.oversold = usr.overlays
					usr.overlays = M.overlays
					usr.iconx = usr.icon
					usr.henge = 1
					usr.icon = M.icon
					usr.fazendo2 = 0
					sleep(50)
					usr.overlays = ""
					usr.over()
					for(var/obj/itens/T in usr.contents)
						if(T.vestida == 1)
							usr.overlays += T.icon
					usr.icon = usr.iconx
				sleep(30)
				if(((usr.ControlePontos + usr.InteligenciaPontos + usr.FolegoPontos)) < 150)
					usr.overlays += /obj/fumaca/fumaca
					sleep(5)
					usr.overlays -= /obj/fumaca/fumaca
					view(10) << "[usr.name] falou:<font color=red><b>Kawamiri No Jutsu!"
					usr.Nota -= 1
				else
					usr.Nota += 3
					usr.ControleExp += usr.xp * 20
					usr.ChakraExp += usr.xp * 10
					usr.InteligenciaExp += usr.xp * 5
					usr.LevelUp()
					view(10) << "[usr.name] falou:<font color=red><b>Kawamiri No Jutsu!"
					var/mob/t = new/mob/kawamiri/madeira(locate(usr.x,usr.y,usr.z))
					t.dono = usr.name
					t.name = usr.name
					t.icon = usr.icon
					t.overlays = usr.overlays
					var/ticon = usr.icon
					usr.overlays -= usr.overlays
					usr.icon = 'xmale.dmi'
					usr.icon_state = ""
					usr.invisibility = 1
					usr.Move(locate(usr.x+1,usr.y,usr.z))
					spawn(50)
						usr.invisibility = 0
						t.icon = 'kawarimi.dmi'
						t.overlays = ""
						sleep(5)
						t.overlays += /obj/fumaca/fumaca
						sleep(5)
						t.overlays -= /obj/fumaca/fumaca
						usr.kawamiri = 0
						del(t)
						usr.fazendo3 = 0
						usr.icon_state = ""
						usr.icon = ticon
						for(var/obj/itens/T in usr.contents)
							if(T.vestida == 1)
								usr.overlays += T.icon
				if(usr.Nota > 6.9)
					var/h = new/obj/itens/Bandana
					usr.contents += h
					world << "[usr.name] passou no exame gennin com nota [usr.Nota]!"
					usr.ninja = "Gennin"
					usr.fazendogennin = 0
			else
				usr.ControleExp += usr.xp * 20
				usr.ChakraExp += usr.xp * 5
				usr.InteligenciaExp += usr.xp * 10
				usr.LevelUp()
				view(10) << "[usr.name] falou:<font color=red><b>Bushin No Jutsu!"
				usr.icon_state = "selo"
				usr.overlays += /obj/selos/concentrando
				sleep(3)
				usr.overlays -= /obj/selos/concentrando
				usr.overlays += /obj/selos/rato
				sleep(3)
				usr.overlays -= /obj/selos/rato
				usr.overlays += /obj/selos/tigre
				sleep(3)
				usr.overlays -= /obj/selos/tigre
				usr.overlays += /obj/selos/cachorro
				sleep(3)
				usr.overlays -= /obj/selos/cachorro
				usr.overlays += /obj/selos/boi
				sleep(3)
				usr.overlays -= /obj/selos/boi
				usr.overlays += /obj/selos/tigre
				sleep(3)
				usr.overlays -= /obj/selos/tigre
				var/b = 0
				loop
				if(b == clones)
					goto loop2
				var/mob/c = new/mob/personagens/clone(locate(usr.x,usr.y,usr.z))
				c.icon = usr.icon
				c.overlays = usr.overlays
				c.name = usr.name
				b += 1
				goto loop
				loop2
				usr.Nota += clones
				var/list/menux = new()
				for(var/mob/T in view(10))
					menux += T
				menux -= usr
				menux += "Nada"
				var/mob/M = input("Henge No Jutsu", "Exame Gennin") in menux
				if(M == "Nada")
					return
				view(10) << "[usr.name] falou:<font color=red><b>Henge No Jutsu!"
				if(((usr.ControlePontos + usr.InteligenciaPontos + usr.FolegoPontos)) < 100)
					usr.Nota -= 1
					usr.ControleExp += usr.xp * 10
					usr.ChakraExp += usr.xp * 5
					usr.InteligenciaExp += usr.xp * 10
					usr.LevelUp()
					usr.iconx = usr.icon
					usr.icon_state = "selo"
					usr.overlays += /obj/selos/concentrando
					sleep(3)
					usr.overlays -= /obj/selos/concentrando
					usr.overlays += /obj/fumaca/fumaca
					spawn(5)
					usr.overlays -= /obj/fumaca/fumaca
					usr.icon_state = ""
					sleep(10)
					usr.icon = icon
					usr.overlays = overlays
					sleep(30)
					usr.overlays = ""
					usr.over()
					for(var/obj/itens/T in usr.contents)
						if(T.vestida == 1)
							usr.overlays += T.icon
					usr.icon = usr.iconx
		/*var/savefile/xrandom = rand(1,2)
		if(xrandom == 1)
			return
		if(xrandom == 2)
			usr.oversold = ""
			usr.oversold += M.overlays
			usr.overlays = ""
			usr.overlays = M.overlays
			usr.henge = 1
			usr.icon = M.icon
			usr.fazendo2 = 0
			spawn(200)
				usr.overlays = usr.oversold
				usr.icon = usr.iconx
				usr.henge = 0
				usr.fazendo2 = 0*/
				else
					usr.Nota += 2
					usr.iconx = usr.icon
					usr.overlays += /obj/fumaca/fumaca
					sleep(5)
					usr.overlays -= /obj/fumaca/fumaca
					usr.oversold = usr.overlays
					usr.overlays = M.overlays
					usr.iconx = usr.icon
					usr.henge = 1
					usr.icon = M.icon
					usr.fazendo2 = 0
					sleep(50)
					usr.overlays = ""
					usr.over()
					for(var/obj/itens/T in usr.contents)
						if(T.vestida == 1)
							usr.overlays += T.icon
					usr.icon = usr.iconx
				sleep(30)
				if(((usr.ControlePontos + usr.InteligenciaPontos + usr.FolegoPontos)) < 150)
					usr.overlays += /obj/fumaca/fumaca
					sleep(5)
					usr.overlays -= /obj/fumaca/fumaca
					view(10) << "[usr.name] falou:<font color=red><b>Kawamiri No Jutsu!"
					usr.Nota -= 1
				else
					usr.Nota += 3
					usr.ControleExp += usr.xp * 20
					usr.ChakraExp += usr.xp * 10
					usr.InteligenciaExp += usr.xp * 5
					usr.LevelUp()
					view(10) << "[usr.name] falou:<font color=red><b>Kawamiri No Jutsu!"
					var/mob/t = new/mob/kawamiri/madeira(locate(usr.x,usr.y,usr.z))
					t.dono = usr.name
					t.name = usr.name
					t.icon = usr.icon
					t.overlays = usr.overlays
					var/ticon = usr.icon
					usr.overlays -= usr.overlays
					usr.icon = 'xmale.dmi'
					usr.icon_state = ""
					usr.invisibility = 1
					usr.Move(locate(usr.x+1,usr.y,usr.z))
					spawn(50)
						usr.invisibility = 0
						t.icon = 'kawarimi.dmi'
						t.overlays = ""
						sleep(5)
						t.overlays += /obj/fumaca/fumaca
						sleep(5)
						t.overlays -= /obj/fumaca/fumaca
						usr.kawamiri = 0
						del(t)
						usr.fazendo3 = 0
						usr.icon_state = ""
						usr.icon = ticon
						for(var/obj/itens/T in usr.contents)
							if(T.vestida == 1)
								usr.overlays += T.icon
				if(usr.Nota < 6.9)
					world << "[usr.name] não passou no exame gennin. Sua nota foi: [usr.Nota]!"
					usr.fazendogennin = 0
				if(usr.Nota > 6.9)
					var/h = new/obj/itens/Bandana
					usr.contents += h
					world << "[usr.name] passou no exame gennin com nota [usr.Nota]!"
					usr.fazendogennin = 0
					usr.ninja = "Gennin"
				usr.icon_state = ""
				usr.overlays = ""
				usr.over()
				for(var/obj/itens/T in usr.contents)
					if(T.vestida == 1)
						usr.overlays += T.icon
				usr.icon = usr.iconx
