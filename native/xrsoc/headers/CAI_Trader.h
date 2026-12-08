// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CAI_Trader {
public:
    auto AllowItemToTrade(CInventoryItem const*, SInvItemPlace const&) const;
    auto ArtefactPrice(CArtefact*);
    auto BoneCallback(CBoneInstance*);
    auto BuyArtefact(CArtefact*);
    CAI_Trader();
    auto Die(IGameObject*);
    auto DropItemSendMessage(IGameObject*);
    auto Load(char const*);
    auto LookAtActor(CBoneInstance*);
    auto OnEvent(NET_Packet&, unsigned short);
    auto OnStartTrade();
    auto OnStopTrade();
    auto Think();
    auto UpdateCL();
    auto UsedAI_Locations();
    auto _construct();
    auto bfAssignSound(CScriptEntityAction*);
    auto can_attach(CInventoryItem const*) const;
    auto dialog_sound_start(char const*);
    auto dialog_sound_stop();
    auto feel_touch_new(IGameObject*);
    auto g_WeaponBones(int&, int&, int&);
    auto g_fireParams(CHudItem const*, _vector3<float>&, _vector3<float>&);
    auto load(IReader&);
    auto net_Destroy();
    auto net_Export(NET_Packet&);
    auto net_Import(NET_Packet&);
    auto net_Spawn(CSE_Abstract*);
    auto reinit();
    auto reload(char const*);
    auto save(NET_Packet&);
    auto script_register(lua_State*);
    auto shedule_Update(unsigned int);
    auto spawn_supplies();
    auto tfGetRelationType(CEntityAlive const*) const;
    auto use_bolts() const;
    ~CAI_Trader();
};
