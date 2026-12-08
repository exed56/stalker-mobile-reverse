// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSpaceRestrictionBridge {
public:
    auto accessible_nearest(_vector3<float> const&, _vector3<float>&, bool);
    auto border() const;
    auto change_implementation(CSpaceRestrictionBase*);
    auto default_restrictor() const;
    auto initialize();
    auto initialized() const;
    auto inside(Fsphere const&);
    auto inside(unsigned int, bool);
    auto inside(unsigned int, bool, float);
    auto name() const;
    auto on_border(_vector3<float> const&) const;
    auto out_of_border(_vector3<float> const&);
    auto shape() const;
    auto sphere() const;
    ~CSpaceRestrictionBridge();
};
