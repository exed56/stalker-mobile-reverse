// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class RefIni {
public:
    auto Create(char const*, int);
    auto Destroy(RefIni*);
    auto EvaluateSection(shared_str, RefIni::EvaluationsContext&, char*);
    auto InsertIntoDATA(std::__ndk1::unordered_map<shared_str, std::__ndk1::vector<RefIni::Item, xalloc<RefIni::Item> >, RefHash, std::__ndk1::equal_to<shared_str>, std::__ndk1::allocator<std::__ndk1::pair<shared_str const, std::__ndk1::vector<RefIni::Item, xalloc<RefIni::Item> > > > >&);
    auto InvalidateCache(char const*);
    auto LTXLoad(IReader*, char const*, int, char*, int, fastdelegate::FastDelegate<bool (char const*)>);
    auto Load(IReader*, char const*, fastdelegate::FastDelegate<bool (char const*)>);
    auto MergeSections(std::__ndk1::vector<RefIni::Item, xalloc<RefIni::Item> > const&, std::__ndk1::vector<RefIni::Item, xalloc<RefIni::Item> > const&, std::__ndk1::unordered_set<shared_str, RefHash, std::__ndk1::equal_to<shared_str>, std::__ndk1::allocator<shared_str> >&, bool);
    RefIni(IReader*, char const*, fastdelegate::FastDelegate<bool (char const*)>);
    RefIni(char const*, int, int, int, unsigned int, fastdelegate::FastDelegate<bool (char const*)>);
    auto SortAndFilterSection(RefIni::Sect&);
    auto StashCurrentSection(RefIni::Sect*&, RefIni::Sect*&, char*);
    auto insert_item(RefIni::Sect*, RefIni::Item&);
    auto line_count(char const*) const;
    auto line_count(shared_str const&) const;
    auto line_exist(char const*, char const*) const;
    auto line_exist(shared_str const&, shared_str const&) const;
    auto loadFile(char const*, char const*, char const*, char*, int, fastdelegate::FastDelegate<bool (char const*)>);
    auto r_section(char const*) const;
    auto r_section(shared_str const&) const;
    auto r_string(char const*, char const*) const;
    auto save_as(char const*);
    auto section_count() const;
    auto section_exist(char const*) const;
    auto section_exist(shared_str const&) const;
    ~RefIni();
};
