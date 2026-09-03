if !audio_is_playing(mus_unheard)
{
	audio_stop_all()
	audio_play_sound(mus_unheard,0.7,true)
}