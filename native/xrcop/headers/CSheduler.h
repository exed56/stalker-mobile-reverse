// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSheduler {
public:
    auto Destroy();
    auto DumpStatistics(IGameFont&, IPerformanceAlert*);
    auto EnsureOrder(ISheduled*, ISheduled*);
    auto Initialize();
    auto ProcessStep();
    auto Register(ISheduled*, bool);
    auto Registered(ISheduled*) const;
    auto Unregister(ISheduled*);
    auto Update();
    auto internal_Register(ISheduled*, bool);
    auto internal_Registration();
    auto internal_Unregister(ISheduled*, bool, bool);
};
