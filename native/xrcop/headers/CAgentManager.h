// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CAgentManager {
public:
    CAgentManager();
    auto init_components();
    auto init_scheduler();
    auto remove_components();
    auto remove_links(IGameObject*);
    auto update();
    auto update_impl();
    ~CAgentManager();
};
