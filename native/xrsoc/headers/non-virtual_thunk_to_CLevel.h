// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class non-virtual thunk to CLevel {
public:
    auto OnConnectRejected();
    auto OnEvent(CEvent*, unsigned long, unsigned long);
    auto OnFrame();
    auto OnInvalidHost();
    auto OnInvalidPassword();
    auto OnMessage(void*, unsigned int);
    auto OnRender();
    auto OnSessionFull();
    auto OnSessionTerminate(char const*);
    auto Send(NET_Packet&, unsigned int, unsigned int);
    ~CLevel();
};
