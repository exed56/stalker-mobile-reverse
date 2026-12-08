// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class INetQueue {
public:
    auto Create();
    auto Create(NET_Packet const&);
    INetQueue();
    auto LockQ();
    auto Release();
    auto Retreive();
    auto UnlockQ();
    ~INetQueue();
};
