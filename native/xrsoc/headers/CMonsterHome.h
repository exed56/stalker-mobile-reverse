// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CMonsterHome {
public:
    auto at_home();
    auto at_home(_vector3<float> const&);
    auto at_home(_vector3<float> const&, float);
    auto at_mid_home(_vector3<float> const&);
    auto at_min_home(_vector3<float> const&);
    auto get_home_point();
    auto get_place();
    auto get_place_in_cover();
    auto get_place_in_max_home();
    auto get_place_in_max_home_to_direction(_vector3<float>);
    auto get_place_in_mid_home();
    auto get_place_in_min_home();
    auto load(char const*);
    auto remove_home();
    auto set_move_dists(unsigned int, unsigned int);
    auto setup(char const*, float, float, bool, float);
    auto setup(unsigned int, float, float, bool, float);
};
