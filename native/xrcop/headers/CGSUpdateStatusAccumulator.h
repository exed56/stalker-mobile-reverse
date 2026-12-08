// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CGSUpdateStatusAccumulator {
public:
    CGSUpdateStatusAccumulator(GSUpdateStatus);
    auto GetOptimistic() const;
    auto GetPessimistic() const;
    auto IsStatusGood(GSUpdateStatus);
    auto Register(GSUpdateStatus);
    auto Reset(GSUpdateStatus);
};
