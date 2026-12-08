// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace CDB {
class CollectorPacked {
public:
    CollectorPacked(Fbox3 const&, unsigned int, unsigned int);
    auto VPack(_vector3<float> const&);
    auto add_face(_vector3<float> const&, _vector3<float> const&, _vector3<float> const&, unsigned short, unsigned short, unsigned int);
    auto add_face_D(_vector3<float> const&, _vector3<float> const&, _vector3<float> const&, unsigned int, unsigned int);
    auto clear();
};
} // namespace CDB
