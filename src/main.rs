mod models;
mod service;

use anyhow::{Context, Result};
use axum::{routing::get, Router};

#[tokio::main]
async fn main() -> Result<()> {
    dotenvy::dotenv().ok();
    let port = std::env::var("PORT").unwrap_or_else(|_| "3000".to_string());
    let addr = format!("0.0.0.0:{port}");

    let health_router = Router::new().route("/health", get(service::health_check));
    let listener = tokio::net::TcpListener::bind(&addr)
        .await
        .context(format!("failed to bind address {addr}"))?;

    println!("Server running on http://{addr}");

    axum::serve(listener, health_router)
        .await
        .context("Server encountered a fatal error")?;

    return Ok(())
}