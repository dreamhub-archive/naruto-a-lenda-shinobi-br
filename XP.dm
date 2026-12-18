mob/XP
	JounninXP
		icon = 'Jounnins.dmi'
		icon_state = ""
		density = 1
		DblClick()
			set src in oview(10)
			usr.xp = src.xp
		New()
			var/savefile/T=new("XP.txt")
			T>>(usr.xp)


mob/XP
	JounninXP2
		icon = 'Jounninss.dmi'
		icon_state = ""
		density = 1
		DblClick()
			set src in oview(10)
			usr.xp = src.xp
		New()
			var/savefile/T=new("XP.txt")
			T>>(usr.xp)

mob/XP
	JounninXP3
		icon = 'Jounninsn.dmi'
		icon_state = ""
		density = 1
		DblClick()
			set src in oview(10)
			usr.xp = src.xp
		New()
			var/savefile/T=new("XP.txt")
			T>>(usr.xp)