// Step Event
if (target != noone && instance_exists(target))
{
    direction = point_direction(x, y, target.x, target.y);
    x += lengthdir_x(speed, direction);
    y += lengthdir_y(speed, direction);

    // rotate sprite to face movement
    image_angle = direction;
}
else
{
    // no target: maybe destroy projectile or fly straight

    x += lengthdir_x(speed, direction);
    y += lengthdir_y(speed, direction);
}


// Handle fade-in
if (!fading_out && image_alpha < 1)
{
    image_alpha += fade_in_speed;
    if (image_alpha > 1) image_alpha = 1;
}

// Move projectile
x += lengthdir_x(speed, direction);
y += lengthdir_y(speed, direction);

// Rotate sprite toward target (if homing)
if (target != noone && instance_exists(target))
{
    direction = point_direction(x, y, target.x, target.y);
    image_angle = direction;
}

// Emit sparkle particles
//part_particles_create(psystem, x, y, ptype, 1);

// Collision with enemies
var hit_enemy = instance_place(x, y, obj_enemy);
if (hit_enemy != noone && !fading_out)
{
    hit_enemy.hp -= damage;
	hit_enemy.hit_timer = 5;

    // Start fade out
    fading_out = true;
}

// Collision with walls or breakables (optional)
if ((place_meeting(x, y, obj_solid) || instance_place(x, y, obj_breakable)) && !fading_out)
{
    fading_out = true;
}

if (fading_out)
{
    image_alpha -= fade_out_speed;

    if (image_alpha <= 0)
    {
        // cleanup
        part_type_destroy(ptype);
        part_system_destroy(psystem);
        instance_destroy();
    }
}