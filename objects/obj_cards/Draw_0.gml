// Highlight if hovered
var hovered = position_meeting(mouse_x, mouse_y, id);

if (hovered) {
    draw_set_alpha(0.8);  // slightly transparent highlight
    draw_self();
    draw_set_alpha(1);    // reset alpha
} else {
    draw_self();
}