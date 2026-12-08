// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CObjectSpace {
public:
    auto BoxQuery(_vector3<float> const&, _vector3<float> const&, _vector3<float> const&, _vector3<float> const&, std::__ndk1::vector<_vector3<float>, xalloc<_vector3<float> > >*);
    CObjectSpace(ISpatial_DB*);
    auto Create(_vector3<float>*, CDB::TRI*, hdrCFORM const&, void (*)(_vector3<float>*, unsigned int, CDB::TRI*, unsigned int, void*), void (*)(IWriter&), bool (*)(IReader&), void (*)(CDB::TRI*, unsigned int, std::__ndk1::map<unsigned short, shared_str, std::__ndk1::less<unsigned short>, xalloc<std::__ndk1::pair<unsigned short const, shared_str> > >&), IReader*);
    auto DumpStatistics(IGameFont&, IPerformanceAlert*);
    auto GetNearest(std::__ndk1::vector<IGameObject*, xalloc<IGameObject*> >&, ICollisionForm*, float);
    auto GetNearest(std::__ndk1::vector<IGameObject*, xalloc<IGameObject*> >&, _vector3<float> const&, float, IGameObject*);
    auto GetNearest(std::__ndk1::vector<ISpatial*, xalloc<ISpatial*> >&, std::__ndk1::vector<IGameObject*, xalloc<IGameObject*> >&, _vector3<float> const&, float, IGameObject*);
    auto Load(IReader*, void (*)(_vector3<float>*, unsigned int, CDB::TRI*, unsigned int, void*), void (*)(IWriter&), bool (*)(IReader&), void (*)(CDB::TRI*, unsigned int, std::__ndk1::map<unsigned short, shared_str, std::__ndk1::less<unsigned short>, xalloc<std::__ndk1::pair<unsigned short const, shared_str> > >&));
    auto Load(char const*, char const*, void (*)(_vector3<float>*, unsigned int, CDB::TRI*, unsigned int, void*), void (*)(IWriter&), bool (*)(IReader&), void (*)(CDB::TRI*, unsigned int, std::__ndk1::map<unsigned short, shared_str, std::__ndk1::less<unsigned short>, xalloc<std::__ndk1::pair<unsigned short const, shared_str> > >&));
    auto Load(void (*)(_vector3<float>*, unsigned int, CDB::TRI*, unsigned int, void*), void (*)(IWriter&), bool (*)(IReader&), void (*)(CDB::TRI*, unsigned int, std::__ndk1::map<unsigned short, shared_str, std::__ndk1::less<unsigned short>, xalloc<std::__ndk1::pair<unsigned short const, shared_str> > >&));
    auto RayPick(_vector3<float> const&, _vector3<float> const&, float, collide::rq_target, collide::rq_result&, IGameObject*);
    auto RayQuery(collide::rq_results&, ICollisionForm*, collide::ray_defs const&);
    auto RayQuery(collide::rq_results&, collide::ray_defs const&, bool (*)(collide::rq_result&, void*), void*, bool (*)(collide::ray_defs const&, IGameObject*, void*), IGameObject*);
    auto RayTest(_vector3<float> const&, _vector3<float> const&, float, collide::rq_target, collide::ray_cache*, IGameObject*);
    auto _RayPick(_vector3<float> const&, _vector3<float> const&, float, collide::rq_target, collide::rq_result&, IGameObject*);
    auto _RayQuery(collide::rq_results&, collide::ray_defs const&, bool (*)(collide::rq_result&, void*), void*, bool (*)(collide::ray_defs const&, IGameObject*, void*), IGameObject*);
    auto _RayQuery2(collide::rq_results&, collide::ray_defs const&, bool (*)(collide::rq_result&, void*), void*, bool (*)(collide::ray_defs const&, IGameObject*, void*), IGameObject*);
    auto _RayQuery3(collide::rq_results&, collide::ray_defs const&, bool (*)(collide::rq_result&, void*), void*, bool (*)(collide::ray_defs const&, IGameObject*, void*), IGameObject*);
    auto _RayTest(_vector3<float> const&, _vector3<float> const&, float, collide::rq_target, collide::ray_cache*, IGameObject*);
    ~CObjectSpace();
};
