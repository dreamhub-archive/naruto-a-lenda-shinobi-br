mob
	proc
		KO()
			if(src.clone == 1)
				src.overlays += /obj/fumaca/fumaca
				sleep(4)
				src.overlays -= /obj/fumaca/fumaca
				del src
				return
			if(src.ko == 1)
				usr << "[src] está agonizado, finalize-o!"
				return
			if(src.hp <= 0)
				view(10) << "<b>[src] está agonizado!!</b>"
				src.ko = 1
				src.move = 0
				spawn(50)
					src.ko = 0
proc
	KO(var/mob/M)
		if(M.clone == 1)
			M.overlays += /obj/fumaca/fumaca
			sleep(4)
			M.overlays -= /obj/fumaca/fumaca
			del M
			return
		if(M.ko == 1)
			usr << "[src] está agonizado, finalize-o!"
			return
		if(M.hp <= 0)
			view(10) << "<b>[M] está agonizado!!</b>"
			M.ko = 1
			M.move = 0
			spawn(50)
				M.ko = 0
turf/proc
	KO(var/mob/M)
		if(M.clone == 1)
			M.overlays += /obj/fumaca/fumaca
			sleep(4)
			M.overlays -= /obj/fumaca/fumaca
			del M
			return
		if(M.ko == 1)
			usr << "[src] está agonizado, finalize-o!"
			return
		if(M.hp <= 0)
			view(10) << "<b>[M] está agonizado!!</b>"
			M.ko = 1
			M.move = 0
			spawn(50)
				M.ko = 0