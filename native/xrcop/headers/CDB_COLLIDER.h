// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace CDB {
class COLLIDER {
public:
    auto box_query(unsigned int, CDB::MODEL const*, _vector3<float> const&, _vector3<float> const&);
    auto frustum_query(unsigned int, CDB::MODEL const*, CFrustum const&);
    auto r_add();
    auto r_free();
    auto ray_query(unsigned int, CDB::MODEL const*, _vector3<float> const&, _vector3<float> const&, float);
    ~COLLIDER();
};
} // namespace CDB
