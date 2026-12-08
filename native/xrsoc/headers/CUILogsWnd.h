// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUILogsWnd {
public:
    auto AddNewsItem(GAME_NEWS_DATA&);
    CUILogsWnd();
    auto CreateItem();
    auto GetShiftPeriod(unsigned long, int);
    auto Init();
    auto ItemFromCache();
    auto NextPeriod(CUIWindow*, void*);
    auto OnKeyboardAction(int, EUIMessages);
    auto PerformWork();
    auto PrevPeriod(CUIWindow*, void*);
    auto ReLoadNews();
    auto SendMessage(CUIWindow*, short, void*);
    auto Show(bool);
    auto Update();
    auto UpdateChecks(CUIWindow*, void*);
    auto on_scroll_keys(int);
    ~CUILogsWnd();
};
