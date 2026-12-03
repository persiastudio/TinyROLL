// 1. Varremos o mapa para deletar todas as sprites que criamos da memória de vídeo (VRAM)
if (ds_exists(sprite_cache, ds_type_map))
{
    var key = ds_map_find_first(sprite_cache);
    
    // Loop por todas as chaves cadastradas no mapa
    while (!is_undefined(key))
    {
        var sprite = sprite_cache[? key];
        if (sprite_exists(sprite))
        {
            sprite_delete(sprite); // Deleta a sprite física da memória
        }
        key = ds_map_find_next(sprite_cache, key);
    }
    
    // 2. Por fim, destruímos o mapa em si para liberar RAM
    ds_map_destroy(sprite_cache);
    show_debug_message("[THUMB] Cache de sprites limpo com sucesso!");
}