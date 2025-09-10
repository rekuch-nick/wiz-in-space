function xCharGet(c){
	if(c.isPlayerChar){
		var a = c.slot < 3 ? 160 : 32;
		if(!inWorld && a == 160){ a = 92; }
		if(drawForwardChar == c){ a += 20; }
		
		return a;
	}
}

function yCharGet(c){
	if(c.isPlayerChar){
		var b = 100;
		if(c.slot == 1 || c.slot == 4){ b += 110; }
		if(c.slot == 2 || c.slot == 5){ b += 220; }
		if(!inWorld && (c.slot == 1 || c.slot == 4) ){ b = 164; }
		if(!inWorld && (c.slot == 2 || c.slot == 5) ){ b = 228; }
		
		return b;
	}
	
	
}