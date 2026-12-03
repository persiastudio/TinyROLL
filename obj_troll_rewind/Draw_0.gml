krnl_render(id, 1, sel);

draw_set_font(fnt_carlito_12);
draw_set_colour(c_teal);

draw_set_halign(fa_center);
draw_set_valign(fa_bottom);
draw_set_alpha(image_alpha);

draw_text(x, y - 24, "-10s");

draw_set_alpha(1);
draw_set_valign(fa_top);
draw_set_halign(fa_left);