draw_self();
if(txt != ""){
	draw_set_halign(fa_center);
	draw_set_font(fntMenu);
	draw_text_color(x, y, txt, txtCol, txtCol, txtCol, txtCol, image_alpha);
}