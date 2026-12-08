// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIHudStatesWnd {
public:
    CUIHudStatesWnd();
    auto DrawZoneIndicators();
    auto EnableFakeIndicators(bool);
    auto FakeUpdateIndicatorType(unsigned char, float);
    auto FireMode() const;
    auto InitFromXml(CUIXml&, char const*);
    auto Load_section();
    auto Load_section_type(ALife::EInfluenceType, char const*);
    auto SetAmmoIcon(shared_str const&);
    auto SwitchLA(bool, ALife::EInfluenceType);
    auto Update();
    auto UpdateActiveItemInfo(CActor*);
    auto UpdateHealth(CActor*);
    auto UpdateIndicatorType(CActor*, ALife::EInfluenceType);
    auto UpdateIndicators(CActor*);
    auto UpdateZones();
    auto get_indik_type(ALife::EHitType);
    auto get_zone_cur_power(ALife::EHitType);
    auto on_connected();
    auto reset_ui();
};
