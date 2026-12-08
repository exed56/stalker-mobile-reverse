// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CDetailPathManager {
public:
    CDetailPathManager(CRestrictedObject*);
    auto add_patrol_point();
    auto assign_angle(float&, float, float, bool, CDetailPathManager::EDirectionType, bool) const;
    auto build_circle_trajectory(CDetailPathManager::STrajectoryPoint const&, std::__ndk1::vector<DetailPathManager::STravelPathPoint, xalloc<DetailPathManager::STravelPathPoint> >*, unsigned int*, unsigned int);
    auto build_line_trajectory(CDetailPathManager::STrajectoryPoint const&, CDetailPathManager::STrajectoryPoint const&, unsigned int, std::__ndk1::vector<DetailPathManager::STravelPathPoint, xalloc<DetailPathManager::STravelPathPoint> >*, unsigned int);
    auto build_path(std::__ndk1::vector<unsigned int, xalloc<unsigned int> > const&, unsigned int);
    auto build_path_via_key_points(CDetailPathManager::STrajectoryPoint&, CDetailPathManager::STrajectoryPoint&, std::__ndk1::vector<CDetailPathManager::STravelParamsIndex, xalloc<CDetailPathManager::STravelParamsIndex> >&, unsigned int, unsigned int);
    auto build_smooth_path(std::__ndk1::vector<unsigned int, xalloc<unsigned int> > const&, unsigned int);
    auto build_trajectory(CDetailPathManager::STrajectoryPoint const&, CDetailPathManager::STrajectoryPoint const&, std::__ndk1::vector<DetailPathManager::STravelPathPoint, xalloc<DetailPathManager::STravelPathPoint> >*, unsigned int, unsigned int, unsigned int);
    auto build_trajectory(CDetailPathManager::STrajectoryPoint&, CDetailPathManager::STrajectoryPoint&, CDetailPathManager::SCirclePoint const (*) [2], unsigned int, std::__ndk1::vector<DetailPathManager::STravelPathPoint, xalloc<DetailPathManager::STravelPathPoint> >*, float&, unsigned int, unsigned int, unsigned int);
    auto compute_circles(CDetailPathManager::STrajectoryPoint&, CDetailPathManager::SCirclePoint*);
    auto compute_path(CDetailPathManager::STrajectoryPoint&, CDetailPathManager::STrajectoryPoint&, std::__ndk1::vector<DetailPathManager::STravelPathPoint, xalloc<DetailPathManager::STravelPathPoint> >*, std::__ndk1::vector<CDetailPathManager::STravelParamsIndex, xalloc<CDetailPathManager::STravelParamsIndex> > const&, std::__ndk1::vector<CDetailPathManager::STravelParamsIndex, xalloc<CDetailPathManager::STravelParamsIndex> > const&, unsigned int, unsigned int);
    auto compute_tangent(CDetailPathManager::STrajectoryPoint const&, CDetailPathManager::SCirclePoint const&, CDetailPathManager::STrajectoryPoint const&, CDetailPathManager::SCirclePoint const&, CDetailPathManager::SCirclePoint*, CDetailPathManager::EDirectionType);
    auto compute_trajectory(CDetailPathManager::STrajectoryPoint&, CDetailPathManager::STrajectoryPoint&, std::__ndk1::vector<DetailPathManager::STravelPathPoint, xalloc<DetailPathManager::STravelPathPoint> >*, float&, unsigned int, unsigned int, unsigned int, CDetailPathManager::EDirectionType);
    auto direction() const;
    auto fill_key_points(std::__ndk1::vector<unsigned int, xalloc<unsigned int> > const&, unsigned int, CDetailPathManager::STrajectoryPoint&, CDetailPathManager::STrajectoryPoint&);
    auto init_build(std::__ndk1::vector<unsigned int, xalloc<unsigned int> > const&, unsigned int, CDetailPathManager::STrajectoryPoint&, CDetailPathManager::STrajectoryPoint&, unsigned int&, unsigned int&);
    auto location_on_path(CGameObject const*, float, _vector3<float>&) const;
    auto on_travel_point_change(unsigned int const&);
    auto postprocess_key_points(std::__ndk1::vector<unsigned int, xalloc<unsigned int> > const&, unsigned int, CDetailPathManager::STrajectoryPoint&, CDetailPathManager::STrajectoryPoint&, std::__ndk1::vector<CDetailPathManager::STravelParamsIndex, xalloc<CDetailPathManager::STravelParamsIndex> >&, unsigned int, unsigned int);
    auto reinit();
    auto try_get_direction(_vector3<float>&) const;
    auto update_distance_to_target();
    auto valid() const;
    auto valid(_vector3<float> const&) const;
    auto validate_vertex_position(CDetailPathManager::STrajectoryPoint&) const;
    ~CDetailPathManager();
};
