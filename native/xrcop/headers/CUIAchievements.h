// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIAchievements {
public:
    CUIAchievements(CUIScrollView*);
    auto DrawHint();
    auto ParentHasMe();
    auto Reset();
    auto SetDescription(char const*);
    auto SetFunctor(char const*);
    auto SetHint(char const*);
    auto SetIcon(char const*);
    auto SetName(char const*);
    auto SetRepeatable(bool);
    auto Update();
    auto init_from_xml(CUIXml&);
    ~CUIAchievements();
};
