mob/var
	correndo = 0
	velocidade = 2

client/Move()
	if(mob.correndo <= 0)
		mob.correndo = 1
		..()
		sleep(mob.velocidade)
		mob.correndo = 0
	if(mob.corre==1)
		if(mob.stamina<=5)
			mob << "<font color=red>Você Está Sem Energia e Parou de Correr!"
			mob.corre = 0
			mob.velocidade = 2
			return
		else
			usr.stamina -= 2
	else
		return


mob/Login()
	src.correndo = 0
	if(src.peso==0&&src.peso2==0&&src.peso3==0)
		src.velocidade = 2
	..()


// Quanto menos a velocidade mais rápido ele fica xD