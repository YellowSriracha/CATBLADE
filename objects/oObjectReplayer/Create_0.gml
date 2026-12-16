
var _file = file_text_open_read("replay.json");
if (_file == -1) {
	show_error("replay failed",1);
}
var _jsonString = file_text_read_string(_file);

frames =  json_parse(_jsonString );

file_text_close(_file);

frameCurrent = -1;
frameLast = array_length(frames)-1;

delayFrames = 0;
delayActive = false;



whichWall = 0; //jank