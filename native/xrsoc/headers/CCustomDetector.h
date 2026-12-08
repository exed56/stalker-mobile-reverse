// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CCustomDetector {
public:
    CCustomDetector();
    auto CheckCompatibility(CHudItem*);
    auto CheckCompatibilityInt(CHudItem*, unsigned short*);
    auto HideDetector(bool);
    auto IsWorking();
    auto Load(char const*);
    auto OnActiveItem();
    auto OnAnimationEnd(unsigned int);
    auto OnH_A_Chield();
    auto OnH_B_Independent(bool);
    auto OnHiddenItem();
    auto OnMoveToRuck(SInvItemPlace const&);
    auto OnMoveToSlot(SInvItemPlace const&);
    auto OnStateSwitch(unsigned int, unsigned int);
    auto ShowDetector(bool);
    auto SoCZonesWorking();
    auto ToggleDetector(bool);
    auto TurnDetectorInternal(bool);
    auto UpdateCL();
    auto UpdateNightVisionMode(bool);
    auto UpdateVisibility();
    auto UpdateXForm();
    auto UpfateWork();
    auto net_Spawn(CSE_Abstract*);
    auto ns_passive_hint();
    auto ns_pick_actor_detector(CInventory&);
    auto shedule_Update(unsigned int);
    ~CCustomDetector();
};
