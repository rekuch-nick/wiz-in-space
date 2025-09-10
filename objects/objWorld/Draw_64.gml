if(state == State.menu){
	
	var a = xMenu + 10;
	var b = yMenu + 10;
	for(var i=0; i<array_length(menu); i++){
		draw_set_font(fntMenu);
		draw_set_halign(fa_left);
		
		draw_rectangle_color(a - 10, b, a + menuW, b + menuH, c_black, c_black, c_black, c_black, false);
		
		if(cursor == i && aniCD < 1){
			draw_set_alpha(.5);
			
			
			
			draw_rectangle_color(a - 10 + xOff, b + yOff, a + menuW - xOff, b + menuH - yOff, c_yellow, c_yellow, c_yellow, c_yellow, true);
			//if(irandom_range(1, 2) == 1){
				xOff = choose(-1, 0, 1);
				yOff = choose(-1, 0, 1);
			//}
			
			draw_set_alpha(1);
		}
		
		draw_text(a, b, menu[i]);
		
		if(useMenuNotes){
			try{
				
				if(menuNoteNote == "Party Select"){
					draw_sprite_part_ext(menuNote[i].img, 0, 0, 0, 32, 16, a + 130, b, 2, 2, c_white, 1);
					var s = "L" + string(arraySum(menuNote[i].level));
					s += "  HP " + string(menuNote[i].hpMax) + "  MP " + string(menuNote[i].mpMax);
					s += "  ATK " + string(floor(menuNote[i].wep));
					draw_text(a + 200, b + 10, s);
				}
				
			} catch(e){ }
		}
		
		
		b += menuH + 10;
		
		
	}
	
	
	
	
	
	
	
	
	
	
	
	//draw_text(10, 670, zoneProgress) ///
	
	
	/*
	for(var i=0; i<array_length(party); i++){
		if(party[i] == noone){
			draw_text(10, 500 + i * 20, "---");
			continue;
		}
		draw_text(10, 500 + i * 20, party[i].nam)
	}
	*/
	
	draw_set_halign(fa_center);
	draw_set_font(fntBlocky);
	draw_text_ext_transformed(room_width / 2, 20, ww.menuTitle, 24, room_width, 1, 1, 0);
	
}