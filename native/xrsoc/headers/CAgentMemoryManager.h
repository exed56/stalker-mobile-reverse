// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CAgentMemoryManager {
public:
    auto object_information(IGameObject const*, unsigned int&, _vector3<float>&);
    auto remove_links(IGameObject*);
    auto reset_memory_masks();
    auto update();
    auto update_memory_masks(unsigned long const&);
};
