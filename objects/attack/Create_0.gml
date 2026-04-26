speed = 5;


// fade-in effect
image_alpha = 0;        // start invisible
fade_in_speed = 0.1;    // how fast it appears


// Flag for fade out
fading_out = false;
fade_out_speed = 0.08;

// Particle system setup (optional)
psystem = part_system_create();
part_system_depth(psystem, -100);

ptype = part_type_create();
part_type_shape(ptype, pt_shape_flare);
part_type_size(ptype, 0.3, 0.6, 0, 0);
part_type_color3(ptype, c_orange, c_yellow, c_red);
part_type_alpha3(ptype, 0, 0.5, 0);
part_type_speed(ptype, 0.1, 0.5, 0, 0);
part_type_direction(ptype, 0, 360, 0, 0);
part_type_life(ptype, 15, 30);
