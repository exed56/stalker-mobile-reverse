// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CTeamBaseZone {
public:
    CTeamBaseZone();
    auto Center(_vector3<float>&) const;
    auto Radius() const;
    auto feel_touch_contact(IGameObject*);
    auto feel_touch_delete(IGameObject*);
    auto feel_touch_new(IGameObject*);
    auto net_Destroy();
    auto net_Spawn(CSE_Abstract*);
    auto reinit();
    auto shedule_Update(unsigned int);
    ~CTeamBaseZone();
};
