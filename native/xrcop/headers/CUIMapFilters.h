// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIMapFilters {
public:
    auto Activate(bool);
    CUIMapFilters();
    auto GetSelectedFilter() const;
    auto Init(CUIXml&);
    auto IsFilterEnabled(CUIMapFilters::eSpotsFilter) const;
    auto OnKeyboardAction(int, EUIMessages);
    auto Reset();
    auto SendMessage(CUIWindow*, short, void*);
    auto SetFilterEnabled(CUIMapFilters::eSpotsFilter, bool) const;
};
