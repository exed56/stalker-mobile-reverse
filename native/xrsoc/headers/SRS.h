// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class SRS {
public:
    auto AngleToPos(float, float*);
    auto EvaluateCircle(float const*);
    auto PosToAngle(float const*);
    auto R1Psi(float (*) [4], float (*) [4], float (*) [4]);
    auto R1R2Psi(float (*) [4], float (*) [4], float (*) [4], float (*) [4], float (*) [4], float (*) [4]);
    auto SetAimGoal(float const*, float const*, float);
    auto SetGoal(float const (*) [4], float&);
    auto SetGoalPos(float const*, float const (*) [4], float&);
    auto SolveAim(float, float (*) [4]);
    auto SolveR1(float const*, float (*) [4]);
    auto SolveR1(float, float (*) [4]);
    auto SolveR1R2(float const*, float (*) [4], float (*) [4]);
    auto SolveR1R2(float, float (*) [4], float (*) [4]);
    auto evaluate_circle(float, float*);
    auto init(float const (*) [4], float const (*) [4], float const*, float const*);
};
