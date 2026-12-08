// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace CDB {
class Collector {
public:
    auto VPack(_vector3<float> const&, float);
    auto add_face(_vector3<float> const&, _vector3<float> const&, _vector3<float> const&, unsigned short, unsigned short);
    auto add_face_D(_vector3<float> const&, _vector3<float> const&, _vector3<float> const&, unsigned int);
    auto add_face_packed(_vector3<float> const&, _vector3<float> const&, _vector3<float> const&, unsigned short, unsigned short, float);
    auto add_face_packed_D(_vector3<float> const&, _vector3<float> const&, _vector3<float> const&, unsigned int, float);
    auto calc_adjacency(std::__ndk1::vector<unsigned int, xalloc<unsigned int> >&) const;
    auto remove_duplicate_T();
};
} // namespace CDB
