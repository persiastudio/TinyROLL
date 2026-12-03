// CleanUp é chamado em casos de crash/room change
// O close já foi feito no Destroy, mas chamamos novamente por segurança
// A DLL ignora close duplo pois verifica g_pReader == nullptr
tinyroll_cmd("close");
if surface_exists(tr_surface) { surface_free(tr_surface); }
if buffer_exists(tr_buffer)   { buffer_delete(tr_buffer); }