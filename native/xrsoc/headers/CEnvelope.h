// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CEnvelope {
public:
    CEnvelope(CEnvelope*);
    auto Clear();
    auto ClearAndFree();
    auto DeleteKey(float);
    auto Evaluate(float);
    auto FindKey(float, float);
    auto FindNearestKey(float, std::__ndk1::__wrap_iter<st_Key**>&, std::__ndk1::__wrap_iter<st_Key**>&, float);
    auto GetLength(float*, float*);
    auto InsertKey(float, float);
    auto LoadA(IReader&);
    auto Load_1(IReader&);
    auto Load_2(IReader&);
    auto Optimize();
    auto RotateKeys(float);
    auto Save(IWriter&);
    auto SaveA(IWriter&);
    auto ScaleKeys(float, float, float, float);
    ~CEnvelope();
};
