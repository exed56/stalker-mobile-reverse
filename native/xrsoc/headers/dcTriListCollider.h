// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class dcTriListCollider {
public:
    auto CollideBox(dxGeom*, int, dContactGeom*, int);
    auto CollideCylinder(dxGeom*, int, dContactGeom*, int);
    auto CollideSphere(dxGeom*, int, dContactGeom*, int);
    auto dSortedTriBox(float const*, float const*, float const*, CDB::TRI*, float, dxGeom*, dxGeom*, int, dContactGeom*, int);
    auto dSortedTriCyl(float const*, float const*, float const*, CDB::TRI*, float, dxGeom*, dxGeom*, int, dContactGeom*, int);
    auto dSortedTriSphere(float const*, float const*, float const*, CDB::TRI*, float, dxGeom*, dxGeom*, int, dContactGeom*, int);
    auto dTriBox(float const*, float const*, float const*, Triangle*, dxGeom*, dxGeom*, int, dContactGeom*, int);
    auto dTriCyl(float const*, float const*, float const*, Triangle*, dxGeom*, dxGeom*, int, dContactGeom*, int);
    auto dTriSphere(float const*, float const*, float const*, Triangle*, dxGeom*, dxGeom*, int, dContactGeom*, int);
    dcTriListCollider(dxGeom*);
    ~dcTriListCollider();
};
