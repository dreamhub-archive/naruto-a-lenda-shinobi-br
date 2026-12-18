mob/var
	commarionete
turf
	Click(atom/movable/object, location)
		for(var/mob/personagens/clone3/M in view(9))
			if(usr.comandando == M.name)
				var/savefile/x = (object.x - M.x)
				if(x < 0)
					var/savefile/x1 = (x * -1)
					loop
					if(x1 > 0)
						M.Move(locate(M.x-1,M.y,M.z))
						usr.client.eye = M.loc
						x1 -= 1
						sleep(3)
						goto loop
				if(x > 0)
					var/savefile/x2 = x
					loop
					if(x2 > 0)
						M.Move(locate(M.x+1,M.y,M.z))
						usr.client.eye = M.loc
						x2 -= 1
						sleep(3)
						goto loop



				var/y = (object.y - M.y)
				if(y < 0)
					var/y1 = (y * -1)
					loop
					if(y1 > 0)
						M.Move(locate(M.x,M.y-1,M.z))
						usr.client.eye = M.loc
						y1 -= 1
						sleep(3)
						goto loop
				if(y > 0)
					var/y2 =y
					loop
					if(y2 > 0)
						M.Move(locate(M.x,M.y+1,M.z))
						usr.client.eye = M.loc
						y2 -= 1
						sleep(3)
						goto loop
		if(usr.commarionete == 0)
			return
		if(object.density == 1)
			return
		for(var/mob/marionete/M in world)
			if(M.donoo == usr)
				var/savefile/x = (object.x - M.x)
				if(x < 0)
					var/savefile/x1 = (x * -1)
					loop
					if(x1 > 0)
						M.Move(locate(M.x-1,M.y,M.z))
						usr.client.eye = M.loc
						x1 -= 1
						sleep(5)
						goto loop
				if(x > 0)
					var/savefile/x2 = x
					loop
					if(x2 > 0)
						M.Move(locate(M.x+1,M.y,M.z))
						usr.client.eye = M.loc
						x2 -= 1
						sleep(5)
						goto loop



				var/y = (object.y - M.y)
				if(y < 0)
					var/y1 = (y * -1)
					loop
					if(y1 > 0)
						M.Move(locate(M.x,M.y-1,M.z))
						usr.client.eye = M.loc
						y1 -= 1
						sleep(5)
						goto loop
				if(y > 0)
					var/y2 =y
					loop
					if(y2 > 0)
						M.Move(locate(M.x,M.y+1,M.z))
						usr.client.eye = M.loc
						y2 -= 1
						sleep(5)
						goto loop