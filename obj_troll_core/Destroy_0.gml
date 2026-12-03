tinyroll_cmd("close");
if surface_exists(tr_surface) { surface_free(tr_surface); }
if buffer_exists(tr_buffer)   { buffer_delete(tr_buffer); }
instance_destroy(obj_troll_shadow);
instance_destroy(obj_troll_playbutton);
instance_destroy(obj_troll_black);
instance_destroy(obj_troll_ffwrd);
instance_destroy(obj_troll_rewind);