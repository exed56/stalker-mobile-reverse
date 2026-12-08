// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CMonsterEventManager {
public:
    CMonsterEventManager();
    auto add_delegate(EEventType, fastdelegate::FastDelegate<void (IEventData*)>);
    auto clear();
    auto raise(EEventType, IEventData*);
    auto remove_delegate(EEventType, fastdelegate::FastDelegate<void (IEventData*)>);
    ~CMonsterEventManager();
};
