image_index = ThmGrID mod 3;

if (krnl_check_blocking() || !krnl_box_get_active(krnl_guess_box(Box))){exit;}

switch(TROLL_CFG_FScrn)
{
    case 0: x = myX; y = myY; break;
    case 1: x = BsmLeft + BsWidth / 2; y = BsmtTop + BHeight / 2; break;
}

switch(TROLL_STT_Stats)
{
    case 0: sprite_index = spr_troll_playbutton ; break;
	case 1: sprite_index = spr_troll_pausebutton ; break;
    case 2: sprite_index = spr_troll_playbutton; break;
}

mouse_over = point_in_rectangle(mouse_x, mouse_y, bbox_left - 96, bbox_top - 16, bbox_right + 96, bbox_bottom + 16);

if mouse_over
{
    visible_state = 1;
    fade_timer    = 0;
    image_alpha   = 1;
}
else if visible_state == 1
{
    fade_timer += delta_time;

    if fade_timer >= wait_duration
    {
        var fade_progress = clamp((fade_timer - wait_duration) / fade_duration, 0, 1);
        var alpha = 1 - fade_progress;
        image_alpha = alpha;

        if fade_progress >= 1
        {
            visible_state = 0;
            fade_timer    = 0;
            image_alpha   = 0;
        }
    }
}