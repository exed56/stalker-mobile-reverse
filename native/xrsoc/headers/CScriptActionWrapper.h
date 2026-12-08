// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CScriptActionWrapper {
public:
    auto execute();
    auto execute_static(CActionBase<CScriptGameObject>*);
    auto finalize();
    auto finalize_static(CActionBase<CScriptGameObject>*);
    auto initialize();
    auto initialize_static(CActionBase<CScriptGameObject>*);
    auto setup(CScriptGameObject*, CPropertyStorage*);
    auto setup_static(CActionBase<CScriptGameObject>*, CScriptGameObject*, CPropertyStorage*);
    auto weight(CConditionState<COperatorConditionAbstract<unsigned int, bool> > const&, CConditionState<COperatorConditionAbstract<unsigned int, bool> > const&) const;
    auto weight_static(CActionBase<CScriptGameObject>*, CConditionState<COperatorConditionAbstract<unsigned int, bool> > const&, CConditionState<COperatorConditionAbstract<unsigned int, bool> > const&);
};
