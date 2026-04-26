selected_index = 0;

characters = [
    {
        name: "Airbender",
        sprite: spr_airbender,
        max_hp: 100,
        hp: 120,
        speed: 2,
        attack: 5,

        starting_skill: "wind_slash",
        skill_pool: ["wind_slash", "tornado", "air_burst"],
        passive_pool: ["speed_boost", "cooldown_reduction"]
    },

    {
        name: "Mage",
        sprite: character_strip,
        max_hp: 100,
        hp: 70,
        speed: 3,
        attack: 7,

        starting_skill: "magic_orb",
        skill_pool: ["magic_orb", "fireball", "lightning"],
        passive_pool: ["mana_boost", "damage_up"]
    }
];