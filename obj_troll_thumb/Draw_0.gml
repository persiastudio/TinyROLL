// 1. Desenha o objeto base (sua moldura/fundo padrão)
draw_self();

// 2. Se houver uma thumb externa carregada no cache, desenha ela por cima, esticada na moldura
if (current_thumb != -1 && sprite_exists(current_thumb))
{
    gpu_set_texfilter(true);
    // Aqui ela usa o sprite_width/height originais da sua moldura para o cálculo
    draw_sprite_stretched(current_thumb, 0, x + 1, y + 1, sprite_width - 2, sprite_height - 2);
    gpu_set_texfilter(false);
}