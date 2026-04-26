state = "game"; // game, levelup


var char = global.selected_character;

// core stats
hp = char.hp;
max_hp = char.max_hp;
movement_speed = char.speed;

// SYSTEMS
level = 1;
xp = 0;
xp_to_next = 10;

skills = [];

// safety check
if (char.starting_skill != undefined) {
    array_push(skills, scr_skill_data(char.starting_skill));
}

// passive container
passives = [];






// movement
movement_speed = 1.5;

// direction
facing = "down";



// damage control
damage_cooldown = 0;

// tilemap
tilemap = layer_tilemap_get_id("Tiles_1");

// animation system
animation_manager = new AnimationManager(self);

// idle
animation_manager.add_animation("idle_down", new Animation(9,12,.08));
animation_manager.add_animation("idle_rightdown", new Animation(13,16,.08));
animation_manager.add_animation("idle_right", new Animation(16,20,.08));
animation_manager.add_animation("idle_rightup", new Animation(21,24,.08));
animation_manager.add_animation("idle_up", new Animation(25,28,.08));
animation_manager.add_animation("idle_upleft", new Animation(29,32,.08));
animation_manager.add_animation("idle_left", new Animation(33,36,.08));
animation_manager.add_animation("idle_leftdown", new Animation(37,40,.08));

// walking
animation_manager.add_animation("walk_down", new Animation(41,44,.08));
animation_manager.add_animation("walk_rightdown", new Animation(45,48,.08));
animation_manager.add_animation("walk_right", new Animation(49,52,.08));
animation_manager.add_animation("walk_rightup", new Animation(53,56,.08));
animation_manager.add_animation("walk_up", new Animation(57,60,.08));
animation_manager.add_animation("walk_upleft", new Animation(61,64,.08));
animation_manager.add_animation("walk_left", new Animation(65,68,.08));
animation_manager.add_animation("walk_leftdown", new Animation(69,72,.08));

// interact
animation_manager.add_animation("interact_down", new Animation(121,124,.08));
animation_manager.add_animation("interact_rightdown", new Animation(125,128,.08));
animation_manager.add_animation("interact_right", new Animation(129,132,.08));
animation_manager.add_animation("interact_rightup", new Animation(133,136,.08));
animation_manager.add_animation("interact_up", new Animation(137,140,.08));
animation_manager.add_animation("interact_upleft", new Animation(141,144,.08));
animation_manager.add_animation("interact_left", new Animation(145,148,.08));
animation_manager.add_animation("interact_leftdown", new Animation(149,152,.08));

animation_manager.instance.image_speed = 0;