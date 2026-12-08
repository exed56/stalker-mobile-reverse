// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CWalmarkManager {
public:
    auto AddWallmark(_vector3<float> const&, _vector3<float> const&, float, float, IWallMarkArray&, int);
    CWalmarkManager();
    auto Clear();
    auto Load(char const*);
    auto PlaceWallmarks(_vector3<float> const&);
    auto StartWorkflow();
    ~CWalmarkManager();
};
