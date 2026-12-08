// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSE_ALifeAnomalousZone {
public:
    CSE_ALifeAnomalousZone(char const*);
    auto FillProps(char const*, std::__ndk1::vector<PropItem*, xalloc<PropItem*> >&);
    auto STATE_Read(NET_Packet&, unsigned short);
    auto STATE_Write(NET_Packet&);
    auto UPDATE_Read(NET_Packet&);
    auto UPDATE_Write(NET_Packet&);
    auto base();
    auto bfActive();
    auto ef_anomaly_type() const;
    auto ef_creature_type() const;
    auto ef_weapon_type() const;
    auto init();
    auto keep_saved_data_anyway() const;
    auto on_spawn();
    auto script_register(lua_State*);
    auto spawn_artefacts();
    auto tfGetActionType(CSE_ALifeSchedulable*, int, bool);
    auto tpfGetBestDetector();
    auto tpfGetBestWeapon(ALife::EHitType&, float&);
    ~CSE_ALifeAnomalousZone();
};
