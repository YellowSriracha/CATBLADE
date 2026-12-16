

if active {
	var _overlapTop = (mouse_x > bbox_left and mouse_x < bbox_right 
						and mouse_y < bbox_top+60 and mouse_y > bbox_top);
					
	if _overlapTop and mouse_check_button_pressed(mb_left) 
	or global.input.upKey{
		global.easyModeEnabled = true;
		image_index = 0;
	}


	var _overlapBottom = (mouse_x > bbox_left and mouse_x < bbox_right 
						and mouse_y > bbox_top+80 and mouse_y < bbox_bottom);
					
	if _overlapBottom and mouse_check_button_pressed(mb_left) 
	or global.input.downKey{
		broacast = true;
		broacastFrames = 120;
		global.easyModeEnabled = false;
		image_index = 1;
	}
}
