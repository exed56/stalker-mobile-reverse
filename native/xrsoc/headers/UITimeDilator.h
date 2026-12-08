// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class UITimeDilator {
public:
    auto GetModeEnability(UITimeDilator::UIMode) const;
    auto GetUiTimeFactor() const;
    auto SetCurrentMode(UITimeDilator::UIMode);
    auto SetModeEnability(UITimeDilator::UIMode, bool);
    auto SetUiTimeFactor(float);
    auto startTimeDilation();
    auto stopTimeDilation();
};
