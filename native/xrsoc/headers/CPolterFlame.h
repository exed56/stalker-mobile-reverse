// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CPolterFlame {
public:
    CPolterFlame(CPoltergeist*);
    auto create_flame(IGameObject const*);
    auto get_valid_flame_position(IGameObject const*, _vector3<float>&);
    auto load(char const*);
    auto on_destroy();
    auto on_die();
    auto select_state(CPolterFlame::SFlameElement*, CPolterFlame::EFlameState);
    auto update_schedule();
    ~CPolterFlame();
};
