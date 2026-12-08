// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIMapList {
public:
    CUIMapList();
    auto ClearList();
    auto GetCommandLine(char const*);
    auto GetCurGameType();
    auto GetMapItem_fromList1(shared_str const&);
    auto GetMapNameInt(EGameIDs, unsigned int);
    auto InitFromXml(CUIXml&, char const*);
    auto IsEmpty();
    auto LoadMapList();
    auto OnBtnDownClick();
    auto OnBtnLeftClick();
    auto OnBtnRightClick();
    auto OnBtnUpClick();
    auto OnListItemClicked();
    auto OnModeChange();
    auto SaveMapList();
    auto SendMessage(CUIWindow*, short, void*);
    auto SetMapInfo(CUIMapInfo*);
    auto SetMapPic(CUIStatic*);
    auto SetModeSelector(CUIWindow*);
    auto SetServerParams(char const*);
    auto SetWeatherSelector(CUIComboBox*);
    auto StartDedicatedServer();
    auto Update();
    auto UpdateMapList(EGameIDs);
    ~CUIMapList();
};
