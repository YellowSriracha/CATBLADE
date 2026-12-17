
if !global.paused {
	image_speed = 1;
	if image_index >= 4 instance_destroy();
} else {
	image_speed = 0;
}	