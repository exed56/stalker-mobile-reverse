// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CScriptIniFile {
public:
    CScriptIniFile(IReader*, char const*);
    CScriptIniFile(char const*, bool);
    CScriptIniFile(char const*, char const*, int, int, int);
    CScriptIniFile(char const*, int, int, int);
    auto line_count(char const*);
    auto r_bool_safe(char const*, char const*) const;
    auto r_clsid(char const*, char const*);
    auto r_float(char const*, char const*);
    auto r_fvector3(char const*, char const*);
    auto r_s32(char const*, char const*);
    auto r_string(char const*, char const*);
    auto r_token(char const*, char const*, CScriptTokenList const&);
    auto r_u32(char const*, char const*);
    auto remove_line(char const*, char const*);
    auto save_as(char const*);
    auto script_line_exist(char const*, char const*) const;
    auto script_register(lua_State*);
    auto update(char const*, char const*);
    auto w_bool(char const*, char const*, bool, char const*);
    auto w_color(char const*, char const*, unsigned int, char const*);
    auto w_fcolor(char const*, char const*, Fcolor const&, char const*);
    auto w_float(char const*, char const*, float, char const*);
    auto w_fvector2(char const*, char const*, _vector2<float> const&, char const*);
    auto w_fvector3(char const*, char const*, _vector3<float> const&, char const*);
    auto w_fvector4(char const*, char const*, _vector4<float> const&, char const*);
    auto w_s16(char const*, char const*, short, char const*);
    auto w_s32(char const*, char const*, int, char const*);
    auto w_s64(char const*, char const*, long, char const*);
    auto w_s8(char const*, char const*, signed char, char const*);
    auto w_string(char const*, char const*, char const*, char const*);
    auto w_u16(char const*, char const*, unsigned short, char const*);
    auto w_u32(char const*, char const*, unsigned int, char const*);
    auto w_u64(char const*, char const*, unsigned long, char const*);
    auto w_u8(char const*, char const*, unsigned char, char const*);
};
