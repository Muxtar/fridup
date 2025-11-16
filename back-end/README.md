# Chat Backend

Backend API for the chat application built with Go.

## Features

- User authentication with phone numbers
- QR code generation for contact sharing
- Real-time messaging via WebSocket
- File uploads (images, audio, icons)
- Group chats
- Video/voice calling
- Location-based user discovery
- Proposal/offer system
- Contact management

## Tech Stack

- Go 1.21+
- Gin (HTTP framework)
- MongoDB (primary database)
- Redis (caching)
- PostgreSQL (relational data)
- WebSocket (real-time communication)

## Setup

1. Install dependencies:
```bash
go mod download
```

2. Copy `.env.example` to `.env` and configure:
```bash
cp .env.example .env
```

3. Make sure MongoDB, Redis, and PostgreSQL are running

4. Run the server:
```bash
go run main.go
```

The server will start on port 8080 by default.

## API Endpoints

### Authentication
- `POST /api/v1/auth/register` - Register new user
- `POST /api/v1/auth/login` - Login
- `GET /api/v1/auth/qr/:user_id` - Get user QR code

### Users
- `GET /api/v1/users/me` - Get current user
- `PUT /api/v1/users/me` - Update user
- `PUT /api/v1/users/location` - Update location
- `GET /api/v1/users/nearby` - Get nearby users

### Contacts
- `GET /api/v1/contacts` - Get contacts
- `POST /api/v1/contacts/scan` - Scan QR code to add contact
- `DELETE /api/v1/contacts/:contact_id` - Delete contact

### Chats
- `GET /api/v1/chats` - Get all chats
- `POST /api/v1/chats` - Create chat
- `GET /api/v1/chats/:chat_id` - Get chat
- `GET /api/v1/chats/:chat_id/messages` - Get messages
- `POST /api/v1/chats/:chat_id/messages` - Send message
- `DELETE /api/v1/chats/messages/:message_id` - Delete message

### Groups
- `POST /api/v1/groups` - Create group
- `GET /api/v1/groups` - Get groups
- `GET /api/v1/groups/:group_id` - Get group
- `PUT /api/v1/groups/:group_id` - Update group
- `DELETE /api/v1/groups/:group_id` - Delete group
- `POST /api/v1/groups/:group_id/members` - Add member
- `DELETE /api/v1/groups/:group_id/members/:member_id` - Remove member

### Proposals
- `POST /api/v1/proposals` - Create proposal
- `GET /api/v1/proposals` - Get proposals
- `PUT /api/v1/proposals/:proposal_id/accept` - Accept proposal
- `PUT /api/v1/proposals/:proposal_id/reject` - Reject proposal

### Calls
- `POST /api/v1/calls` - Initiate call
- `POST /api/v1/calls/:call_id/answer` - Answer call
- `POST /api/v1/calls/:call_id/end` - End call

### Files
- `POST /api/v1/files/upload` - Upload file
- `GET /api/v1/files/:filename` - Get file

### WebSocket
- `GET /ws?token=<token>` - WebSocket connection




