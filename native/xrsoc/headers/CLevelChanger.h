// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CLevelChanger {
public:
    auto Center(_vector3<float>&) const;
    auto Radius() const;
    auto feel_touch_contact(IGameObject*);
    auto feel_touch_new(IGameObject*);
    auto get_reject_pos(_vector3<float>&, _vector3<float>&);
    auto load(IReader&);
    auto net_Destroy();
    auto net_SaveRelevant();
    auto net_Spawn(CSE_Abstract*);
    auto save(NET_Packet&);
    auto shedule_Update(unsigned int);
    auto update_actor_invitation();
    ~CLevelChanger();
};
