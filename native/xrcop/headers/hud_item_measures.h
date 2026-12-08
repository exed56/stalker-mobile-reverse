// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class hud_item_measures {
public:
    auto load(shared_str const&, IKinematics*);
    auto load_inertion_params(shared_str const&);
    auto load_monolithic(shared_str const&, IKinematics*, CHudItem*);
    auto update(Fmatrix&);
};
