// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CActorMP {
public:
    CActorMP();
    auto Die(IGameObject*);
    auto DumpActiveParams(shared_str const&, CInifile&) const;
    auto OnEvent(NET_Packet&, unsigned short);
    auto On_LostEntity();
    auto On_SetEntity();
    auto cam_Set(ACTOR_DEFS::EActorCameras);
    auto fill_state(actor_mp_state&);
    auto net_Export(NET_Packet&);
    auto net_Import(NET_Packet&);
    auto net_Relevant();
    auto postprocess_packet(ACTOR_DEFS::net_update_A&);
    auto process_packet(ACTOR_DEFS::net_update&);
    auto use_booster(NET_Packet&);
};
