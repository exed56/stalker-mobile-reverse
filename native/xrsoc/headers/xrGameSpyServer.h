// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class xrGameSpyServer {
public:
    auto Assign_ServerType(char (&) [512]);
    auto CDKey_Init();
    auto CDKey_ShutDown();
    auto Check_ServerAccess(IClient*, char (&) [512]);
    auto Connect(shared_str&, GameDescriptionData&);
    auto GetPlayersCount();
    auto GetServerInfo(CServerInfo*);
    auto HasPassword();
    auto HasProtected();
    auto NeedToCheckClient_GameSpy_CDKey(IClient*);
    auto OnCDKey_ReValidation(int, int, char*);
    auto OnCDKey_Validation(int, int, char*);
    auto OnCL_Disconnected(IClient*);
    auto OnMessage(NET_Packet&, ClientID);
    auto QR2_Init(int);
    auto QR2_ShutDown();
    auto SendChallengeString_2_Client(IClient*);
    auto Update();
    auto client_Create();
    xrGameSpyServer();
    ~xrGameSpyServer();
};
