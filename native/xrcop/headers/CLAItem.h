// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CLAItem {
public:
    CLAItem();
    auto CalculateBGR(float, int&);
    auto CalculateRGB(float, int&);
    auto DeleteKey(int);
    auto InitDefault();
    auto InsertKey(int, unsigned int);
    auto InterpolateBGR(int);
    auto InterpolateRGB(int);
    auto Load(IReader&);
    auto MoveKey(int, int);
    auto NextKeyFrame(int);
    auto PrevKeyFrame(int);
    auto Resize(int);
    auto Save(IWriter&);
};
