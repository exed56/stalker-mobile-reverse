// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CGroupHierarchyHolder {
public:
    auto register_in_agent_manager(CEntity*);
    auto register_in_group(CEntity*);
    auto register_in_group_senses(CEntity*);
    auto register_in_squad(CEntity*);
    auto register_member(CEntity*);
    auto unregister_in_agent_manager(CEntity*);
    auto unregister_in_group(CEntity*);
    auto unregister_in_group_senses(CEntity*);
    auto unregister_in_squad(CEntity*);
    auto unregister_member(CEntity*);
    auto update_leader();
    ~CGroupHierarchyHolder();
};
