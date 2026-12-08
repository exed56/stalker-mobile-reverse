// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSE_ALifeHumanAbstract {
public:
    CSE_ALifeHumanAbstract(char const*);
    auto FillProps(char const*, std::__ndk1::vector<PropItem*, xalloc<PropItem*> >&);
    auto STATE_Read(NET_Packet&, unsigned short);
    auto STATE_Write(NET_Packet&);
    auto UPDATE_Read(NET_Packet&);
    auto UPDATE_Write(NET_Packet&);
    auto add_offline(std::__ndk1::vector<unsigned short, xalloc<unsigned short> > const&, bool const&);
    auto add_online(bool const&);
    auto base();
    auto bfPerformAttack();
    auto create_brain();
    auto init();
    auto on_register();
    auto on_unregister();
    auto script_register(lua_State*);
    auto spawn_supplies();
    auto tfGetActionType(CSE_ALifeSchedulable*, int, bool);
    auto tpfGetBestDetector();
    auto tpfGetBestWeapon(ALife::EHitType&, float&);
    auto update();
    auto vfAttachItems(ALife::ETakeType);
    auto vfDetachAll(bool);
    auto vfProcessItems();
    auto vfUpdateWeaponAmmo();
    ~CSE_ALifeHumanAbstract();
};
