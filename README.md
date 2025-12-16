# NGO Monthly Reporting System

## Tech Stack
- Backend: Ruby on Rails (API mode)
- Frontend: React + Vite
- Database: PostgreSQL
- Background Jobs: ActiveJob
- CSV Processing: Ruby CSV

## Features
- Submit monthly NGO reports
- Bulk CSV upload with async processing
- Job status tracking with progress
- Admin dashboard with monthly aggregation
- Idempotent reports (NGO + month unique)

## Setup Instructions

### Backend
```bash
cd backend
bundle install
rails db:create db:migrate
rails s
