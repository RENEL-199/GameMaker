var hovered = position_meeting(mouse_x, mouse_y, id);

if (hovered && safe_mouse_pressed(mb_left))
{
    if (instance_exists(obj_character))
    {
        obj_character.player_spell = spell_type;
        obj_character.spell_selected = true;
        obj_character.movement_speed = 1.5;
        obj_character.attack_enabled = true;
    }

    instance_destroy();
}