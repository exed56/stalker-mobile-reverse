// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CScriptActionPlannerActionWrapper {
public:
    auto execute();
    auto execute_static(CActionPlannerAction<CScriptGameObject>*);
    auto finalize();
    auto finalize_static(CActionPlannerAction<CScriptGameObject>*);
    auto initialize();
    auto initialize_static(CActionPlannerAction<CScriptGameObject>*);
    auto setup(CScriptGameObject*, CPropertyStorage*);
    auto setup_static(CActionPlannerAction<CScriptGameObject>*, CScriptGameObject*, CPropertyStorage*);
    auto weight(CConditionState<COperatorConditionAbstract<unsigned int, bool> > const&, CConditionState<COperatorConditionAbstract<unsigned int, bool> > const&) const;
    auto weight_static(CActionPlannerAction<CScriptGameObject>*, CConditionState<COperatorConditionAbstract<unsigned int, bool> > const&, CConditionState<COperatorConditionAbstract<unsigned int, bool> > const&);
};
