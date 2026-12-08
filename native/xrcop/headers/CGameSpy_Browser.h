// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CGameSpy_Browser {
public:
    CGameSpy_Browser(CGameSpy_Browser::SMasterListConfig const&);
    auto CallBack_OnUpdateCompleted();
    auto CheckDirectConnection(int);
    auto Clear();
    auto GetBool(void*, int, bool);
    auto GetFloat(void*, int, float);
    auto GetInt(void*, int, int);
    auto GetServerByIndex(int);
    auto GetServerInfoByIndex(ServerInfo*, int);
    auto GetServersCount();
    auto GetString(void*, int, char const*);
    auto HasAllKeys(int);
    auto Init(fastdelegate::FastDelegate<void (CGameSpy_Browser*)>);
    auto OnUpdateFailed(void*);
    auto ReadServerInfo(ServerInfo*, void*);
    auto RefreshListInternet(char const*);
    auto RefreshList_Full(bool, char const*);
    auto RefreshQuick(int);
    auto SortBrowserByPing();
    auto Update();
    auto UpdateServerList();
    ~CGameSpy_Browser();
};
