// navigation
if (keyboard_check_pressed(vk_up)) selected--;
if (keyboard_check_pressed(vk_down)) selected++;

// clamp
selected = clamp(selected, 0, array_length(choices) - 1);

// confirm
if (keyboard_check_pressed(vk_enter)) {

    var pick = choices[selected];

    with (obj_character) {

        if (pick.type == "skill") {

            // upgrade or add
            var found = false;

            for (var i = 0; i < array_length(skills); i++) {
                if (skills[i].name == pick.name) {

                    skills[i].level++;
                    skills[i].damage += 2;
                    skills[i].cooldown = max(10, skills[i].cooldown - 5);

                    found = true;
                }
            }

            if (!found) {
                array_push(skills, scr_skill_data(pick.name));
            }

        } else if (pick.type == "passive") {
            array_push(passives, pick.name);
        }

        state = "game";
    }

    instance_destroy();
}