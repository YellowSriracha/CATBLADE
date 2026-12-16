function scrEasyModeDeleteThis(){
	if global.easyModeEnabled{
		try {
			instance_destroy();
		}catch( _exception){
		    show_debug_message(_exception.message);
		    show_debug_message(_exception.longMessage);
		    show_debug_message(_exception.script);
		    show_debug_message(_exception.stacktrace);
		}
	}
}