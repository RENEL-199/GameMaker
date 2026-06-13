var cam = view_camera[0];

if (!instance_exists(obj_character)) exit;

var follow = obj_character;

var camWidth  = camera_get_view_width(cam);
var camHeight = camera_get_view_height(cam);

// Target center on player
var target_x = follow.x - camWidth / 2;
var target_y = follow.y - camHeight / 2;

// Current camera position
var cam_x = camera_get_view_x(cam);
var cam_y = camera_get_view_y(cam);

// Smooth follow with lerp
cam_x += (target_x - cam_x) * 0.08;
cam_y += (target_y - cam_y) * 0.08;

// Clamp to room bounds
cam_x = clamp(cam_x, 0, room_width - camWidth);
cam_y = clamp(cam_y, 0, room_height - camHeight);

// Screen shake effect
if (global.screen_shake > 0)
{
    global.screen_shake -= 0.3;
    if (global.screen_shake < 0) global.screen_shake = 0;

    var shake_x = random_range(-global.screen_shake, global.screen_shake);
    var shake_y = random_range(-global.screen_shake, global.screen_shake);

    cam_x += shake_x;
    cam_y += shake_y;
}

// Apply final position
camera_set_view_pos(cam, cam_x, cam_y);
