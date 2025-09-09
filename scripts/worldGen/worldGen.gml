function worldGen(){
	
	ww.inWorld = true;
	
	ww.progMin = 32;
	ww.progMax = 46;
	
	
	for(var i=0; i<15; i++){ ww.mobs[i] = noone; }
	
	
	if(ww.world == 0){
		if(ww.zone == 0){ 
			ww.bg.sprite_index = imgScreenBG01_01; 
			ww.exploreMessage = "The dark forest is alive with unfamiliar sounds and smells.";
			ww.exitTitle = "Back to the ship";
			ww.atEndMessage = "A small opening in the ground promises greater danger and rewards.";
			ww.nextTitle = "Enter the caves";
		}
		if(ww.zone == 1){ 
			ww.bg.sprite_index = imgScreenBG01_02; 
			ww.exploreMessage = "The air in cave is quite cold, and the ground is slippery with moisture.";
			ww.exitTitle = "Back to the forest";
			ww.atEndMessage = "A small opening in the ground promises greater danger and rewards.";
			ww.nextTitle = "Enter the ruins";
		}
		if(ww.zone == 2){ 
			ww.bg.sprite_index = imgScreenBG01_03; 
			ww.exploreMessage = "...";
			ww.exitTitle = "Back to the caves";
			ww.atEndMessage = "!!!";
			ww.nextTitle = "Back to the ship";
		}
		
		if(ww.zone >= 3){
			ww.inWorld = false;
		}
	}
	
	
	
	
	
}