// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CALifeStorageManager {
public:
    auto load(char const*);
    auto load(void*, unsigned int const&, char const*);
    auto prepare_objects_for_save();
    auto save(NET_Packet&);
    auto save(char const*, bool);
    ~CALifeStorageManager();
};
