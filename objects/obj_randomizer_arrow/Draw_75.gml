/// @description Draw on top of UI
depth = -9000

// Draw GUI End Event
var _cam = view_camera[0];
var _cam_x = camera_get_view_x(_cam);
var _cam_y = camera_get_view_y(_cam);
var _cam_w = camera_get_view_width(_cam);
var _cam_h = camera_get_view_height(_cam);

// Convert room position to GUI position
var _gui_x = ((x - _cam_x) / _cam_w) * display_get_gui_width();
var _gui_y = ((y - _cam_y) / _cam_h) * display_get_gui_height();

draw_sprite_ext(sprite_index, image_index, _gui_x, _gui_y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);

