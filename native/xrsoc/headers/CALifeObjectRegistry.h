// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CALifeObjectRegistry {
public:
    CALifeObjectRegistry(char const*);
    auto get_object(IReader&);
    auto load(IReader&);
    auto save(IWriter&);
    auto save(IWriter&, CSE_ALifeDynamicObject*, unsigned int&);
    ~CALifeObjectRegistry();
};
