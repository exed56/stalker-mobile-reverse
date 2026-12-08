// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CCustomDetector {
public:
    auto AnomalyAnimationEnd(unsigned int);
    auto AnomalyStateSwitch(unsigned int, unsigned int);
    auto AnomalyVisibility();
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
    auto ToggleDetector(bool);
    auto TurnDetectorInternal(bool);
    auto UpdateCL();
    auto UpdateHudAdditonal(Fmatrix&);
    auto UpdateNightVisionMode(bool);
    auto UpdateVisibility();
    auto UpdateXForm();
    auto UpfateWork();
    auto net_Spawn(CSE_Abstract*);
    auto shedule_Update(unsigned int);
    ~CCustomDetector();
};
