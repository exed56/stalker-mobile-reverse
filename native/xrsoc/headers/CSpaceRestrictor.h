// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSpaceRestrictor {
public:
    auto Center(_vector3<float>&) const;
    auto Radius() const;
    auto UsedAI_Locations();
    auto inside(Fsphere const&) const;
    auto net_Destroy();
    auto net_Spawn(CSE_Abstract*);
    auto prepare() const;
    auto prepared_inside(Fsphere const&) const;
    auto script_register(lua_State*);
    auto spatial_move();
    ~CSpaceRestrictor();
};
