// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CConditionState<COperatorConditionAbstract<unsigned int, bool> > {
public:
    auto add_condition(COperatorConditionAbstract<unsigned int, bool> const&);
    auto clear();
    auto includes(CConditionState<COperatorConditionAbstract<unsigned int, bool> > const&) const;
    auto property(unsigned int const&) const;
    auto remove_condition(unsigned int const&);
};
