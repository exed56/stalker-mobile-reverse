// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CAgentMemberManager {
public:
    auto add(CEntity*);
    auto can_cry_noninfo_phrase() const;
    auto can_detour() const;
    auto can_throw_grenade(_vector3<float> const&) const;
    auto combat_members();
    auto cover_detouring() const;
    auto get_member(unsigned short const&);
    auto in_detour() const;
    auto mask(unsigned short const&) const;
    auto non_combat_members_mask() const;
    auto on_throw_completed();
    auto register_in_combat(CAI_Stalker const*);
    auto registered_in_combat(CAI_Stalker const*) const;
    auto remove(CEntity*);
    auto remove_links(IGameObject*);
    auto unregister_in_combat(CAI_Stalker const*);
    auto update();
    ~CAgentMemberManager();
};
