// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class dxSpace {
public:
    auto add(dxGeom*);
    auto computeAABB();
    auto dirty(dxGeom*);
    dxSpace(dxSpace*);
    auto getCleanup();
    auto getGeom(int);
    auto getNumGeoms();
    auto query(dxGeom*);
    auto remove(dxGeom*);
    auto setCleanup(int);
    ~dxSpace();
};
