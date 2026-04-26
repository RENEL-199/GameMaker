global.skills = [];

function add_skill(_name, _desc, _apply_func)
{
    var skill = {
        name: _name,
        desc: _desc,
        apply: _apply_func
    };
    
    array_push(global.skills, skill);
}

// Example skills
add_skill("Fire Rate Up", "Increase attack speed",
function(player) {
    player.attack_speed += 0.2;
});

add_skill("Move Speed", "Move faster",
function(player) {
    player.movement_speed += 0.5;
});

add_skill("Damage Up", "Increase damage",
function(player) {
    player.damage += 2;
});

