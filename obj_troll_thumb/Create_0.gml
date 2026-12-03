image_speed = 0;
last_context = -1;

// Nosso mapa de cache (caminho -> sprite_index externa)
sprite_cache = ds_map_create();
current_thumb = -1; // Começa sem nenhuma thumb externa carregada

// Caminho base
var base = obj_troll_base;
var thumb_dir = game_save_id + UsrPath[LgdUser] + "//Videos//Thumbs//";
thumb_path = thumb_dir + base.videos[context].name + ".png";

if (file_exists(thumb_path))
{
    var thumb = sprite_add(thumb_path, 1, false, false, 0, 0);
    sprite_cache[? thumb_path] = thumb;
    current_thumb = thumb; // Aponta para a sprite carregada
}