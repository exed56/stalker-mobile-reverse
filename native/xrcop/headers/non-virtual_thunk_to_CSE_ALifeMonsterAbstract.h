// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class non-virtual thunk to CSE_ALifeMonsterAbstract {
public:
    auto FillProps(char const*, std::__ndk1::vector<PropItem*, xalloc<PropItem*> >&);
    auto STATE_Read(NET_Packet&, unsigned short);
    auto STATE_Write(NET_Packet&);
    auto UPDATE_Read(NET_Packet&);
    auto UPDATE_Write(NET_Packet&);
    auto base();
    auto bfActive();
    auto ef_creature_type() const;
    auto ef_detector_type() const;
    auto ef_weapon_type() const;
    auto init();
    auto need_update(CSE_ALifeDynamicObject*);
    auto on_location_change() const;
    auto tfGetActionType(CSE_ALifeSchedulable*, int, bool);
    auto tpfGetBestDetector();
    auto tpfGetBestWeapon(ALife::EHitType&, float&);
    auto update();
    ~CSE_ALifeMonsterAbstract();
};
