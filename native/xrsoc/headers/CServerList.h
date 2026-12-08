// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CServerList {
public:
    auto AddBoolED(char const*, bool);
    auto AddBoolKeyED(void*, char const*, int);
    auto AddBoolKeyYN(void*, char const*, int);
    auto AddBoolYN(char const*, bool);
    auto AddIntKey(void*, char const*, int);
    auto AddIntKeyN(void*, float, char const*, char const*, int);
    auto AddServerDetail(GameInfo const&);
    auto AddServerToList(ServerInfo*);
    auto AddString(char const*, char const*);
    auto AddStringSt(char const*, char const*);
    auto AddTimeKey(void*, char const*, char const*, char const*, int);
    auto AfterAppear();
    auto AfterDisappear();
    auto BeforeAppear();
    auto BeforeDisapear();
    CServerList();
    auto ClearDetailedServerInfo();
    auto ClearSrvItems();
    auto ConnectToSelected();
    auto DestroySrvItems();
    auto FillUpDetailedServerInfo();
    auto GetFreeItem();
    auto InitFromXml(CUIXml&, char const*);
    auto InitHeader();
    auto IsValidItem(ServerInfo&);
    auto NeedToRefreshCurServer();
    auto NetRadioChanged(bool);
    auto OnUpdate();
    auto RefreshGameSpyList(bool);
    auto RefreshList();
    auto RefreshList_internal();
    auto RefreshQuick();
    auto ResetCurItem();
    auto RestoreCurItem();
    auto SaveCurItem();
    auto SendMessage(CUIWindow*, short, void*);
    auto SetConnectionErrCb(mixed_delegate<void (enum_connect_error, char const*), 0>);
    auto SetFilters(SServerFilters&);
    auto SetPlayerName(char const*);
    auto SetSortFunc(char const*, bool);
    auto SetSortFunc_internal(CServerList::ESortingMode, CServerList::ESortingType, bool);
    auto ShowServerInfo();
    auto SrvInfo2LstSrvInfo(ServerInfo const*);
    auto Update();
    auto UpdateServerInList(ServerInfo*, CUIListItemServer*);
    auto UpdateServerInList(ServerInfo*, int);
    auto UpdateSizes();
    auto UpdateVisibility();
    ~CServerList();
};
