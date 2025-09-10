


if(inWorld || drawParty){
	
	for(var i=0; i<6; i++){
		var a = i < 3 ? 160 : 32;
		if(!inWorld && a == 160){ a = 92; }
		var b = 100;
		if(i == 1 || i == 4){ b += 110; }
		if(i == 2 || i == 5){ b += 220; }
		if(!inWorld && (i == 1 || i == 4) ){ b = 164; }
		if(!inWorld && (i == 2 || i == 5) ){ b = 228; }
		
		var c = party[i];
		if(c == noone){ continue; }
		
		if(drawForwardChar == c){ a += 20; }
		draw_sprite_stretched(c.img, 0, a, b, 64, 64);
	}
	
}

if(inWorld){
	draw_set_font(fntBars);
	draw_set_halign(fa_left);
	
	for(var i=0; i<6; i++){
		var a = i < 3 ? 160 : 32;
		var b = 100;
		if(i == 1 || i == 4){ b += 110; }
		if(i == 2 || i == 5){ b += 220; }
		
		var c = party[i];
		if(c == noone){ continue; }
		
		if(drawForwardChar == c){ a += 20; }
		
		if(inBattle && state == State.menu && battleInputChar == i){
			draw_set_alpha(random_range(.2, .4));
			draw_rectangle_color(a, b, a + 64, b + 64, choose(c_yellow, c_white), choose(c_yellow, c_white), choose(c_yellow, c_white), choose(c_yellow, c_white), false);
			draw_set_alpha(1);
		}
		
		
		
		b += 64;
		draw_rectangle_color(a, b, a + 64, b + 22, c_black, c_black, c_black, c_black, false);
		var w = clamp(62 * c.hp / c.hpMax, 0, 64);
		draw_rectangle_color(a+1, b+1, a + 1 + w, b + 11, c_red, c_red, c_maroon, c_maroon, false);
		draw_text(a-1, b, string(ceil(c.hp)));
		
		w = clamp(62 * c.mp / c.mpMax, 0, 64);
		draw_rectangle_color(a+1, b+12, a + 1 + w, b + 22, c_fuchsia, c_fuchsia, c_blue, c_blue, false);
		draw_text(a, b+12, string(ceil(c.mp)));
	}
}


for(var i=0; i<array_length(mobs); i++){
	var m = mobs[i];
	if(m == noone){ continue; }
	
	var a = 700;
	var b = 64 + (i * 130);
	while(b > 584){
		a += 80;
		b -= 650;
	}
	
	
	if(selectingEnemy && cursor == i && aniCD < 1){
		draw_rectangle_color(a + choose(-1, 0, 1), b + choose(-1, 0, 1), a + 64 + choose(-1, 0, 1), b + 64 + choose(-1, 0, 1), c_yellow, c_yellow, c_yellow, c_yellow, true);
	}
	
	if(m.hp < 1){ continue; }
	
	if(drawForwardChar == m){ a -= 20; }
	draw_sprite_stretched(m.img, 0, a, b, 64, 64);
	//draw_text(a, b, m.slot);
	b += 64;
	draw_rectangle_color(a, b, a + 64, b + 7, c_black, c_black, c_black, c_black, false);
	var w = clamp(62 * m.hp / m.hpMax, 0, 64);
	draw_rectangle_color(a+1, b+1, a + 1 + w, b + 6, c_red, c_red, c_maroon, c_maroon, false);
	
	
}






draw_set_font(fntMenu);
var n = 1;
for(var i=0; i<array_length(messageLog); i++){
	var c = messageLog[i].col;
	n -= .04;
	draw_text_color(10, 430 + i * 22, messageLog[i].str, c, c, c, c, n);
}