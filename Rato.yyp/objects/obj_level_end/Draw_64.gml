/// @description Insert description here
// You can write your code in this editor

if (alarm_get(0) != -1)
{
	text = scribble("[wave][c_red][c_rainbow][scale, 2]You Did It![/wave]");
	text.starting_format("fnt_kiwi", 0xFFFFFF);
	text.draw(320, 180);
}