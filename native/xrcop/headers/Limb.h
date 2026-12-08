// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class Limb {
public:
    auto Debug(char*, char*);
    auto ForwardKinematics(float*, float (*) [4]);
    auto GetJointIntervals(float (*) [4], AngleIntList*, AngleIntList*);
    auto InLimits(float const*) const;
    auto KneeAngle(float const*, float const*);
    auto PosToAngle(float const*);
    auto SetGoal(float const (*) [4], int);
    auto SetGoalPos(float const*, float const (*) [4], int);
    auto Solve(float*, float*, float*);
    auto SolveAim(float*, float);
    auto SolveByAngle(float, float*, float*, float*);
    auto SolveByPos(float const*, float*, float*, float*);
    auto check_r_joint(float&);
    auto extract_s1(float const (*) [4], float*);
    auto extract_s1_family(float const (*) [4], int, float*);
    auto extract_s1s2(float const (*) [4], float const (*) [4], float*, float*);
    auto extract_s1s2_family(float const (*) [4], float const (*) [4], int, int, float*, float*);
    auto get_R1R2psi(AngleIntList*);
    auto get_R1psi(AngleIntList*);
    auto init(float const (*) [4], float const (*) [4], int, int, float const*, float const*, float const*, float const*);
    auto set_goal(float const (*) [4]);
    auto set_goal_pos(float const*, float const (*) [4]);
    auto solve_aux(float, float*);
    auto solve_aux_family(int, float, float*);
    auto solve_pos_aux(float, float*);
    auto solve_pos_aux_family(int, float, float*);
    auto try_closeby_singularity(int, float&, float*);
    auto try_singularities(int, float&, float*);
    auto try_swivel_angle(int, float, float*);
};
