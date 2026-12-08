// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class victims_table {
public:
    auto add_name(shared_str const&);
    auto get_id_by_name(shared_str const&) const;
    auto get_name_by_id(unsigned char) const;
    auto net_load(NET_Packet*);
    auto net_save(NET_Packet*);
};
