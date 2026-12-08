// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSpaceRestrictionManager {
public:
    CSpaceRestrictionManager();
    auto accessible(unsigned short, Fsphere const&);
    auto accessible(unsigned short, unsigned int, float);
    auto accessible_nearest(unsigned short, _vector3<float> const&, _vector3<float>&);
    auto add_restrictions(unsigned short, shared_str, shared_str);
    auto base_in_restrictions(unsigned short);
    auto base_out_restrictions(unsigned short);
    auto change_restrictions(unsigned short, shared_str, shared_str, shared_str, shared_str);
    auto clear();
    auto collect_garbage();
    auto difference_restrictions(shared_str&, shared_str);
    auto in_restrictions(unsigned short);
    auto join_restrictions(shared_str&, shared_str);
    auto on_default_restrictions_changed();
    auto out_restrictions(unsigned short);
    auto remove_border(unsigned short);
    auto remove_restrictions(unsigned short, shared_str, shared_str);
    auto restrict(unsigned short, shared_str, shared_str);
    auto restriction(shared_str, shared_str);
    auto restriction(unsigned short);
    auto restriction_presented(shared_str, shared_str) const;
    auto unrestrict(unsigned short);
    ~CSpaceRestrictionManager();
};
