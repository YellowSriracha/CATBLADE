
x = 1550;
y = 300;
if active and !global.pauseDisabled{
	var _overlapTop = (mouse_x > bbox_left and mouse_x < bbox_right 
						and mouse_y < bbox_top+60 and mouse_y > bbox_top);
					
	if (_overlapTop and mouse_check_button_pressed(mb_left))
	or global.input.upKey{
		if global.easyModeEnabled = false {
			broacast = true;
			broacastFrames = 200;
		}
		global.easyModeEnabled = true;
	}


	var _overlapBottom = (mouse_x > bbox_left and mouse_x < bbox_right 
						and mouse_y > bbox_top+80 and mouse_y < bbox_bottom);
					
	if (_overlapBottom and mouse_check_button_pressed(mb_left))
	or global.input.downKey{
		if global.easyModeEnabled = true {
			broacast = true;
			broacastFrames = 200;
		}
		global.easyModeEnabled = false;
	}
}

image_index = global.easyModeEnabled ? 0 : 1;