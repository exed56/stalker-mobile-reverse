// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CPostProcessValue {
public:
    auto add_value(float, float, int);
    auto clear_all_keys();
    auto delete_value(float);
    auto get_value(float, float&, int);
    auto load(IReader&);
    auto save(IWriter&);
    auto update_value(float, float, int);
};
