pub mod health;

use axum::Router;
use crate::state::AppState;

pub fn api_router() -> Router<AppState> {
    Router::new()
        .nest("/journal", crate::domain::journal::routes::router())
        .nest("/health", health::router())
}
