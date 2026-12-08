// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_gl {
class CPSLibrary {
public:
    auto FindPED(char const*);
    auto FindPEDIt(char const*);
    auto FindPGD(char const*);
    auto FindPGDIt(char const*);
    auto Load(char const*);
    auto Load2();
    auto OnCreate();
    auto OnDestroy();
    auto Reload();
    auto Remove(char const*);
    auto RenamePED(xray::render::render_gl::PS::CPEDef*, char const*);
    auto RenamePGD(xray::render::render_gl::PS::CPGDef*, char const*);
    auto ns_load_dir(char const*);
    auto particles_group_begin() const;
    auto particles_group_end() const;
    auto particles_group_id(xray::render::render_gl::PS::CPGDef const&) const;
    auto particles_group_next(xray::render::render_gl::PS::CPGDef const* const*&) const;
};
} // namespace render_gl
} // namespace render
} // namespace xray
