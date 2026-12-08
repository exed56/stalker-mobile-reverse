// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class xrGameModule {
public:
    auto create_persistent();
    auto destroy_persistent(IGame_Persistent*&);
    auto finalize();
    auto initialize(IFactoryObject* (*&)(unsigned long), void (*&)(IFactoryObject*));
};
