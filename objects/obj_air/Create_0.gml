// Projectile variables
speed = 5;
damage = 1;

// fade-in effect
image_alpha = 0;        // start invisible
fade_in_speed = 0.1;    // how fast it appears


// Flag for fade out
fading_out = false;
fade_out_speed = 0.08;

// Particle system
psystem = part_system_create();
part_system_depth(psystem, -100); // draw above background

// Particle type for sparkles
ptype = part_type_create();
part_type_shape(ptype, pt_shape_smoke);     // small glowing dot
part_type_size(ptype, 0.05, 0.05, 0.01, 0.02);      // small and variable size
part_type_color3(ptype, c_white, c_white, c_white); // color gradient
part_type_alpha3(ptype, 0, 0.5, 0);         // fade out
part_type_speed(ptype, 0.1, 0.5, 0, 0);     // random speed
part_type_direction(ptype, 0, 360, 0, 0);   // emit in all directions
part_type_life(ptype, 15, 30);              // lifetime in steps