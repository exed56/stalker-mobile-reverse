// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIFrameWindow {
public:
    CUIFrameWindow(char const*);
    auto Draw();
    auto DrawElements();
    auto GetTitleText(bool);
    auto InitTexture(char const*, bool);
    auto InitTextureEx(char const*, char const*, bool);
    auto SetWndSize(_vector2<float> const&);
    auto draw_parts(_rect<float> const&, int, _vector2<float> const&, bool, bool, bool);
    auto draw_tile_line(_rect<float>, int, bool, _vector2<float> const&);
    auto draw_tile_rect(_rect<float>, int, _vector2<float> const&);
    auto fit_separate_parts();
    auto get_points(_rect<float> const&, int, _vector2<float>&, _vector2<float>&, _vector2<float>&, _vector2<float>&);
    auto script_register(lua_State*);
};
