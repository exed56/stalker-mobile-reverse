// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIRankingsCoC {
public:
    CUIRankingsCoC(CUIScrollView*);
    auto DrawHint();
    auto ParentHasMe() const;
    auto Reset();
    auto SetDescription(char const*);
    auto SetHint(char const*) const;
    auto SetIcon(char const*) const;
    auto SetName(char const*) const;
    auto Update();
    auto init_from_xml(CUIXml&, unsigned char, bool);
    ~CUIRankingsCoC();
};
