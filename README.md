# Chat Application

A comprehensive chat application similar to WhatsApp and Telegram, built with Go backend and Next.js frontend.

## Features

### Core Chat Features
- ✅ Real-time messaging via WebSocket
- ✅ Text messages
- ✅ Image sharing
- ✅ Audio sharing
- ✅ Icon/emoji sharing
- ✅ Message deletion
- ✅ Anonymous messaging option

### User Management
- ✅ Phone number-based registration (WhatsApp-like)
- ✅ QR code generation for each user
- ✅ QR code scanning to add contacts
- ✅ Anonymous contact addition (without phone number)

### Group Features
- ✅ Group creation
- ✅ Group deletion
- ✅ Add/remove group members
- ✅ Group messaging

### Communication
- ✅ Video calling
- ✅ Voice calling
- ✅ Group calling

### Additional Features
- ✅ Location-based user discovery
- ✅ Proposal/offer system (users can send custom proposals)
- ✅ Contact management (add/delete contacts)
- ✅ Nearby users discovery

## Tech Stack

### Backend
- **Go 1.21+** - Main backend language
- **Gin** - HTTP web framework
- **MongoDB** - Primary database for chats, messages, users
- **Redis** - Caching and session management
- **PostgreSQL** - Relational data storage
- **WebSocket** - Real-time communication
- **JWT** - Authentication

### Frontend
- **Next.js 14** - React framework with App Router
- **TypeScript** - Type safety
- **Tailwind CSS** - Styling
- **WebSocket Client** - Real-time updates

## Project Structure

```
chat_cursor/
├── back-end/          # Go backend
│   ├── internal/
│   │   ├── config/    # Configuration
│   │   ├── database/  # Database connections
│   │   ├── handlers/  # HTTP handlers
│   │   ├── middleware/# Middleware
│   │   ├── models/    # Data models
│   │   ├── router/    # Route definitions
│   │   ├── utils/     # Utilities
│   │   └── websocket/ # WebSocket handling
│   └── main.go        # Entry point
│
└── front-end/         # Next.js frontend
    ├── app/           # Next.js app router pages
    ├── components/    # React components
    ├── contexts/      # React contexts
    └── lib/           # Utilities and API clients
```

## Setup Instructions

### Prerequisites
- Go 1.21 or higher
- Node.js 18+ and npm
- MongoDB
- Redis
- PostgreSQL

### Backend Setup

1. Navigate to backend directory:
```bash
cd back-end
```

2. Install Go dependencies:
```bash
go mod download
```

3. Copy environment file:
```bash
cp .env.example .env
```

4. Configure `.env` with your database credentials

5. Run the server:
```bash
go run main.go
```

Backend will run on `http://localhost:8080`

### Frontend Setup

1. Navigate to frontend directory:
```bash
cd front-end
```

2. Install dependencies:
```bash
npm install
```

3. Copy environment file:
```bash
cp .env.local.example .env.local
```

4. Configure `.env.local` with API URL

5. Run the development server:
```bash
npm run dev
```

Frontend will run on `http://localhost:3000`

## API Documentation

See `back-end/README.md` for detailed API endpoint documentation.

## Development

### Backend Development
- Main entry point: `back-end/main.go`
- Routes: `back-end/internal/router/router.go`
- Handlers: `back-end/internal/handlers/`
- Models: `back-end/internal/models/`

### Frontend Development
- Pages: `front-end/app/`
- Components: `front-end/components/`
- API client: `front-end/lib/api.ts`
- WebSocket client: `front-end/lib/websocket.ts`

## Environment Variables

### Backend (.env)
- `PORT` - Server port (default: 8080)
- `MONGODB_URI` - MongoDB connection string
- `REDIS_HOST` - Redis host
- `REDIS_PORT` - Redis port
- `POSTGRES_HOST` - PostgreSQL host
- `POSTGRES_USER` - PostgreSQL user
- `POSTGRES_PASSWORD` - PostgreSQL password
- `POSTGRES_DB` - PostgreSQL database name
- `JWT_SECRET` - JWT secret key

### Frontend (.env.local)
- `NEXT_PUBLIC_API_URL` - Backend API URL
- `NEXT_PUBLIC_WS_URL` - WebSocket URL

## Features Implementation Status

- ✅ User authentication with phone numbers
- ✅ QR code generation and scanning
- ✅ Real-time messaging
- ✅ File uploads (images, audio)
- ✅ Group chats
- ✅ Contact management
- ✅ Location-based features
- ✅ Proposal system
- ✅ Video/voice calling infrastructure
- ⚠️ WebRTC implementation (needs additional setup)

## Next Steps

1. Set up WebRTC servers (STUN/TURN) for video/voice calls
2. Implement file storage (S3 or similar) for production
3. Add push notifications
4. Implement message encryption
5. Add read receipts
6. Add typing indicators
7. Implement message search
8. Add media gallery

## License

This project is for educational purposes.




