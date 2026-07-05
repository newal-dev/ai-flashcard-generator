# AI Flashcard Generator

An AI-powered web application that turns study material into flashcards automatically, helping students learn and revise faster.

 ---

## Project Description

AI Flashcard Generator is a full-stack web application that allows users to upload notes, textbook excerpts, or raw text and automatically generate study flashcards using an AI language model. Users can organize flashcards into decks, edit and review them, and track their study progress. The app includes authentication and authorization so that each user can only manage their own decks and flashcards. Optional admin role for moderation.

## Problem Statement

Creating flashcards manually is repetitive and time-consuming, especially for large volumes of study material. Students often skip flashcard creation altogether, which hurts retention and exam preparation. This project solves that problem by using AI to automatically extract key concepts, questions, and answers from study material, cutting flashcard creation time from hours to minutes while keeping content editable and personalized.

## Features

- **AI-generated flashcards** — paste text or upload a document and get flashcards (question/answer pairs) generated automatically.
- **Deck management** — create, edit, delete, and organize flashcards into decks/topics.
- **User authentication** — secure signup/login using JWT-based authentication.
- **Authorization & ownership control** — users can only view, edit, or delete decks and flashcards they own; an `admin` role can manage all content.
- **Manual editing** — review and edit AI-generated flashcards before saving.

## Technology Stack

| Layer | Technology |
|---|---|
| Frontend | React (Vite), Tailwind CSS |
| Backend | Node.js, Express.js |
| Database | PostgreSQL (or MySQL) |
| Authentication | JWT, bcrypt for password hashing |
| AI Integration | OpenAI API (GPT model) for flashcard generation |
| File Handling | Multer (uploads), pdf-parse (text extraction) |
| Dev Tools | ESLint, Prettier, dotenv |
| Deployment (optional) | Docker, Docker Compose |

## Project Structure

ai-flashcard-generator/
├── backend/
├── frontend/
├── database/
├── docs/
├── README.md
└── .gitignore

## Database Design

**Relationships:** One user → many decks; one deck → many flashcards. Ownership is enforced at the API layer using `user_id` checks in middleware, not just at the UI level.

See `database/schema.sql` for the full schema and `database/er_diagram.png` for the entity-relationship diagram.

## Installation and Setup

### Prerequisites
- Node.js (v18+)
- PostgreSQL (or MySQL) installed and running
- An OpenAI API key

## API Overview

## Future Improvements

## Author

Newal E. Mohammed, https://github.com/newal-dev, reachable at newaelias71@gmail.com