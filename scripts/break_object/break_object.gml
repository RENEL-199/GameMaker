function break_object()
{
    if (!broken)
    {
        broken = true;

        sprite_index = break_sprite;
        image_index = 0;
        image_speed = 0.4;

        // game juice
        global.screen_shake = 6;
    }
}