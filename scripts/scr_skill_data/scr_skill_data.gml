function scr_skill_data(_name) {

    switch (_name) {

        case "magic_orb":
            return {
                name: "magic_orb",
                object: obj_magic_orb,
                cooldown: 80,
                timer: 0,
                damage: 5,
                speed: 0.9,
                level: 1
            };

        case "wind_slash":
            return {
                name: "wind_slash",
                object: obj_air,
                cooldown: 60,
                timer: 0,
                damage: 4,
                speed: 1.2,
                level: 1
            };
    }

    return {
        name: _name,
        object: noone,
        cooldown: 60,
        timer: 0,
        damage: 1,
        speed: 1,
        level: 1
    };
}