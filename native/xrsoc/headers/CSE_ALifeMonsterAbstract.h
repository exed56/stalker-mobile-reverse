// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSE_ALifeMonsterAbstract {
public:
    CSE_ALifeMonsterAbstract(char const*);
    auto FillProps(char const*, std::__ndk1::vector<PropItem*, xalloc<PropItem*> >&);
    auto Rank();
    auto STATE_Read(NET_Packet&, unsigned short);
    auto STATE_Write(NET_Packet&);
    auto UPDATE_Read(NET_Packet&);
    auto UPDATE_Write(NET_Packet&);
    auto add_offline(std::__ndk1::vector<unsigned short, xalloc<unsigned short> > const&, bool const&);
    auto add_online(bool const&);
    auto base();
    auto bfActive();
    auto create_brain();
    auto draw_level_position() const;
    auto ef_creature_type() const;
    auto ef_detector_type() const;
    auto ef_weapon_type() const;
    auto has_detector();
    auto init();
    auto kill();
    auto need_update(CSE_ALifeDynamicObject*);
    auto on_location_change() const;
    auto on_register();
    auto on_unregister();
    auto redundant() const;
    auto script_register(lua_State*);
    auto tfGetActionType(CSE_ALifeSchedulable*, int, bool);
    auto tpfGetBestDetector();
    auto tpfGetBestWeapon(ALife::EHitType&, float&);
    auto update();
    auto vfCheckForPopulationChanges();
    ~CSE_ALifeMonsterAbstract();
};
