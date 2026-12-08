// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class server_info_uploader {
public:
    auto execute_complete_cb();
    server_info_uploader(file_transfer::server_site*);
    auto start_upload_info(IReader const*, IReader const*, ClientID const&, fastdelegate::FastDelegate<void (ClientID const&)> const&);
    auto terminate_upload();
    auto upload_server_info_callback(file_transfer::sending_status_t, unsigned int, unsigned int);
    ~server_info_uploader();
};
