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
│   ├── server.js
│   └── src/
│       ├── app.js
│       └── config/
│           └── database.js
├── frontend/
├── database/
│   ├── schema.sql
│   └── seed.sql
├── docs/
├── README.md
└── .gitignore

## Dependencies Used

### Production

- **express** — Minimal, unopinionated web framework for handling routing, middleware, and HTTP requests/responses. It's the de facto standard for Node.js APIs, with a huge ecosystem and simple learning curve.

- **cors** — Enables Cross-Origin Resource Sharing so the frontend (running on a different port/domain) can make requests to this API without being blocked by the browser's same-origin policy.

- **helmet** — Sets a collection of secure HTTP headers (e.g., disabling `X-Powered-By`, enforcing content security policies) to protect against common web vulnerabilities like clickjacking and MIME-sniffing attacks.

- **morgan** — HTTP request logger middleware. Useful for debugging and monitoring traffic during development and production.

- **dotenv** — Loads environment variables from a `.env` file into `process.env`, keeping secrets (DB credentials, API keys) out of source code.

- **pg** — PostgreSQL client for Node.js. Used to connect to and query the Postgres database.

- **bcrypt** — Hashes and salts passwords before storing them, so plaintext passwords are never persisted, and verifies passwords securely on login.

- **jsonwebtoken** — Creates and verifies JSON Web Tokens (JWTs) for stateless authentication, letting the server confirm a user's identity without maintaining server-side sessions.

- **multer** — Middleware for handling `multipart/form-data`, primarily used for file uploads (e.g., accepting PDF uploads from users).

- **pdf-parse** — Extracts text content from PDF files, allowing the application to read and process uploaded PDF documents programmatically.

- **joi** — Schema-based validation library used to validate and sanitize incoming request data (e.g., ensuring required fields are present and correctly typed) before it reaches business logic.

- **openai** — Official client for interacting with OpenAI's API, used to send prompts and receive AI-generated responses/completions.

- **express-rate-limit** — Limits the number of requests a client can make in a given time window, protecting the API from brute-force attacks and abuse.

- **winston** — A flexible, structured logging library for recording application events, errors, and diagnostics to files/console with configurable log levels.

- **sequelize** — ORM for PostgreSQL that lets models (User, Deck, Flashcard) be defined and queried in JavaScript instead of raw SQL, reducing boilerplate and protecting against SQL injection.

- **uuid** — Generates unique identifiers, used for entities like decks and flashcards instead of relying solely on auto-incrementing integer IDs.

- **compression** — Compresses HTTP response bodies (gzip), reducing payload size and improving API response times.

- **cookie-parser** — Parses cookies attached to incoming requests; used if JWTs are stored in httpOnly cookies for improved security against XSS attacks.

- **express-async-errors** — Automatically catches errors thrown inside `async` route handlers and forwards them to Express's error-handling middleware, removing the need for repetitive `try/catch` blocks.

### Development

- **nodemon** — Automatically restarts the server on file changes, speeding up the development feedback loop.

- **eslint** — Statically analyzes code to catch bugs and enforce a consistent coding style across the project.

- **prettier** — Automatically formats code to a consistent style, reducing formatting-related diffs and debates.

- **jest** — Testing framework used to write and run unit and integration tests, ensuring code correctness.

- **supertest** — Works alongside Jest to test HTTP endpoints directly (simulating requests to Express routes) without needing to spin up a real server.

- **cross-env** — Sets environment variables in npm scripts consistently across different operating systems (Windows, macOS, Linux).

- **husky** — Runs scripts automatically at git hook stages (e.g., before a commit), preventing broken or unlinted code from being committed.

- **lint-staged** — Works with husky to run linting/formatting only on staged files, keeping pre-commit checks fast.

## Database Design

**Relationships:** One user → many decks; one deck → many flashcards. Ownership is enforced at the API layer using `user_id` checks in middleware, not just at the UI level.

See `database/schema.sql` for the full schema and ![ER Diagram](database/er_diagram.png) for the entity-relationship diagram.

## Installation and Setup

### Prerequisites
- Node.js (v18+)
- PostgreSQL (or MySQL) installed and running
- An OpenAI API key

## API Overview

## Future Improvements

## Author

Newal E. Mohammed, https://github.com/newal-dev, reachable at newalelias71@gmail.com