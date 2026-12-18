mob/Login()
	..()
	if(src.move==0)
		src.move=1
	if(src.move>=2)
		src.move=2
	if(src.speak==2)
		src.speak=2
	if(src.speak==1)
		src.speak=0
	src.icon_state = ""
	src.falar = 1
	src.density = 1
	src.move = 1
	src.eye = client.eye
	src.name = usr.name
	src.client.perspective = EYE_PERSPECTIVE
	src.xp = 5
	usr.xp = 5
	src.MizuBunshin = 0
	src.SunaBunshin = 0
	src.ukage = 0
	src.usandorasengan = 0
	src.usandodarkchidori = 0
	src.usandorasenshuriken = 0
	src.usandogurenrasengan = 0
	src.usandoOodamarasengan = 0
	src.usandofuutonrasengan = 0
	src.usandochidori = 0
	src.insoco = 0
	src:sight = 0
	src.clans()
	src.invisibility = 0
	src.fazendo = 0
	src.fazendo1 = 0
	src.fazendo2 = 0
	src.fazendo3 = 0
	src.daisan = 0
	src.marionete_ativada = 0
	src.usandokage =0
	src.antiflood=0
	src.aguardescanso=0
	src.descansando2=0
	//over()
	//browser()

proc/BanGuy(mob/personagens/M as mob)
	var/savefile/F = new("Bans.sav")
	F["[M.key]"] << M.key
proc/CheckBan(mob/personagens/M as mob)
	var/savefile/F = new("Bans.sav")
	var/checking
	F["[M.key]"] >> checking
	if(M.key == checking)
		M << "Você está banido!"
		del(M)
mob/var
	xp



mob/Logout(mob/M)
	del(src)

mob/Logout()
	if (istype(src,/mob/other/choosing_character))
		src.dono = ""
		del(src)
		return
	world << "<font size='1'><b><font color = aqua>[src.name] Saiu Do Server!"
	src.dono = ""
	del(src)

client/proc/SaveMob()
	if(!ismob(src.mob))
		return
	else
		var/firstletter=copytext(src.ckey, 1, 2)
		var/savefile/F = new("players/[firstletter]/[src.ckey].sav")
		var/char_ckey = cKey(src.mob.name)
		F["/[ckey]/[char_ckey]"]<<src.mob
		return
		/*if(!fexists("nomes/[src.mob.name].sav"))
			var/savefile/D = new("nomes/[src.mob.name].sav")
			D << "[src.mob.name]"*/

mob/proc/LoadMob(char_ckey)
	if(!ismob(src))
		return
	else
		var/firstletter=copytext(src.ckey, 1, 2)
		var/savefile/F = new("players/[firstletter]/[src.ckey].sav")
		F["/[ckey]/[char_ckey]"]>>src
		return

client
	default_verb_category = null
	script = "<STYLE>BODY {background: black; color: white}</STYLE>"
	New()
		..()
		new/obj/hp/HP(src)
		new/obj/stamina/Stamina(src)
		new/obj/chakra/Chakra(src)
		new/obj/x1(src)
		new/obj/x2(src)
		new/obj/x3(src)
		new/obj/x4(src)
		new/obj/x5(src)
		new/obj/x6(src)
		new/obj/x7(src)
		new/obj/x8(src)
		new/obj/x9(src)
		new/obj/x10(src)
		new/obj/Atacar(src)
		new/obj/Atacar2(src)
		new/obj/Descansar(src)
		new/obj/Descansar2(src)
		new/obj/Finalizar(src)
		new/obj/Finalizar2(src)
		new/obj/Concentrar(src)
		new/obj/Concentrar2(src)
		new/obj/Concentrar3(src)

client/Del()
	if (istype(src.mob, /mob/other/choosing_character))
		return ..()

	src.SaveMob()
	return ..()

/*client/Del()
	if (istype(src.mob, /mob/other/choosing_character))
		return ..()
	if(ismob(src.mob))
		if(src.mob.usandodarkchidori == 1)
			src.mob.overlays -= /mob/foda2/Chidoridark
			src.mob.usandodarkchidori = 0
			src.mob.antiflood = 0
		if(src.mob.usandochidori == 1)
			src.mob.overlays -= /mob/foda/Chidori
			src.mob.usandochidori = 0
			src.mob.antiflood = 0
		if(src.mob.usandoOodamarasengan)
			src.mob.overlays -= /mob/foda/OodamaRasengan
			src.mob.usandoOodamarasengan = 0
			src.mob.antiflood = 0
		if(src.mob.usandorasenshuriken == 1)
			src.mob.overlays -= /mob/foda/Rasenshuriken
			src.mob.usandorasenshuriken = 0
			src.mob.antiflood = 0
		if(src.mob.usandogurenrasengan == 1)
			src.mob.overlays -= /mob/foda/GurenRasengan
			src.mob.usandogurenrasengan = 0
			src.mob.antiflood = 0
		if(src.mob.usandofuutonrasengan == 1)
			src.mob.overlays -= /mob/foda/FuutonRasengan
			src.mob.usandofuutonrasengan = 0
			src.mob.antiflood = 0
		if(src.mob.usandorasengan == 1)
			src.mob.overlays -= /mob/foda/Rasengan
			src.mob.usandorasengan = 0
			src.mob.antiflood = 0
		if(src.mob.mokutando == 1)
			src.mob.mokutando = 0
			for(var/obj/mokuton/R in world)
				if(R.dono == src.mob)
					del(R)
					continue
		src.SaveMob()
		return ..()
	else
		return ..()*/

mob/proc

	title_music()

		var/music_choose = 0
		music_choose += rand(1,1)

		if(music_choose == 1)
			usr << sound('musica1.wma')
			music_choose = 0
			..()

mob/other/choosing_character
	Login()
		..()
		usr.loc=locate(79,10,2)
		usr.move = 0
		src.ChooseCharacter()
	proc
		ChooseCharacter()
			var/list/characters = src.CharacterList()
			title_music()
			var/newCharacterChoice = "Novo Personagem"
			var/list/menu = new()
			menu += characters
			var/char =src.CharacterList3()
			if(char < 4)
				menu += newCharacterChoice
			var/result = input("Criação de Personagem", "Naruto Ninja Dattebayo BR") in menu
			if (result == newCharacterChoice)
				src.CriarNewCharacter()
			else
				switch(alert("O que você deseja fazer com [result]", "Naruto Ninja Dattebayo BR","Carregar","Deletar","Voltar"))
					if("Carregar")
						var/success = src.LoadMob(result)
						if (success)
							del(src)
						else
							src.ChooseCharacter()
					if("Deletar")
						switch(alert("Você tem certeza que deseja deletar [result]?", "Naruto Ninja Dattebayo BR","Sim","Não"))
							if("Sim")
								var/firstletter=copytext(src.ckey, 1, 2)
								var/savefile/F = new("players/[firstletter]/[src.ckey].sav")
								F.cd = "/[ckey]/"
								F.dir.Remove(result)
								switch(alert("[result] foi deletado com sucesso!","Naruto Ninja Dattebayo BR","Ok"))
									if("Ok")
										src.ChooseCharacter()
							if("Não")
								src.ChooseCharacter()
					if("Voltar")
						src.ChooseCharacter()
		/*ListaNomes()
			var/savefile/F = new("players/nomes.sav")
			var/list/nicks = F.dir
			return nicks*/
		CharacterList()
			var/firstletter=copytext(src.ckey, 1, 2)
			var/savefile/F = new("players/[firstletter]/[src.ckey].sav")
			F.cd = "/[ckey]"
			var/list/characters = F.dir
			return characters
		CharacterList2()
			var/firstletter=copytext(src.ckey, 1, 2)
			var/savefile/F = new("players/[firstletter]/[src.ckey].sav")
			F.cd = "/[ckey]"
			var/list/pers = F.dir
			return pers
		CharacterList3()
			var/firstletter=copytext(src.ckey, 1, 2)
			var/savefile/F = new("players/[firstletter]/[src.ckey].sav")
			F.cd = "/[ckey]"
			var/list/T = F.dir
			return T.len



mob/other/choosing_character/proc/CriarNewCharacter()


	var/nome = input(src, "Qual seu nome?", "Criação de Personagem", "") as null|text

	var/ckey_name = ckey(nome)
	var/list/characters = CharacterList()
	if(nome in characters)
		alert("Escolha outro nome. Você será desconectado por medida de Segurança")
		del(src)
		return
	if (characters.Find(ckey_name))
		alert("Você não pode usar esse nome. Porfavor escolha outro.")
		src.CriarNewCharacter()
		return
	if(lentext(nome) >= 15)
		alert("Você so pode por menos que 15 caracteres no seu nome!")
		src.CriarNewCharacter()
		return
	if(lentext(nome) <= 2)
		alert("Você deve ter mais que 2 caracteres no seu nome!")
		src.CriarNewCharacter()
		return
	var/mob/new_mob
	new_mob = new /mob/personagens/humano()
	new_mob.hp = 100
	new_mob.chakra = 60
	new_mob.hpmax = 100
	new_mob.chakramax = 60
	new_mob.stamina = 100
	new_mob.maxstamina = 100
	new_mob.dinheiro = 10
	new_mob.dinb = 0
	new_mob.status = "Normal"
	new_mob.maxstamina = 100
	new_mob.falar = 1


	new_mob.ControleNvl = 1
	new_mob.ForcaNvl = 1
	new_mob.VelocidadeNvl = 1
	new_mob.InteligenciaNvl = 1
	new_mob.ChakraNvl = 1
	new_mob.FolegoNvl = 1

	new_mob.ControleExp = 0
	new_mob.ForcaExp = 0
	new_mob.VelocidadeExp = 0
	new_mob.InteligenciaExp = 0
	new_mob.ChakraExp = 0
	new_mob.FolegoExp = 0

	new_mob.ControleExpMax = 50
	new_mob.ForcaExpMax = 50
	new_mob.VelocidadeExpMax = 50
	new_mob.InteligenciaExpMax = 50
	new_mob.ChakraExpMax = 50
	new_mob.FolegoExpMax = 50

	new_mob.clan = "Nenhum"
	new_mob.npc = 0


	new_mob.descansando = 0
	new_mob.descansando2 = 0



	new_mob.npp = 0
	new_mob.name = nome
	new_mob.icon = ""

	new_mob.bsh = ""

	new_mob.hair = ""



	new_mob.kawamiri = 0
	new_mob.henge = 0
	new_mob.aprendeupersonagens = 0
	new_mob.aprendeuHenge = 0
	new_mob.aprendeuKawamiri = 0

	new_mob.aprendeutsuuga = 0
	new_mob.aprendeugatsuuga = 0
	new_mob.aprendeugarouga = 0
	new_mob.aprendeujujinbunshin = 0
	new_mob.usandorasengan = 0
	new_mob.usandodarkchidori = 0
	new_mob.usandorasenshuriken = 0
	new_mob.usandogurenrasengan = 0
	new_mob.usandofuutonrasengan = 0
	new_mob.usandoOodamarasengan = 0
	new_mob.usandochidori = 0
	new_mob.insoco = 0
	new_mob.aprendeuJyuuken = 0
	new_mob.aprendeuByakugan = 1
	new_mob.aprendeucorrer = 1
	new_mob.aprendeuHakkeshouKaiten = 0
	new_mob.aprendeuHakkeKuushou = 0
	new_mob.aprendeuHakkeRokujuuyonshou = 0
	new_mob.aprendeuHakkeHyakunijuuhasshou = 0
	new_mob.aprendeuNikudanSensha = 0
	new_mob.aprendeurasenshuriken = 0
	new_mob.aprendeugurenrasengan = 0
	new_mob.aprendeufuutonrasengan = 0
	new_mob.aprendeuOodamarasengan = 0
	new_mob.aprendeusexynojutsu = 0
	new_mob.aprendeuRasengan = 0
	new_mob.aprendeuZanzoken = 0
	new_mob.aprendeuKage = 0
	new_mob.aprendeuMokutonNoJutsu = 0
	new_mob.aprendeuMokutonNoJutsu2 = 0
	new_mob.aprendeuMokutonBunshin = 0
	new_mob.aprendeuMokutonJubakyEison = 0
	new_mob.aprendeuMokutonShichuurou = 0
	new_mob.aprendeuBubunBaikaNoJutsu = 0
	new_mob.aprendeuChoukaihou = 0
	new_mob.aprendeuHakkeSanbyakurokujyuuisshisa = 0
	new_mob.aprendeugouka = 0
	new_mob.aprendeuKatonHousenka = 0
	new_mob.aprendeuchidori1 = 0
	new_mob.aprendeudarkchidori = 0
	new_mob.aprendeuChidori = 0
	new_mob.aprendeuchidorinagashi = 0
	new_mob.aprendeukirin = 0
	new_mob.aprendeuNikudanHariSensha = 0
	new_mob.aprendeuHourengan1 = 0
	new_mob.aprendeuHourengan2 = 0
	new_mob.aprendeuHourengan3 = 0
	new_mob.aprendeums = 0
	new_mob.aprendeuryuuka = 0
	new_mob.aprendeuSharigan1 = 0
	new_mob.aprendeuKikaichuuNoJutsu = 0
	new_mob.aprendeuKikaiBushinNoJutsu = 0
	new_mob.aprendeuMushikame = 0
	new_mob.aprendeuKageManeNoJutsu = 0
	new_mob.aprendeuKageShibariNoJutsu = 0

	new_mob.aprendeuSunaShurikenNoJutsu = 0
	new_mob.aprendeuDaisannoMe = 0
	new_mob.aprendeuSunaBunshin = 0
	new_mob.aprendeuSunaNoMuya = 0
	new_mob.aprendeuSunaOtori = 0
	new_mob.aprendeuRyuusaBakuryuNoJutsu = 0
	new_mob.aprendeuSabakuKyuu = 0
	new_mob.aprendeuSabakuSousou = 0

	new_mob.aprendeuFuusam = 0
	new_mob.aprendeufusajinNoJutsu = 0
	new_mob.aprendeufusajinNoJutsu2 = 0
	new_mob.aprendeukirikiri = 0
	new_mob.temEscaravelho = 0
	new_mob.temPuppet = 0
	new_mob.temMumia = 0
	new_mob.temHumana = 0
	new_mob.aprendeuCombo1 = 0
	new_mob.aprendeuCombo2 = 0
	new_mob.aprendeuKonohaNoSepuu = 0
	new_mob.aprendeuKonohaNoRepuu = 0
	new_mob.aprendeuAbrirPortao = 0
	new_mob.aprendeuLotusSecundario = 0
	new_mob.aprendeuChiyute1 = 0
	new_mob.aprendeuChiyute2 = 0
	new_mob.aprendeuChiyute3 = 0
	new_mob.aprendeuChakranoMesu = 0
	new_mob.aprendeuChakranoMesu2 = 0
	new_mob.aprendeuDekopin = 0
	new_mob.aprendeuShousen = 0
	new_mob.aprendeuChuusuuseiBiribiri = 0
	new_mob.aprendeuShousen2 = 0
	new_mob.aprendeuSuishuuha = 0
	new_mob.aprendeuSuiton = 0
	new_mob.aprendeuSuirou = 0
	new_mob.aprendeuSuitonSuiryuudanNoJutsu = 0
	new_mob.aprendeuMizuBunshin = 0

/*
	var/turf/locatex = locate(1,70,1)
	new_mob.loc = locatex
	usr:loc = locatex
	new_mob.x = 9
	new_mob.y = 985
	new_mob.z = 1*/
	new_mob.rankd = 0
	new_mob.rankc = 0
	new_mob.rankb = 0
	new_mob.ranka = 0
	new_mob.ranks = 0
	new_mob.invisibility = 1
	new_mob.loc = locate(10,10,2)
	new_mob.x = 10
	new_mob.y = 10
	new_mob.z = 2
	new_mob.see_invisible = 1
	new_mob.inagua = 0
	new_mob.golpeado = 1
	new_mob.team = rgb(0,0,255)
	new_mob.ninja = "Estudante"
	src.client.mob = new_mob
	alert("Escolha seu sexo!")
mob/personagens/humano
	Bump(mob/personagens/M)
		..()
		if(istype(M,/mob/personagens))
			if(usr.gatsuuga == 1)
				spawn(10)
					var/ataque = round((((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos) + (usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) / 2))
					var/dano1 = (ataque * 4)
					var/defesa = ((M.VelocidadePontos + M.ControlePontos))
					var/dano2 = (defesa)
					var/dano3 = (dano1 - dano2)
					if(dano3 < 0)
						return
					if(dano3 > dano3)
						M.hp -= round(((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos) / 5))
						M.KO()
					M.hp -= round(dano3 * 3.5)
					M.KO()
		if(istype(M,/mob/personagens))
			if(usr.garouga == 1)
				spawn(10)
					var/ataque = round((((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos) + (usr.VelocidadePontos + usr.ForcaPontos + usr.InteligenciaPontos)) / 2))
					var/dano1 = (ataque * 3)
					var/defesa = ((M.VelocidadePontos + M.ControlePontos))
					var/dano2 = (defesa)
					var/dano3 = (dano1 - dano2)
					if(dano3 < 0)
						return
					if(dano3 > dano3)
						M.hp -= round(((usr.VelocidadePontos + usr.ControlePontos + usr.InteligenciaPontos) / 7))
						M.KO()
					M.hp -= round(dano3 * 5.5)
					M.KO()

mob
	Login()
		..()
		if (!istype(src, /mob/other/choosing_character))
			..()
	Write(savefile/F)
		..()

		F["last_x"] << x
		F["last_y"] << y
		F["last_z"] << z

	Read(savefile/F)
		..()
		var/last_x
		var/last_y
		var/last_z
		F["last_x"] >> last_x
		F["last_y"] >> last_y
		F["last_z"] >> last_z
		loc = locate(last_x, last_y, last_z)
		world << "<font size='1'><b><font color = yellow>[name] Entrou No Server!"
		usr.Verificar()
		usr.Verificar1()
		usr.Verificar2()
		if(z == 3)
			if(src.ninja == "Akatsuki")
				src.loc = locate(23,535,2)
				src.client.eye = src.loc
			if(src.vila == "Suna")
				src.loc = locate(112,189,1)
				src.client.eye = src.loc
			if(src.vila == "Nevoa")
				src.loc = locate(868,83,1)
				src.client.eye = src.loc
			else
				src.loc = locate(455,661,1)
				src.client.eye = src.loc
		if(usr.aprendeuSharigan1 == 1)
			usr.verbs += /mob/uchiha/verb/Sharingan
		if(usr.aprendeupersonagens == 1)
			usr.verbs += /mob/basicos/verb/BushinNoJutsu
		if(usr.aprendeuHenge == 1)
			usr.verbs += /mob/basicos/verb/HengeNoJutsu
		if(usr.aprendeuKawamiri == 1)
			usr.verbs += /mob/basicos/verb/KawamiriNoJutsu
		if(usr.aprendeucorrer == 1)
			usr.verbs += /mob/verb/Correr
		if(usr.aprendeuKatonHousenka == 1)
			usr.verbs += /mob/basicos/verb/KatonHousenkaNoJutsu
		if(usr.aprendeuDoryu == 1)
			usr.verbs += /mob/basicos/verb/DotonDoryuDangoNoJutsu
		if(usr.aprendeuSuimen == 1)
			usr.verbs += /mob/basicos/verb/SuimenNoJutsu
		if(usr.aprendeuKinibori == 1)
			usr.verbs += /mob/basicos/verb/Kinibori
		if(usr.aprendeuSuiryuudanNoJutsu == 1)
			usr.verbs += /mob/jounnin/verb/SuitonSuiryuudanNoJutsu
		if(aprendeuKonohaShurikenNoJutsu == 1)
			usr.verbs += /mob/basicos/verb/KonohaShurikenNoJutsu
		if(FireDragonNoJutsu == 1)
			usr.verbs += /mob/firedragons/verb/FireDragonNoJutsu
		if(usr.aprendeuSuiton == 1)
			usr.verbs += /mob/Nevoa/verb/Suiton
		if(usr.aprendeuKawaraShuriken == 1)
			usr.verbs += /mob/basicos/verb/KawaraShurikenNoJutsu
		if(aprendeuKoriShinchuunoJutsu == 1)
			usr.verbs += /mob/genjutsus/verb/KoriShinchuunoJutsu
		if(aprendeuNehanShoujanoJutsu == 1)
			usr.verbs += /mob/genjutsus/verb/NehanShoujanoJutsu
		if(usr.aprendeuKasumiJuuhanoJutsu == 1)
			usr.verbs += /mob/genjutsus/verb/KasumiJuuhanoJutsu
		if(usr.aprendeuKikaiEscudonoJutsu == 1)
			usr.verbs += /mob/Aburame/verb/KikaiEscudonoJutsu
		if(usr.aprendeuKage == 1)
			usr.verbs += /mob/jutsus/verb/KageBunshin
		if(usr.ninja == "Hokage")
			usr.xp = 20
		if(usr.ninja == "Kazekage")
			usr.xp = 20
		if(usr.ninja == "Mizukage")
			usr.xp = 20
		if(usr.ninja == "Akatsuki")
			usr.xp = 15
		if(usr.ninja == "Jounnin")
			usr.xp = 11
		if(usr.ninja == "Sannin")
			usr.xp = 17
		if(usr.ninja == "Anbu")
			usr.xp = 14
		if(usr.ninja == "Chunnin")
			usr.xp = 8
		src.insoco = 0
//		src.Autosave()
		return ..()
	proc
		clans()
			..()
			if(usr.portao > 0)
				usr.VelocidadePontos -= 5
				usr.ForcaPontos -= 10
				usr.InteligenciaPontos -= 5
			if(usr.portao > 1)
				usr.VelocidadePontos -= 10
				usr.ForcaPontos -= 10
				usr.InteligenciaPontos -= 10
			if(usr.portao > 2)
				usr.VelocidadePontos -= 15
				usr.ForcaPontos -= 15
				usr.InteligenciaPontos -= 10
			if(usr.portao > 3)
				usr.VelocidadePontos -= 15
				usr.ForcaPontos -= 20
				usr.InteligenciaPontos -= 15
			if(usr.portao > 4)
				usr.VelocidadePontos -= 20
				usr.ForcaPontos -= 30
				usr.InteligenciaPontos -= 20
			if(usr.portao > 5)
				usr.VelocidadePontos -= 30
				usr.ForcaPontos -= 20
				usr.InteligenciaPontos -= 30
			if(usr.portao > 6)
				usr.VelocidadePontos -= 40
				usr.ForcaPontos -= 40
				usr.InteligenciaPontos -= 40
			if(usr.portao > 7)
				usr.VelocidadePontos -= 60
				usr.ForcaPontos -= 60
				usr.InteligenciaPontos -= 60
			usr.portao = 0
			if(usr.ninja == "Hokage")
				usr.xp = 20
			if(usr.ninja == "Kazekage")
				usr.xp = 20
			if(usr.ninja == "Akatsuki")
				usr.xp = 15
			if(usr.ninja == "Jounnin")
				usr.xp = 11
			if(usr.ninja == "Sannin")
				usr.xp = 17
			usr.ControlePontos = usr.ControlePontosS
			usr.ForcaPontos = usr.ForcaPontosS
			usr.VelocidadePontos = usr.VelocidadePontosS
			usr.FolegoPontos = usr.FolegoPontosS
			usr.InteligenciaPontos = usr.InteligenciaPontosS
			usr.VelocidadePontosS = usr.VelocidadePontos
			usr.ForcaPontosS = usr.ForcaPontos
			usr.InteligenciaPontosS = usr.InteligenciaPontos
			usr.FolegoPontosS = usr.FolegoPontos
			usr.ControlePontosS = usr.ControlePontos
			if(usr.ninja != "Estudante")
				usr.verbs += /mob/basicos/verb/Raizouikazuchi
			if(usr.clan == "Momochi")
				if(usr.aprendeuSuiton == 1)
					usr.verbs += /mob/Nevoa/verb/Suiton
				if(usr.aprendeuSuirou == 1)
					usr.verbs += /mob/nevoa/verb/Suirou
				if(usr.aprendeuMizuBunshin == 1)
					usr.verbs += /mob/nevoa/verb/MizuBunshin
				if(usr.aprendeuSuitonSuiryuudanNoJutsu == 1)
					usr.verbs += /mob/nevoa/verb/SuitonSuiryuudanNoJutsu
				if(usr.aprendeuSuishuuha == 1)
					usr.verbs += /mob/nevoa/verb/Suishuuha
				if(usr.aprendeuShunshin == 1)
					usr.verbs += /mob/nevoa/verb/Shunshin
			if(usr.clan == "Koori")
				if(usr.aprendeuSuiton == 1)
					usr.verbs += /mob/Nevoa/verb/Suiton
				if(usr.aprendeuSuirou == 1)
					usr.verbs += /mob/nevoa/verb/Suirou
				if(usr.aprendeuMizuBunshin == 1)
					usr.verbs += /mob/nevoa/verb/MizuBunshin
				if(usr.aprendeuSuitonSuiryuudanNoJutsu == 1)
					usr.verbs += /mob/nevoa/verb/SuitonSuiryuudanNoJutsu
				if(usr.aprendeuSuishuuha == 1)
					usr.verbs += /mob/nevoa/verb/Suishuuha
				if(usr.aprendeuMakyouHyoushou == 1)
					usr.verbs += /mob/nevoa/verb/MakyouHyoushou

			if(usr.clan == "Inuzuka")
				usr.verbs += /mob/inuzuka/verb/Atacar
				usr.verbs += /mob/inuzuka/verb/Pegar
				usr.verbs += /mob/inuzuka/verb/Caminhar
				usr.verbs += /mob/inuzuka/verb/Seguir
				usr.verbs += /mob/inuzuka/verb/Farejar
				if(usr.aprendeutsuuga == 1)
					usr.verbs += /mob/inuzuka/verb/Tsuuga
				if(usr.aprendeugatsuuga == 1)
					usr.verbs += /mob/inuzuka/verb/Gatsuuga
				if(usr.aprendeugarouga == 1)
					usr.verbs += /mob/inuzuka/verb/Garouga
				if(usr.aprendeujujinbunshin == 1)
					usr.verbs += /mob/inuzuka/verb/jujinbunshin
				usr.overlays -= 'cachorro_cabeca.dmi'
				usr.overlays += 'cachorro_cabeca.dmi'
				return
			if(usr.clan == "Hyuuga")
				if(usr.aprendeuJyuuken == 1)
					usr.verbs += /mob/Hyuuga/verb/Jyuuken
				if(usr.aprendeuByakugan == 1)
					usr.verbs += /mob/Hyuuga/verb/Byakugan
				if(usr.aprendeuHakkeshouKaiten == 1)
					usr.verbs += /mob/Hyuuga/verb/HakkeshouKaiten
				if(usr.aprendeuHakkeRokujuuyonshou == 1)
					usr.verbs += /mob/Hyuuga/verb/HakkeRokujuuyonshou
				if(usr.aprendeuHakkeHyakunijuuhasshou == 1)
					usr.verbs += /mob/Hyuuga/verb/HakkeHyakunijuuhasshou
				if(usr.aprendeuHakkeKuushou == 1)
					usr.verbs += /mob/Hyuuga/verb/HakkeKuushou
				if(usr.aprendeuHakkeSanbyakurokujyuuisshisa == 1)
					usr.verbs += /mob/Hyuuga/verb/HakkeSanbyakurokujyuuisshisa
				return
			if(usr.clan == "Akimichi")
				if(usr.aprendeuNikudanSensha == 1)
					usr.verbs += /mob/Akimichi/verb/NikudanSensha
				if(usr.aprendeuBubunBaikaNoJutsu == 1)
					usr.verbs += /mob/Akimichi/verb/BubunBaikaNoJutsu
				if(usr.aprendeuHourengan1 == 1)
					usr.verbs += /mob/Akimichi/verb/Hourengan1
				if(usr.aprendeuNikudanHariSensha == 1)
					usr.verbs += /mob/Akimichi/verb/NikudanHariSensha
				if(usr.aprendeuHourengan2 == 1)
					usr.verbs += /mob/Akimichi/verb/Hourengan2
				if(usr.aprendeuHourengan3 == 1)
					usr.verbs += /mob/Akimichi/verb/Hourengan3
				if(usr.aprendeuChoukaihou == 1)
					usr.verbs += /mob/Akimichi/verb/Choukaihou
				return
			if(usr.clan == "Uchiha")
				if(usr.aprendeuKatonHousenka == 1)
					usr.verbs += /mob/basicos/verb/KatonHousenkaNoJutsu
				if(usr.aprendeugouka == 1)
					usr.verbs += /mob/uchiha/verb/KatonGoukakyuuNoJutsu
				if(usr.aprendeuryuuka == 1)
					usr.verbs += /mob/uchiha/verb/KatonRyuukaNoJutsu
				if(usr.aprendeuChidori == 1)
					usr.verbs += /mob/konoha/verb/Chidori
				if(usr.aprendeudarkchidori == 1)
					usr.verbs += /mob/konoha/verb/DarkChidori
				if(usr.aprendeuchidorinagashi == 1)
					usr.verbs += /mob/Uchiha/verb/ChidoriNagashi
				if(usr.aprendeums == 1)
					usr.verbs += /mob/uchiha/verb/MS
				if(usr.aprendeukirin == 1)
					usr.verbs += /mob/uchiha/verb/Kirin
				return
			if(usr.clan == "Uzumaki")
				if(usr.aprendeuRasengan == 1)
					usr.verbs += /mob/konoha/verb/Rasengan
				if(usr.aprendeuOodamarasengan == 1)
					usr.verbs += /mob/konoha/verb/OodamaRasengan
				if(usr.aprendeugurenrasengan == 1)
					usr.verbs += /mob/konoha/verb/GurenRasengan
				if(usr.aprendeufuutonrasengan == 1)
					usr.verbs += /mob/konoha/verb/FuutonRasengan
				if(usr.aprendeusexynojutsu == 1)
					usr.verbs += /mob/konoha/verb/SexyNoJutsu
				if(usr.aprendeurasenshuriken == 1)
					usr.verbs += /mob/konoha/verb/RasenShuriken
				return
			if(usr.clan == "Senju")
				if(usr.aprendeuMokutonNoJutsu == 1)
					usr.verbs += /mob/Yamato/verb/MokutonNoJutsu
				if(usr.aprendeuMokutonNoJutsu2 == 1)
					usr.verbs += /mob/Yamato/verb/MokutonNoJutsu2
				if(usr.aprendeuMokutonBunshin == 1)
					usr.verbs += /mob/MokutonBunshin/verb/MokutonBunshinnoJutsu
				if(usr.aprendeuMokutonJubakyEison == 1)
					usr.verbs += /mob/Yamato/verb/MokutonJubakyEison
				if(usr.aprendeuMokutonShichuurou == 1)
					usr.verbs += /mob/Yamato/verb/MokutonShichuurou
				return
			if(usr.clan == "Aburame")
				if(usr.aprendeuKikaichuuNoJutsu == 1)
					usr.verbs += /mob/Aburame/verb/KikaichuuNoJutsu
				if(usr.aprendeuKikaiBushinNoJutsu == 1)
					usr.verbs += /mob/Aburame/verb/KikaiBushinNoJutsu
					usr.verbs += /mob/Aburame/verb/Desfazer
				if(usr.aprendeuMushikame == 1)
					usr.verbs += /mob/Aburame/verb/Mushikame
				if(usr.aprendeuKikaiEscudonoJutsu == 1)
					usr.verbs += /mob/Aburame/verb/KikaiEscudonoJutsu
				return
			if(usr.clan == "Nara")
				if(usr.aprendeuKageManeNoJutsu == 1)
					usr.verbs += /mob/Nara/verb/KageManeNoJutsu
				if(usr.aprendeuKageShibariNoJutsu == 1)
					usr.verbs += /mob/Nara/verb/KageShibariNoJutsu
				return

			if(usr.clans == "Sabaku")
				if(usr.aprendeuSunaShurikenNoJutsu == 1)
					usr.verbs += /mob/sbasicos/verb/SunaShurikenNoJutsu
				if(usr.aprendeuDaisannoMe == 1)
					usr.verbs += /mob/areia/verb/DaisannoMe
				if(usr.aprendeuSunaBunshin == 1)
					usr.verbs += /mob/SunaBunshin/verb/SunaBunshinnoJutsu
					usr.verbs += /mob/SunaBunshin/verb/Desfazer
				if(usr.aprendeuSunaNoMuya == 1)
					usr.verbs += /mob/sbasicos/verb/SunaNoMuya
				if(usr.aprendeuSunaOtori == 1)
					usr.verbs += /mob/sbasicos/verb/SunaOtori
				if(usr.aprendeuRyuusaBakuryuNoJutsu == 1)
					usr.verbs += /mob/areia/verb/RyuusaBakuryuNoJutsu
				if(usr.aprendeuSabakuKyuu == 1)
					usr.verbs += /mob/Areia/verb/SabakuKyuu
				if(usr.aprendeuSabakuSousou == 1)
					usr.verbs += /mob/Areia/verb/SabakuSousou

			if(usr.clans == "Vento")
				if(usr.aprendeuFuusam == 1)
					usr.verbs += /mob/vento/verb/Fuusam
				if(usr.aprendeufusajinNoJutsu == 1)
					usr.verbs += /mob/sbasicos/verb/fusajinNoJutsu
				if(usr.aprendeufusajinNoJutsu2 == 1)
					usr.verbs += /mob/sbasicos/verb/fusajinNoJutsu2
				if(usr.aprendeukirikiri == 1)
					usr.verbs += /mob/sbasicos/verb/kirikiriNoJutsu
			if(usr.clans == "Akasuna")
				if(usr.temEscaravelho == 1)
					usr.verbs += /mob/marionete/Escaravelho/verb/Ativar_Marionete
					usr.verbs += /mob/marionete/Escaravelho/verb/Desativar_Marionete
				if(usr.temPuppet == 1)
					usr.verbs += /mob/marionete/Puppet/verb/Ativar_Marionete
					usr.verbs += /mob/marionete/Puppet/verb/Desativar_Marionete
				if(usr.temMumia == 1)
					usr.verbs += /mob/marionete/Mumia/verb/Ativar_Marionete
					usr.verbs += /mob/marionete/Mumia/verb/Desativar_Marionete
				if(usr.temHumana == 1)
					usr.verbs += /mob/marionete/Humana/verb/Ativar_Marionete
					usr.verbs += /mob/marionete/Humana/verb/Desativar_Marionete
			if(usr.aprendeuCombo1 == 1)
				usr.verbs += /mob/taijutsu/verb/Combo_1
			if(usr.aprendeuCombo2 == 1)
				usr.verbs += /mob/taijutsu/verb/Combo_2
			if(usr.aprendeuKonohaNoSepuu == 1)
				usr.verbs += /mob/taijutsu/verb/KonohaNoSepuu
			if(usr.aprendeuKonohaNoRepuu == 1)
				usr.verbs += /mob/taijutsu/verb/KonohaNoRepuu
			if(usr.aprendeuLotusSecundario == 1)
				usr.verbs += /mob/taijutsu/verb/LotusSecundario
			if(usr.aprendeuAbrirPortao == 1)
				usr.verbs += /mob/taijutsu/verb/Portoes
			if(usr.aprendeuChiyute1 == 1)
				usr.verbs += /mob/Medicos/verb/Chiyute1
			if(usr.aprendeuChiyute2 == 1)
				usr.verbs += /mob/Medicos/verb/Chiyute2
			if(usr.aprendeuChiyute3 == 1)
				usr.verbs += /mob/Medicos/verb/Chiyute3
			if(usr.aprendeuShousen == 1)
				usr.verbs += /mob/Medicos/verb/Shousen
			if(usr.aprendeuShousen2 == 1)
				usr.verbs += /mob/Medicos/verb/Shousen2
			if(usr.aprendeuChakranoMesu == 1)
				usr.verbs += /mob/Medicos/verb/ChakranoMesu
			if(usr.aprendeuChakranoMesu2 == 1)
				usr.verbs += /mob/Medicos/verb/ChakranoMesu2
			if(usr.aprendeuDekopin == 1)
				usr.verbs += /mob/Medicos/verb/Dekopin
			if(usr.aprendeuChuusuuseiBiribiri == 1)
				usr.verbs += /mob/Medicos/verb/ChuusuuseiBiribiri
			if(usr.aprendeuSuiton == 1)
				usr.verbs += /mob/Nevoa/verb/Suiton
			if(usr.aprendeuSuirou == 1)
				usr.verbs += /mob/nevoa/verb/Suirou
			if(usr.aprendeuMizuBunshin == 1)
				usr.verbs += /mob/nevoa/verb/MizuBunshin
			if(usr.aprendeuSuitonSuiryuudanNoJutsu == 1)
				usr.verbs += /mob/nevoa/verb/SuitonSuiryuudanNoJutsu
			if(usr.aprendeuSuishuuha == 1)
				usr.verbs += /mob/nevoa/verb/Suishuuha
			usr.move = 1


		overt()
			if(usr.hair == "short")
				var/icon/I = new('hair_black_short.dmi')
				I.Blend(usr.cabelo)
				usr.overlays -= I
				return
			if(usr.hair == "spikey")
				var/icon/I = new('hair_black_spikey.dmi')
				I.Blend(usr.cabelo)
				usr.overlays -= I
				return
			if(usr.hair == "longo")
				var/icon/I = new('hair_black_long.dmi')
				I.Blend(usr.cabelo)
				usr.overlays -= I
				return
			if(usr.hair == "medio")
				var/icon/I = new('hair_black_longs.dmi')
				I.Blend(usr.cabelo)
				usr.overlays -= I
				return
			if(usr.hair == "longo preto")
				var/icon/I = new('cabelo_pretol.dmi')
				I.Blend(usr.cabelo)
				usr.overlays -= I
				return
			if(usr.hair == "show")
				var/icon/I = new('hair_show.dmi')
				I.Blend(usr.cabelo)
				usr.overlays -= I
				return
			if(usr.hair == "uchiha")
				var/icon/I = new('cabelo_uchiha.dmi')
				I.Blend(usr.cabelo)
				usr.overlays -= I
				return
			if(usr.hair == "nara")
				var/icon/I = new('cabelo_nara.dmi')
				I.Blend(usr.cabelo)
				usr.overlays -= I
				return
			if(usr.hair == "Naruto")
				var/icon/I = new('cabelo_naruto.dmi')
				I.Blend(usr.cabelo)
				usr.overlays -= I
				return
			if(usr.hair == "Playboy")
				var/icon/I = new('Playboy.dmi')
				I.Blend(usr.cabelo)
				usr.overlays -= I
				return
			if(usr.hair == "Kakashi")
				var/icon/I = new('cabelo_kakashi.dmi')
				usr.overlays -= I
				return
			if(usr.hair == "short adulto")
				var/icon/I = new('hair_black_short_adulto.dmi')
				I.Blend(usr.cabelo)
				usr.overlays -= I
				return
			if(usr.hair == "longo adulto")
				var/icon/I = new('hair_black_long_adulto.dmi')
				I.Blend(usr.cabelo)
				usr.overlays -= I
				return
			if(usr.hair == "medio adulto")
				var/icon/I = new('hair_black_longs_adulto.dmi')
				I.Blend(usr.cabelo)
				usr.overlays -= I
				return
			if(usr.hair == "longo preto adulto")
				var/icon/I = new('cabelo_pretol_adulto.dmi')
				I.Blend(usr.cabelo)
				usr.overlays -= I
				return
			if(usr.hair == "show adulto")
				var/icon/I = new('hair_show_adulto.dmi')
				I.Blend(usr.cabelo)
				usr.overlays -= I
				return
			if(usr.hair == "uchiha adulto")
				var/icon/I = new('cabelo_uchiha_adulto.dmi')
				I.Blend(usr.cabelo)
				usr.overlays -= I
				return
			if(usr.hair == "nara adulto")
				var/icon/I = new('cabelo_nara_adulto.dmi')
				I.Blend(usr.cabelo)
				usr.overlays -= I
				return
			if(usr.hair == "Kakashi Adulto")
				var/icon/I = new('cabelo_kakashi_adulto.dmi')
				I.Blend(usr.cabelo)
				usr.overlays -= I
				return
			else
				return
			return
		over()
			if(usr.hair == "short")
				var/icon/I = new('hair_black_short.dmi')
				I.Blend(usr.cabelo)
				usr.overlays += I
				return
			if(usr.hair == "spikey")
				var/icon/I = new('hair_black_spikey.dmi')
				I.Blend(usr.cabelo)
				usr.overlays += I
				return
			if(usr.hair == "longo")
				var/icon/I = new('hair_black_long.dmi')
				I.Blend(usr.cabelo)
				usr.overlays += I
				return
			if(usr.hair == "medio")
				var/icon/I = new('hair_black_longs.dmi')
				I.Blend(usr.cabelo)
				usr.overlays += I
				return
			if(usr.hair == "longo preto")
				var/icon/I = new('cabelo_pretol.dmi')
				I.Blend(usr.cabelo)
				usr.overlays += I
				return
			if(usr.hair == "show")
				var/icon/I = new('hair_show.dmi')
				I.Blend(usr.cabelo)
				usr.overlays += I
				return
			if(usr.hair == "uchiha")
				var/icon/I = new('cabelo_uchiha.dmi')
				I.Blend(usr.cabelo)
				usr.overlays += I
				return
			if(usr.hair == "nara")
				var/icon/I = new('cabelo_nara.dmi')
				I.Blend(usr.cabelo)
				usr.overlays += I
				return
			if(usr.hair == "Naruto")
				var/icon/I = new('cabelo_naruto.dmi')
				I.Blend(usr.cabelo)
				usr.overlays += I
				return
			if(usr.hair == "Playboy")
				var/icon/I = new('Playboy.dmi')
				I.Blend(usr.cabelo)
				usr.overlays += I
				return
			if(usr.hair == "Kakashi")
				var/icon/I = new('cabelo_kakashi.dmi')
				usr.overlays += I
				return
			if(usr.hair == "short adulto")
				var/icon/I = new('hair_black_short_adulto.dmi')
				I.Blend(usr.cabelo)
				usr.overlays += I
				return
			if(usr.hair == "longo adulto")
				var/icon/I = new('hair_black_long_adulto.dmi')
				I.Blend(usr.cabelo)
				usr.overlays += I
				return
			if(usr.hair == "medio adulto")
				var/icon/I = new('hair_black_longs_adulto.dmi')
				I.Blend(usr.cabelo)
				usr.overlays += I
				return
			if(usr.hair == "longo preto adulto")
				var/icon/I = new('cabelo_pretol_adulto.dmi')
				I.Blend(usr.cabelo)
				usr.overlays += I
				return
			if(usr.hair == "show adulto")
				var/icon/I = new('hair_show_adulto.dmi')
				I.Blend(usr.cabelo)
				usr.overlays += I
				return
			if(usr.hair == "uchiha adulto")
				var/icon/I = new('cabelo_uchiha_adulto.dmi')
				I.Blend(usr.cabelo)
				usr.overlays += I
				return
			if(usr.hair == "nara adulto")
				var/icon/I = new('cabelo_nara_adulto.dmi')
				I.Blend(usr.cabelo)
				usr.overlays += I
				return
			if(usr.hair == "Kakashi Adulto")
				var/icon/I = new('cabelo_kakashi_adulto.dmi')
				I.Blend(usr.cabelo)
				usr.overlays += I
				return
			else
				return
			return

/*	proc
		//browser()
			//var/A = {"<font face=Courier><STYLE>BODY {background: black; color: white}</STYLE>
//<body topmargin="0" leftmargin="0" link="white" vlink="white" alink="yellow" text="yellow" bgcolor="black">

//<p>&nbsp;</p>
//<table border="0" cellpadding="0" cellspacing="0" style="border-collapse: collapse" width="100%" id="AutoNumber1">
  <tr>
    <td width="100%" bordercolorlight="white" bordercolordark="white" bgcolor="black">
    <p align="center"><font color="red" size=7> BeyBlade</font></p>
    <table border="0" cellpadding="0" cellspacing="0" style="border-collapse: collapse" width="100%" id="AutoNumber2">
      <tr>
        <td width="100%">
        <p align="center"><font size="5">&nbsp;Apresentação</font><br>
        Está é a versão 1.15 beta do jogo. A versão oficial sai provavelmente nas
        ferias.<br>
&nbsp;Na versão oficial teremos mais ferabits, npcs para treino e luta,
        beystadiums onde se consegue algo apos ganhar do npc, sistema de lutas
        de duplas.<br>
        Preciso de idéias e peço para que vocês users que joguem e que gostem do
        jogo me ajudem.<br>
        <br>
        News da versão 150:<br>
         - Remoção de varios bugs no sistema de niveis<br>
         - Remoção de alguns bugs nas beyblade e ferabit<br>
         - Adicionamento de casas com telhado<br>
         - Adicionamento de 700 npcs(beyblades) pelo mundo<br>
         - Criação de logs acessiveis somente a Renato<br>
         - Entre outros bugs pequenos.<br>
&nbsp;</td>
      </tr>
    </table>
    <table border="0" cellpadding="0" cellspacing="0" style="border-collapse: collapse" width="100%" id="AutoNumber3">
      <tr>
        <td width="100%">
        <p align="center"><font size="5">&nbsp;Ferabit<br>
        </font>Para você ganhar uma ferabit é preciso que você tenha +- 10 de
        nível em ataque, defesa, balanço, força. Os dias de teste em ferabits
        serão marcados por gm. O teste de ferabit é realizado em um local
        especial onde você será teletrasportado para lá no dia do teste. Para
        você passar no teste você precisa tirar nota acima de 5.0. Os testes são
        automaticos e possuem 4 etapas que não serão citadas nesta esplicação.<br>
&nbsp;</td>
      </tr>
    </table>
    <table border="0" cellpadding="0" cellspacing="0" style="border-collapse: collapse" width="100%" id="AutoNumber4">
      <tr>
        <td width="100%">
        <p align="center"><font size="5">&nbsp;Creditos<br>
        </font>ShopCar --&gt; Idealizou o jogo. E ajudou em muitas idéias.<br>
        Goku_SSJ3 --&gt; Idealizou o jogo, programou o jogo, desenhou alguns
        ícones, e ajudou em idéias.<br>
        Huingasaki --&gt; Fez 95% dos icones, deu muitas ideias.<br>
        Mortuan --&gt; Ajudou em comandos, se não tivesse esses comandos não
        existiria jogo.<br>
        Slayerx e Alexbaixista --&gt; Derão ideias, ajudaram o jogo, e gostaram da
        ideia.<br>
        Todos os users --&gt; Vocês sempre ajudam né... se vocês não jogassem não
        teria jogo.<br>
&nbsp;</td>
      </tr>
    </table>
  </tr>
</table>

</body>

</html>

			"}

			src << browse(A)*/
client/Move()
	..()
	if(usr.chakra < 0)
		return 1
	else
		if(usr.inagua == 1)
			if(usr.chakra < 2)
				return 1
			if(usr.hp < 2)
				return 1
			if(usr.stamina < 2)
				return 1
			if(usr.usandoSuimen == 1)
				if(usr.chakra < 2)
					usr.chakra = 1

					return
				if(usr.hp < 2)
					return
				if(usr.stamina < 2)
					usr.stamina = 1

					return
				if(usr.ControleNvl < 61)
					usr.ControleExp += usr.xp * rand(2,6)
					usr.FolegoExp += usr.xp * rand(2,5)
					usr.ChakraExp += usr.xp * rand(2,3)
					usr.ForcaExp += usr.xp * rand(2,3)
					usr.chakra -= rand(4,12)

					usr.stamina -= rand(4,9)

					usr.LevelUp()
					if(usr.chakra < 2)
						return 1
					if(usr.stamina < 2)
						return 1
					usr.LevelUp()
				if(usr.ControleNvl > 201)
					return 1
			else
				return 1
		if(usr.inagua2 == 1)
			if(usr.chakra < 2)
				return 1
			if(usr.hp < 2)
				return 1
			if(usr.stamina < 2)
				return 1
			if(usr.usandoSuimen == 1)
				if(usr.chakra < 2)
					usr.chakra = 1

					return
				if(usr.hp < 2)
					return
				if(usr.stamina < 2)
					usr.stamina = 1

					return
				if(usr.ControleNvl < 201)
					usr.ControleExp += usr.xp * rand(2,11)
					usr.FolegoExp += usr.xp * rand(2,10)
					usr.ChakraExp += usr.xp * rand(2,9)
					usr.ForcaExp += usr.xp * rand(2,7)
					usr.chakra -= rand(4,15)

					usr.stamina -= rand(4,13)

					usr.LevelUp()
					if(usr.chakra < 2)
						return 1
					if(usr.stamina < 2)
						return 1
					usr.LevelUp()
				if(usr.ControleNvl > 201)
					return 1
			else
				return 1