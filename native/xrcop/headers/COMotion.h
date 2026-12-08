// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class COMotion {
public:
    COMotion();
    COMotion(COMotion*);
    auto Clear();
    auto CreateKey(float, _vector3<float> const&, _vector3<float> const&) const;
    auto DeleteKey(float) const;
    auto FindNearestKey(float, float&, float&, float) const;
    auto GetLength(float*, float*) const;
    auto KeyCount() const;
    auto Load(IReader&);
    auto LoadMotion(char const*);
    auto NormalizeKeys(float, float, float);
    auto Save(IWriter&);
    auto SaveMotion(char const*);
    auto ScaleKeys(float, float, float) const;
    auto _Evaluate(float, _vector3<float>&, _vector3<float>&) const;
    ~COMotion();
};
