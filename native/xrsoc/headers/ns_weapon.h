// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class ns_weapon {
public:
    auto attach(ns_inv_item*, bool);
    auto can_attach(ns_inv_item*);
    auto can_detach(char const*);
    auto detach(char const*, bool);
    auto fire_mode() const;
    auto fire_modes() const;
    auto get_ammo_elapsed() const;
    auto get_cur_fire_mode() const;
    auto get_pdm_base() const;
    auto get_shot_dec() const;
    auto get_zoom_factor() const;
    auto get_zoom_rotation_factor() const;
    auto gl_status() const;
    auto has_fire_mode() const;
    auto lowered() const;
    auto scope_name() const;
    auto scope_status() const;
    auto set_ammo_elapsed(int);
    auto set_cur_fire_mode(int);
    auto set_pdm_base(float);
    auto set_shot_dec(float);
    auto set_zoom_factor(float);
    auto set_zoom_rotation_factor(float);
    auto silencer_status() const;
    auto start_fire();
    auto stop_fire();
    auto switch_gl();
    auto ui_scope();
    auto use_scope_texture();
};
