// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class UIStyleManager {
public:
    auto DefaultStyleIsSet() const;
    auto GetCurrentStyleId() const;
    auto GetCurrentStyleName() const;
    auto GetToken() const;
    auto Reset();
    auto SetStyle(char const*, bool);
    auto SetupStyle(unsigned int);
    UIStyleManager();
    auto script_register(lua_State*);
    ~UIStyleManager();
};
