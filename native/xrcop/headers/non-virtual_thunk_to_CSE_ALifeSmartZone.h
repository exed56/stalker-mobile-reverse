// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class non-virtual thunk to CSE_ALifeSmartZone {
public:
    auto STATE_Read(NET_Packet&, unsigned short);
    auto STATE_Write(NET_Packet&);
    auto UPDATE_Read(NET_Packet&);
    auto UPDATE_Write(NET_Packet&);
    auto base();
    auto bfActive();
    auto init();
    auto tfGetActionType(CSE_ALifeSchedulable*, int, bool);
    auto tpfGetBestDetector();
    auto tpfGetBestWeapon(ALife::EHitType&, float&);
    auto update();
    ~CSE_ALifeSmartZone();
};
