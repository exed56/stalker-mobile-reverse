// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class INetLog {
public:
    auto FlushLog();
    INetLog(char const*, unsigned int);
    auto LogData(unsigned int, void*, unsigned int, bool);
    auto LogPacket(unsigned int, NET_Packet*, bool);
    ~INetLog();
};
