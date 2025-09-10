function exploreRoll(){
	
	
	var n = 2;
	
	
	
	
	if(n == 1){
		menuCreate(Menu.explore);
	}
	else if(n == 2){
		
		addMessageCol("Monsters attack!", c_red);
		
		var num = irandom_range(1, 6); //15
		num = 15;
		for(var i=0; i<num; i++){
			ww.mobs[i] = mobGet(imgMobCreep);
			ww.mobs[i].slot = i;
			ww.mobs[i].nam += " " + string(i + 1);
		}
	
	
		battleSetup();
	}
	

}