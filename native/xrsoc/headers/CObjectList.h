// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CObjectList {
public:
    CObjectList();
    auto Create(char const*);
    auto Destroy(IGameObject*);
    auto DumpStatistics(IGameFont&, IPerformanceAlert*);
    auto FindObjectByCLS_ID(unsigned long);
    auto FindObjectByName(char const*);
    auto FindObjectByName(shared_str);
    auto Load();
    auto SingleUpdate(IGameObject*);
    auto Unload();
    auto Update(bool);
    auto clear_crow_vec(std::__ndk1::vector<IGameObject*, xalloc<IGameObject*> >&);
    auto dump_all_objects();
    auto dump_list(std::__ndk1::vector<IGameObject*, xalloc<IGameObject*> >&, char const*);
    auto net_Export(NET_Packet*, unsigned int, unsigned int);
    auto net_Import(NET_Packet*);
    auto net_Register(IGameObject*);
    auto net_Unregister(IGameObject*);
    auto o_activate(IGameObject*);
    auto o_crow(IGameObject*);
    auto o_remove(std::__ndk1::vector<IGameObject*, xalloc<IGameObject*> >&, IGameObject*);
    auto o_sleep(IGameObject*);
    auto register_object_to_destroy(IGameObject*);
    auto relcase_register(fastdelegate::FastDelegate<void (IGameObject*)>, int*);
    auto relcase_unregister(int*);
    ~CObjectList();
};
