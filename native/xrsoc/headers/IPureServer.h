// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class IPureServer {
public:
    auto BanAddress(ip_address const&, unsigned int);
    auto BanClient(IClient*, unsigned int);
    auto BannedList_Load();
    auto BannedList_Save();
    auto ClearStatistic();
    auto Connect(char const*, GameDescriptionData&);
    auto CoopNetStats(std::__ndk1::basic_string<char, std::__ndk1::char_traits<char>, xalloc<char> >&, float);
    auto Disconnect();
    auto DisconnectAddress(ip_address const&, char const*);
    auto DisconnectClient(IClient*, char const*);
    auto Flush_Clients_Buffers();
    auto GetBannedClient(ip_address const&);
    auto GetClientAddress(ClientID, ip_address&, unsigned int*);
    auto GetNetGameDescription(GameDescriptionData&);
    auto HasBandwidth(IClient*);
    auto ID_to_client(ClientID, bool);
    IPureServer(CTimer*, bool);
    auto IpList_Load();
    auto IpList_Unload();
    auto IsNetClient(ClientID);
    auto IsPlayerIPDenied(unsigned int);
    auto NetClientsCount();
    auto OnCL_Connected(IClient*);
    auto OnCL_Disconnected(IClient*);
    auto OnMessage(NET_Packet&, ClientID);
    auto Print_Banned_Addreses();
    auto PumpNetClients();
    auto SendBroadcast(ClientID, NET_Packet&, unsigned int);
    auto SendBroadcast_LL(ClientID, void*, unsigned int, unsigned int);
    auto SendTo(ClientID, NET_Packet&, unsigned int, unsigned int);
    auto SendTo_Buf(ClientID, void*, unsigned int, unsigned int, unsigned int);
    auto SendTo_LL(ClientID, void*, unsigned int, unsigned int, unsigned int);
    auto StartNetHost(unsigned int);
    auto StopNetHost();
    auto UnBanAddress(ip_address const&);
    auto UpdateBannedList();
    auto UpdateClientStatistic(IClient*);
    auto _Recieve(void const*, unsigned int, unsigned int);
    auto net_Handler(unsigned int, void*);
    ~IPureServer();
};
