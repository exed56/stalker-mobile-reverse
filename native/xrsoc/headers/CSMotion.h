// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSMotion {
public:
    CSMotion();
    CSMotion(CSMotion*);
    auto Clear();
    auto CopyMotion(CSMotion*);
    auto FindBoneMotion(shared_str);
    auto Load(IReader&);
    auto LoadMotion(char const*);
    auto Optimize();
    auto Save(IWriter&);
    auto SaveMotion(char const*);
    auto SortBonesBySkeleton(std::__ndk1::vector<CBone*, xalloc<CBone*> >&);
    auto WorldRotate(int, float, float, float);
    auto _Evaluate(int, float, _vector3<float>&, _vector3<float>&);
    auto add_empty_motion(shared_str const&);
    ~CSMotion();
};
