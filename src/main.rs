use tiny_http::{Server, Response};
use std::env;

fn main() {
    let port = env::var("PORT").unwrap_or_else(|_| "8080".to_string());
    let addr = format!("0.0.0.0:{}", port);
    let server = Server::http(&addr).unwrap();
    println!("Server running on {}", addr);

    for request in server.incoming_requests() {
        let response = Response::from_string("Hello from Rust on Cloud Run!");
        let _ = request.respond(response);
    }
}