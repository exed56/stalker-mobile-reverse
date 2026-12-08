// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSpaceRestrictionHolder {
public:
    auto clear();
    auto normalize_string(shared_str);
    auto register_restrictor(CSpaceRestrictor*, RestrictionSpace::ERestrictorTypes const&);
    auto restriction(shared_str);
    auto unregister_restrictor(CSpaceRestrictor*);
    ~CSpaceRestrictionHolder();
};
