if isRecording {
	isRecording = false;

	var _jsonString = json_stringify(frames);
    var _buff = buffer_create(string_byte_length(_jsonString) + 1, buffer_fixed, 1);
	
    buffer_write(_buff, buffer_string, _jsonString);
    
    buffer_save(_buff, "replay.json");
    buffer_delete(_buff);
	
	show_debug_message(game_save_id)
	show_debug_message(working_directory)
	show_debug_message(temp_directory)
	show_debug_message(program_directory)
	//show_debug_log(_jsonString)
}