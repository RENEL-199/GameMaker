// Get camera info
var cam = view_camera[0];
var camWidth  = camera_get_view_width(cam);
var camHeight = camera_get_view_height(cam);

// Who to follow
var follow = obj_character;
global.screen_shake = 0;
if (global.screen_shake > 0)
{
    global.screen_shake -= 0.5;

    var shake_x = random_range(-global.screen_shake, global.screen_shake);
    var shake_y = random_range(-global.screen_shake, global.screen_shake);

    camera_set_view_pos(cam,
        cam_x + shake_x,
        cam_y + shake_y
    );
}