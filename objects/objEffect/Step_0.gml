x += xSpeed;
y += ySpeed;
ySpeed += grav;

image_angle += rot;
if(wob){
	image_angle = irandom_range(-wob, wob);
}

image_alpha -= fade;

if(pingPong){
	if (image_index >= image_number - 1) {
		image_speed = -1;
	} else if (image_index <= 0) {
	    image_speed = 1;
	}
}


timeCD --;
if(timeCD < 1){
	instance_destroy();
}