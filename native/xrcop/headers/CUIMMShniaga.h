// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIMMShniaga {
public:
    auto BtnCount();
    CUIMMShniaga();
    auto CreateList(std::__ndk1::vector<CUIStatic*, xalloc<CUIStatic*> >&, CUIXml&, char const*, bool);
    auto Draw();
    auto Fix(bool);
    auto GetPage() const;
    auto InitShniaga(CUIXml&, char const*);
    auto IsButton(CUIWindow*);
    auto OnBtnClick();
    auto OnControllerAction(int, ControllerAxisState const&, EUIMessages);
    auto OnDeviceReset();
    auto OnKeyboardAction(int, EUIMessages);
    auto OnMouseAction(float, float, EUIMessages);
    auto PageList(CUIMMShniaga::enum_page_id);
    auto ProcessEvent(CUIMMShniaga::EVENT);
    auto SelectBtn(CUIWindow*);
    auto SelectBtn(int);
    auto SelectBtnScript(int);
    auto SendMessage(CUIWindow*, short, void*);
    auto SetPage(CUIMMShniaga::enum_page_id, char const*, char const*);
    auto SetVisibleMagnifier(bool);
    auto ShowList(std::__ndk1::vector<CUIStatic*, xalloc<CUIStatic*> >&, CUIMMShniaga::enum_page_id);
    auto ShowMain();
    auto ShowNetworkGame();
    auto ShowNewGame();
    auto ShowPage(CUIMMShniaga::enum_page_id);
    auto Update();
    auto pos(float, float, unsigned int);
    ~CUIMMShniaga();
};
