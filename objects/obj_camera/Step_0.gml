var cam = view_camera[0];

// STOP if player doesn't exist
if (!instance_exists(obj_character)) exit;

var follow = obj_character;

var camWidth  = camera_get_view_width(cam);
var camHeight = camera_get_view_height(cam);

// target center
var target_x = follow.x - camWidth / 2;
var target_y = follow.y - camHeight / 2;

// current camera position
var cam_x = camera_get_view_x(cam);
var cam_y = camera_get_view_y(cam);

// smooth follow
cam_x += (target_x - cam_x) / 5;
cam_y += (target_y - cam_y) / 5;

// clamp
cam_x = clamp(cam_x, 0, room_width - camWidth);
cam_y = clamp(cam_y, 0, room_height - camHeight);

// apply camera
camera_set_view_pos(cam, cam_x, cam_y);