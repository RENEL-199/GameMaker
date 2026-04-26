// ------------------ DEATH (highest priority) ------------------
if (hp <= 0 && state != "dead")
{
    state = "dead";
    image_index = 2;
    image_speed = 0.4;
    hit_timer = 1;
}

// Stop everything if dead
if (state == "dead")
{
    if (image_index >= 3)
    {
     instance_create_layer(x, y, "Instances_1", obj_exp_orb);

instance_destroy();
    }
    exit;
}

// ------------------ HIT STATE ------------------
if (hit_timer > 0)
{
    hit_timer--;
    image_index = 1;
}
else
{
    image_index = 0;
}

// ------------------ MOVEMENT (SAFE PLAYER FOLLOW) ------------------
if (instance_exists(obj_character))
{
    var target = obj_character;

    var dx = target.x - x;
    var dy = target.y - y;

    var dist = point_distance(x, y, target.x, target.y);

    if (dist > 0)
    {
        dx /= dist;
        dy /= dist;

        var move_speed = 1;

        // Move X safely (no overlap push)
        if (!place_meeting(x + dx * move_speed, y, obj_character))
        {
            x += dx * move_speed;
        }

        // Move Y safely (no overlap push)
        if (!place_meeting(x, y + dy * move_speed, obj_character))
        {
            y += dy * move_speed;
        }
    }
}

// ------------------ PARTICLES ------------------
if (variable_instance_exists(id, "psystem") && variable_instance_exists(id, "ptype"))
{
    part_particles_create(psystem, x, y, ptype, 1);
}