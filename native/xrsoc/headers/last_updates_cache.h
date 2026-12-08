// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class last_updates_cache {
public:
    auto add_update(unsigned short, NET_Packet const&);
    auto get_last_equpdates(unsigned short, NET_Packet const&);
    last_updates_cache();
    auto search_entity(unsigned short);
    auto search_most_expired(unsigned int, unsigned int);
};
