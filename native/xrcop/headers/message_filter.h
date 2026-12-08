// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class message_filter {
public:
    auto check_new_data(NET_Packet&);
    auto dbg_print_msg(NET_Packet&, message_filter::msg_type_subtype_t const&);
    auto dbg_set_message_log_file(char const (&) [8192]);
    auto filter(unsigned short const&, unsigned int const&, fastdelegate::FastDelegate<void (unsigned int, unsigned int, NET_Packet&)> const&);
    message_filter();
    auto remove_filter(unsigned short const&, unsigned int const&);
    ~message_filter();
};
