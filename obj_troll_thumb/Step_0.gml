if (fid.context == last_context) { exit; }
last_context = fid.context;

var base = obj_troll_base;
if (fid.context >= array_length(base.videos)) { exit; }

thumb_path = game_save_id + UsrPath[LgdUser] + "//Videos//Thumbs//" + base.videos[fid.context].name + ".png";

if (file_exists(thumb_path))
{
    if (ds_map_exists(sprite_cache, thumb_path))
    {
        // Puxa instantaneamente do cache
        current_thumb = sprite_cache[? thumb_path];
    }
    else
    {
        // Carrega do disco apenas uma vez
        var thumb = sprite_add(thumb_path, 1, false, false, 0, 0);
        sprite_cache[? thumb_path] = thumb;
        current_thumb = thumb;
    }
}
else
{
    current_thumb = -1; // Sem thumb externa para esse vídeo
}