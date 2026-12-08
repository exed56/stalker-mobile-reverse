// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class dxHashSpace {
public:
    auto cleanGeoms();
    auto collide(void*, void (*)(void*, dxGeom*, dxGeom*));
    auto collide2(void*, dxGeom*, void (*)(void*, dxGeom*, dxGeom*));
    dxHashSpace(dxSpace*);
    auto getLevels(int*, int*);
    auto setLevels(int, int);
};
