// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CGameSpy_BrowsersWrapper {
public:
    CGameSpy_BrowsersWrapper();
    auto CheckDirectConnection(int);
    auto ForgetAllServers();
    auto GetBool(void*, int, bool);
    auto GetFloat(void*, int, float);
    auto GetInt(void*, int, int);
    auto GetServerByIndex(int);
    auto GetServerInfoByIndex(ServerInfo*, int);
    auto GetServersCount();
    auto HasAllKeys(int);
    auto RefreshList_Full(bool, char const*);
    auto RefreshQuick(int);
    auto SubscribeUpdates(fastdelegate::FastDelegate<void ()>);
    auto UnsubscribeUpdates(unsigned long);
    auto Update();
    auto UpdateCb(CGameSpy_Browser*);
    ~CGameSpy_BrowsersWrapper();
};
