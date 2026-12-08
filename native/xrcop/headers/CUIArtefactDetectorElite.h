// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIArtefactDetectorElite {
public:
    auto Clear();
    auto Draw();
    auto GetUILocatorMatrix(Fmatrix&);
    auto RegisterItemToDraw(_vector3<float> const&, shared_str const&);
    auto construct(CEliteDetector*);
    auto update();
};
