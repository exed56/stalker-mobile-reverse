// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CFrustum {
public:
    auto ClipPoly(svector<_vector3<float>, 48ul>&, svector<_vector3<float>, 48ul>&) const;
    auto CreateFromClipPoly(_vector3<float>*, unsigned long, _vector3<float>&, CFrustum&);
    auto CreateFromMatrix(Fmatrix&, unsigned int);
    auto CreateFromPlanes(Fplane*, unsigned long);
    auto CreateFromPoints(_vector3<float>*, unsigned long, _vector3<float>&);
    auto CreateFromPortal(svector<_vector3<float>, 48ul>*, _vector3<float>&, _vector3<float>&, Fmatrix&);
    auto CreateOccluder(_vector3<float>*, unsigned long, _vector3<float>&, CFrustum&);
    auto SimplifyPoly_AABB(svector<_vector3<float>, 48ul>*, Fplane&);
    auto _add(Fplane&);
    auto _add(_vector3<float>&, _vector3<float>&, _vector3<float>&);
    auto testAABB(float const*, unsigned int&) const;
    auto testPolyInside_dirty(_vector3<float>*, unsigned long) const;
    auto testSAABB(_vector3<float>&, float, float const*, unsigned int&) const;
    auto testSphere(_vector3<float>&, float, unsigned int&) const;
    auto testSphere_dirty(_vector3<float> const&, float) const;
};
