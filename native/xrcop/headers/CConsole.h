// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CConsole {
public:
    auto AddCommand(IConsole_Command*);
    auto Begin_tips();
    CConsole();
    auto Destroy();
    auto End_tips();
    auto Execute(char const*);
    auto ExecuteCommand(char const*, bool);
    auto ExecuteScript(char const*);
    auto GetBool(char const*) const;
    auto GetCommand(char const*) const;
    auto GetFVector(char const*) const;
    auto GetFVectorPtr(char const*) const;
    auto GetFloat(char const*, float&, float&) const;
    auto GetInteger(char const*, int&, int&) const;
    auto GetString(char const*) const;
    auto GetToken(char const*) const;
    auto GetXRToken(char const*) const;
    auto Hide();
    auto IR_OnKeyboardHold(int);
    auto IR_OnKeyboardPress(int);
    auto IR_OnKeyboardRelease(int);
    auto IR_OnTextInput(char const*);
    auto Initialize();
    auto InputCallback(ImGuiInputTextCallbackData*);
    auto Next_cmd();
    auto Next_tip();
    auto OnEvent(CEvent*, unsigned long, unsigned long);
    auto OnFrame();
    auto PageDown_tips();
    auto PageUp_tips();
    auto Prev_cmd();
    auto Prev_tip();
    auto RemoveCommand(IConsole_Command*);
    auto SelectCommand();
    auto Show();
    auto add_cmd_history(shared_str const&);
    auto add_internal_cmds(char const*, std::__ndk1::vector<CConsole::TipString, xalloc<CConsole::TipString> >&);
    auto add_next_cmds(char const*, std::__ndk1::vector<CConsole::TipString, xalloc<CConsole::TipString> >&);
    auto check_next_selected_tip();
    auto check_prev_selected_tip();
    auto find_next_cmd(char const*, shared_str&);
    auto get_mark_color(CConsole::Console_mark);
    auto is_mark(CConsole::Console_mark);
    auto next_cmd_history_idx();
    auto next_selected_tip();
    auto prev_cmd_history_idx();
    auto prev_selected_tip();
    auto reset_cmd_history_idx();
    auto reset_selected_tip();
    auto script_register(lua_State*);
    auto select_for_filter(char const*, std::__ndk1::vector<shared_str, xalloc<shared_str> > const&, std::__ndk1::vector<CConsole::TipString, xalloc<CConsole::TipString> >&);
    auto update_tips();
    ~CConsole();
};
