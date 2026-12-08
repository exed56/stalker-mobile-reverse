// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class IGame_ObjectPool {
public:
    IGame_ObjectPool();
    auto clear();
    auto create(char const*);
    auto destroy(IGameObject*);
    auto prefetch();
    ~IGame_ObjectPool();
};
