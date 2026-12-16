if active and !global.pauseDisabled {
	draw_self();
}


if broacastFrames > 0 and !global.paused{
	broacastFrames--
}

broacastFrames = broacastFrames > 0 ? broacastFrames - 1 : 0;
broacast = broacastFrames > 0 ? true : false;
if broacast {
	draw_set_halign(fa_center);
	draw_set_valign(fa_center);
	if broacastFrames <= 30{
		draw_set_alpha(broacastFrames/30)
	}
	draw_set_colour(c_white);
	draw_set_font(fontCredits)
	if global.easyModeEnabled {
		draw_text(display_get_gui_width()/2,display_get_gui_height()/2,"EASY MODE ENABLED");
	} else {
		draw_text(display_get_gui_width()/2,display_get_gui_height()/2,"EASY MODE DISABLED");
	}
	draw_set_alpha(1);
	draw_set_halign(fa_left);
	draw_set_valign(fa_top);
	
}