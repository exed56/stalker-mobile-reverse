// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CBastArtefact {
public:
    auto BastCollision(CEntityAlive*);
    CBastArtefact();
    auto Hit(SHit*);
    auto Load(char const*);
    auto ObjectContactCallback(bool&, bool, dContact&, SGameMtl*, SGameMtl*);
    auto UpdateCLChild();
    auto Useful() const;
    auto feel_touch_contact(IGameObject*);
    auto feel_touch_delete(IGameObject*);
    auto feel_touch_new(IGameObject*);
    auto net_Destroy();
    auto net_Spawn(CSE_Abstract*);
    auto setup_physic_shell();
    auto shedule_Update(unsigned int);
    ~CBastArtefact();
};
