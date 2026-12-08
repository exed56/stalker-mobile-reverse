// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class xrClientsPool {
public:
    auto Add(xrClientData*);
    auto Clear();
    auto ClearExpiredClients();
    auto Get(xrClientData*);
    xrClientsPool();
    ~xrClientsPool();
};
