// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class cdb_prebuild {
public:
    auto build_cb(_vector3<float>*, unsigned int, CDB::TRI*, unsigned int, void*);
    auto build_one(cdb_prebuild::Job const&);
    auto mem_total_mb();
    auto native_path(char (&) [8192], char const*);
    auto on_disk(char const*);
    auto rescan_cache();
    auto serialize_cb(IWriter&);
};
