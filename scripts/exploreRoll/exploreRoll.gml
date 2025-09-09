function exploreRoll(){
	
	
	var n = 2;
	
	
	
	
	if(n == 1){
		menuCreate(Menu.explore);
	}
	else if(n == 2){
		
		var num = irandom_range(1, 6); //15
		for(var i=0; i<num; i++){
			ww.mobs[i] = mobGet(imgMobCreep);
			ww.mobs[i].slot = i;
		}
	
	
		battleSetup();
	}
	

}