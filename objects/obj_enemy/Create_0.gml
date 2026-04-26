hp = 3; 

xp_drop = 1;
// example health
state = "idle";   // idle, hit, dead
hit_timer = 0;    // counts frames to show hit animation

// show hit frame for 5 steps
image_speed = 0;  // control frames manually

// Particle system
psystem = part_system_create();
part_system_depth(psystem, -100); // draw above background

// Particle type for sparkles
ptype = part_type_create();
part_type_shape(ptype, pt_shape_cloud);     // small glowing dot
part_type_size(ptype, 0.05, 1, 0, 0);      // small and variable size
part_type_color3(ptype, c_dkgray, c_grey, c_black); // color gradient
part_type_alpha3(ptype, 0, 0.5, 0);         // fade out
part_type_speed(ptype, 0.1, 0.5, 0, 0);     // random speed
part_type_direction(ptype, 0, 360, 0, 0);   // emit in all directions
part_type_life(ptype, 15, 30);     