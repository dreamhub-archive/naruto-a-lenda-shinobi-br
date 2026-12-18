mob/var
	vip
	vipzen
	vippeso
mob/vip/verb/Vip_Localizacao()
	set name = "Localizar"
	set category = "Vip"
	usr<<"Localização de [usr]: [usr.x],[usr.y],[usr.z]"