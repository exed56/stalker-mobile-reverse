// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace CDB {
class MODEL {
public:
    MODEL();
    auto build(_vector3<float>*, unsigned int, CDB::TRI*, unsigned int, void (*)(_vector3<float>*, unsigned int, CDB::TRI*, unsigned int, void*), void*);
    auto build_internal(_vector3<float>*, unsigned int, CDB::TRI*, unsigned int, void (*)(_vector3<float>*, unsigned int, CDB::TRI*, unsigned int, void*), void*);
    auto deserialize(char const*, bool, bool (*)(IReader&));
    auto deserialize_tree(IReader*);
    auto load_geom(_vector3<float>*, unsigned int, CDB::TRI*, unsigned int);
    auto memory();
    auto serialize(IWriter&, void (*)(IWriter&)) const;
    auto serialize(char const*, void (*)(IWriter&)) const;
    auto syncronize_impl() const;
    ~MODEL();
};
} // namespace CDB
