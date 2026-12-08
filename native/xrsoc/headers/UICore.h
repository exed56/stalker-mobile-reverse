// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class UICore {
public:
    auto AlignPixel(float&) const;
    auto ClientToScreenScaled(_vector2<float>&) const;
    auto ClientToScreenScaled(_vector2<float>&, float, float) const;
    auto ClientToScreenScaledHeight(float&) const;
    auto ClientToScreenScaledWidth(float&) const;
    auto OnDeviceReset();
    auto OnUIReset();
    auto PopScissor();
    auto PushScissor(_rect<float> const&, bool);
    auto ReadTextureInfo();
    auto RenderFont();
    UICore();
    auto get_current_kx();
    auto get_xml_name(char const*, char const*);
    auto is_widescreen();
    auto ns_aspect_suffix();
    auto pp_start();
    auto pp_stop();
    ~UICore();
};
