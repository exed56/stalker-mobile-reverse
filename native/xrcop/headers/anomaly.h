// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class anomaly {
public:
    auto actor_fire();
    auto actor_jump();
    auto actor_land(float);
    auto before_hit(char const*, CGameObject*, SHit&);
    auto bullet_hit(char const*, CGameObject*, _vector3<float> const&, _vector3<float> const&, char const*, float, unsigned short);
    auto footstep(CGameObject*, SGameMtlPair const*, float, bool);
    auto freelook_toggle();
    auto hit_artefacts_on_belt(float, int, float&);
    auto install_xml_hook();
    auto item_text(char const*, CInventoryItem*, char const*);
    auto key_hook(char const*, int, int);
    auto menu_mode(char const*, void const*);
    auto register_console();
    auto reload_hud();
    auto restore_hud_fov();
    auto script_register(lua_State*);
    auto set_safemode(bool);
    auto update_hud_fov(CActor*, float);
    auto weapon_fired(CWeapon*, int);
    auto weapon_sway_enabled();
    auto zone_activate(CGameObject*, CGameObject*);
    auto zone_touch(CGameObject*);
};
