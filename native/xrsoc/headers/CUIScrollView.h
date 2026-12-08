// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIScrollView {
public:
    auto AddWindow(CUIWindow*, bool);
    CUIScrollView();
    CUIScrollView(CUIScrollBar*);
    auto Clear();
    auto Draw();
    auto FillDebugInfo();
    auto ForceUpdate();
    auto GetCurrentScrollPos() const;
    auto GetDesiredChildWidth() const;
    auto GetHorizIndent() const;
    auto GetItem(unsigned int);
    auto GetMaxScrollPos() const;
    auto GetMinScrollPos() const;
    auto GetPadSize();
    auto GetSelected();
    auto GetSize() const;
    auto GetVertIndent() const;
    auto InitScrollView();
    auto OnMouseAction(float, float, EUIMessages);
    auto OnScrollV(CUIWindow*, void*);
    auto RecalcSize();
    auto RemoveWindow(CUIWindow*);
    auto Scroll2ViewV() const;
    auto ScrollToBegin();
    auto ScrollToEnd();
    auto ScrollToWindow(CUIWindow*, float);
    auto SelectFirst();
    auto SendMessage(CUIWindow*, short, void*);
    auto SetDownIndention(float);
    auto SetFixedScrollBar(bool);
    auto SetLeftIndention(float);
    auto SetRightIndention(float);
    auto SetScrollBarProfile(char const*);
    auto SetScrollPos(int);
    auto SetSelected(CUIWindow*);
    auto SetUpIndention(float);
    auto Update();
    auto UpdateChildrenLenght();
    auto UpdateScroll();
    auto script_register(lua_State*);
    ~CUIScrollView();
};
