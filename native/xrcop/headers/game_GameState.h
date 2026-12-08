// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class game_GameState {
public:
    auto GetEnvironmentGameTime();
    auto GetEnvironmentGameTimeFactor();
    auto GetGameTime();
    auto GetGameTimeFactor();
    auto GetStartGameTime();
    auto SetEnvironmentGameTimeFactor(float);
    auto SetEnvironmentGameTimeFactor(unsigned long, float);
    auto SetGameTimeFactor(float);
    auto SetGameTimeFactor(unsigned long, float);
    game_GameState();
    auto getCLASS_ID(char const*, bool);
    auto script_register(lua_State*);
    auto switch_Phase(unsigned int);
};
