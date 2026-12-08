// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CRestrictedObject {
public:
    auto accessible(_vector3<float> const&) const;
    auto accessible(_vector3<float> const&, float) const;
    auto accessible(unsigned int) const;
    auto accessible(unsigned int, float) const;
    auto accessible_nearest(_vector3<float> const&, _vector3<float>&) const;
    auto actual(bool);
    auto add_border(_vector3<float> const&, _vector3<float> const&) const;
    auto add_border(unsigned int, float) const;
    auto add_border(unsigned int, unsigned int) const;
    auto add_restrictions(shared_str const&, shared_str const&);
    auto add_restrictions(std::__ndk1::vector<unsigned short, xalloc<unsigned short> > const&, std::__ndk1::vector<unsigned short, xalloc<unsigned short> > const&);
    auto base_in_restrictions() const;
    auto base_out_restrictions() const;
    auto in_restrictions() const;
    auto net_Destroy();
    auto net_Spawn(CSE_Abstract*);
    auto out_restrictions() const;
    auto remove_all_restrictions();
    auto remove_all_restrictions(RestrictionSpace::ERestrictorTypes const&);
    auto remove_border() const;
    auto remove_restrictions(shared_str const&, shared_str const&);
    auto remove_restrictions(std::__ndk1::vector<unsigned short, xalloc<unsigned short> > const&, std::__ndk1::vector<unsigned short, xalloc<unsigned short> > const&);
    ~CRestrictedObject();
};
