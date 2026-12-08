// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class Lock {
public:
    auto Enter();
    auto Leave();
    Lock();
    Lock(Lock&&);
    auto TryEnter();
    auto operator=(Lock&&);
    ~Lock();
};
