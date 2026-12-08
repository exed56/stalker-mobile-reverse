// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class IPureClient {
public:
    auto ClearStatistic();
    auto CloseNetHost();
    auto Connect(char const*);
    auto ConnectNetHost(char const*, int, char const*);
    auto CoopNetStats(std::__ndk1::basic_string<char, std::__ndk1::char_traits<char>, xalloc<char> >&, float);
    auto CoopTimeSync(unsigned int);
    auto Disconnect();
    auto Flush_Send_Buffer();
    auto GetServerAddress(ip_address&, unsigned int*);
    IPureClient(CTimer*);
    auto OnMessage(void*, unsigned int);
    auto Send(NET_Packet&, unsigned int, unsigned int);
    auto SendTo_LL(void*, unsigned int, unsigned int, unsigned int);
    auto Sync_Average();
    auto Sync_Thread();
    auto UpdateStatistic();
    auto _Recieve(void const*, unsigned int, unsigned int);
    auto _SendTo_LL(void const*, unsigned int, unsigned int, unsigned int);
    auto net_Handler(unsigned int, void*);
    auto net_HasBandwidth();
    auto net_IsSyncronised();
    auto net_Syncronize();
    auto net_isDisconnected() const;
    ~IPureClient();
};
