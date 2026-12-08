// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class Miniball {
public:
    auto build();
    auto center() const;
    auto check_in(_vector3<float> const&);
    auto max_excess(std::__ndk1::__list_iterator<_vector3<float>, void*>, std::__ndk1::__list_iterator<_vector3<float>, void*>, std::__ndk1::__list_iterator<_vector3<float>, void*>&) const;
    auto move_to_front(std::__ndk1::__list_iterator<_vector3<float>, void*>);
    auto mtf_mb(std::__ndk1::__list_iterator<_vector3<float>, void*>);
    auto nr_support_gVectors() const;
    auto num_points() const;
    auto pivot_mb(std::__ndk1::__list_iterator<_vector3<float>, void*>);
    auto points_begin() const;
    auto points_end() const;
    auto squared_radius() const;
    auto support_points_begin() const;
    auto support_points_end() const;
};
