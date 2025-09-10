function mobGet(mm){
	var m = {
		nam: "Mob",
		img: mm,
		hp: 10, hpMax: 10,
		damMin: 1, damMax: 6,
		hit: 0, ac: 10, ini: 0,
		isPlayerChar: false,
		defeatedShown: false,
		meleeImg: effClaw,
	}
	
	if(mm == imgMobCreep){
		m.nam = "Creep";
		m.hp = 1; m.hpMax = 1;
	}
	
	
	return m;
}