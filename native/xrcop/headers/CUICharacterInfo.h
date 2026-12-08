// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUICharacterInfo {
public:
    auto ClearInfo();
    auto InitCharacter(unsigned short);
    auto InitCharacterInfo(CUIXml*, char const*);
    auto InitCharacterInfo(_vector2<float>, _vector2<float>, CUIXml*);
    auto InitCharacterInfo(_vector2<float>, _vector2<float>, char const*, char const*);
    auto InitCharacterMP(char const*, char const*);
    auto Init_IconInfoItem(CUIXml&, char const*, CUICharacterInfo::UIItemType);
    auto Init_StrInfoItem(CUIXml&, char const*, CUICharacterInfo::UIItemType);
    auto ResetAllStrings();
    auto SetRelation(ALife::ERelationType, int);
    auto Update();
    auto UpdateRelation();
    auto get_actor_community(shared_str*, shared_str*);
    auto ignore_community(shared_str const&);
};
