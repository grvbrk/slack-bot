use crate::models::HealthResponse;
use axum::Json;


pub async fn health_check() -> Json<HealthResponse> {
    return Json(HealthResponse {
      status: "ok"
    });
}