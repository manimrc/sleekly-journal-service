use sqlx::PgPool;
use std::sync::Arc;
use crate::domain::journal::{repository::JournalRepository, service::JournalService};

#[derive(Clone)]
pub struct AppState {
    pub db: PgPool,
    pub jwt_secret: String,
    pub journal_service: Arc<JournalService>,
}

impl AppState {
    pub fn new(db: PgPool) -> Self {
        let jwt_secret = std::env::var("JWT_SECRET")
            .unwrap_or_else(|_| "dev-secret-please-change-in-production".to_string());

        let journal_repo = JournalRepository::new(db.clone());
        let journal_service = Arc::new(JournalService::new(journal_repo));

        Self {
            db,
            jwt_secret,
            journal_service,
        }
    }
}
