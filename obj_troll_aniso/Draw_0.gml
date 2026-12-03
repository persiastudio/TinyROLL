krnl_render(id, 1, sel);

draw_set_font(fnt_carlito_16b);
draw_set_color(TextCol);
draw_set_valign(fa_middle);
draw_text(x + 28 * image_xscale,y + sprite_height/2, "Anisotropic Filtering");
draw_set_valign(fa_top);