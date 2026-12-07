-- Object definitions for the camp site map.
-- Every entry: model name (GTA5 native model), position and heading (z rotation in degrees).
Config = Config or {}

Config.Objects = {
    -- Tent
    { model = 'prop_tent_01a',    coords = vector4(-1002.71, -2769.51, 13.86, 45.0) },
    -- Campfire
    { model = 'prop_beach_fire',  coords = vector4(-999.35, -2772.86, 13.94, 0.0) },
    -- Folding chair
    { model = 'prop_ld_foldchair', coords = vector4(-1000.20, -2773.30, 13.99, 150.0) },
    { model = 'prop_ld_foldchair', coords = vector4(-998.55, -2772.05, 13.99, 250.0) },
    -- Wooden crate
    { model = 'prop_boxpile_07d', coords = vector4(-1004.30, -2771.20, 13.94, 0.0) },
    -- Generator
    { model = 'prop_generator_03b', coords = vector4(-1005.15, -2772.90, 14.10, 90.0) },
    -- Trash bin
    { model = 'prop_bin_05a', coords = vector4(-1006.40, -2769.50, 13.95, 90.0) },
}
