choices = [];
var char = global.selected_character;

// build 3 random choices
for (var i = 0; i < 3; i++) {

    var choice;

    if (irandom(1) == 0) {
        var skill_name = char.skill_pool[irandom(array_length(char.skill_pool) - 1)];
        choice = { type: "skill", name: skill_name };
    } else {
        var passive_name = char.passive_pool[irandom(array_length(char.passive_pool) - 1)];
        choice = { type: "passive", name: passive_name };
    }

    array_push(choices, choice);
}

selected = 0;