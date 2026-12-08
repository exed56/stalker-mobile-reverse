// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CCF_Shape {
public:
    CCF_Shape(IGameObject*);
    auto ComputeBounds();
    auto Contact(IGameObject*);
    auto _RayQuery(collide::ray_defs const&, collide::rq_results&);
    auto add_box(Fmatrix&);
    auto add_sphere(Fsphere&);
};
