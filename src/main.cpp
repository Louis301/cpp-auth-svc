#include <iostream>
#include <format>
#include <thread>
#include <httplib.h> 

int main() 
{
	httplib::Server svr;

	svr.Get("/health", [](const auto&, auto& res) {
		res.set_content(R"({"status":"ok","version":"1.0.0"})", "application/json");
	});

	svr.Post("/auth/register", [](const auto& req, auto& res) {
		res.status = 501;
		res.set_content(R"({"error":"not implemented yet"})", "application/json");
	});

	std::cout << std::format("cpp-auth-svc listening on :8080\n");
	svr.listen("0.0.0.0", 8080);
	return 0;
}