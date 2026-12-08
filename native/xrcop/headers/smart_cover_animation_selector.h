// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace smart_cover {
class animation_selector {
public:
    animation_selector(CAI_Stalker*);
    auto current_operator() const;
    auto finalize();
    auto initialize();
    auto load(IReader&);
    auto modify_animation(CBlend*);
    auto on_animation_end();
    auto save(NET_Packet&);
    auto select_animation(bool&);
    auto setup(CAI_Stalker*, CPropertyStorage*);
    ~animation_selector();
};
} // namespace smart_cover
