# RayaForm AI

A modern AI-powered form builder web application that allows users to create professional forms by simply describing what they need.

## Features

- 🤖 AI-powered form generation from natural language prompts
- 🎨 Beautiful animated forms with modern design
- 📊 Lead collection and management dashboard
- 🔗 Easy sharing with unique links
- 📱 Fully responsive design
- ⚡ Built with React, TypeScript, and Tailwind CSS

## Tech Stack

- **React 18** with TypeScript
- **Vite** for fast development and building
- **Tailwind CSS** for styling
- **Framer Motion** for smooth animations
- **Supabase** for database and authentication
- **React Router** for navigation

## Getting Started

### Prerequisites

- Node.js 18+ and npm/yarn/pnpm

### Installation

1. Install dependencies:
```bash
npm install
```

2. Set up environment variables:
Create a `.env` file in the root directory:
```
VITE_SUPABASE_URL=your_supabase_url
VITE_SUPABASE_ANON_KEY=your_supabase_anon_key
```

3. Start the development server:
```bash
npm run dev
```

4. Open your browser and navigate to `http://localhost:5173`

## Project Structure

```
src/
  ├── components/     # Reusable components
  ├── pages/              # Page components
  ├── lib/                # Utilities and configurations
  ├── App.tsx             # Main app component with routing
  ├── main.tsx            # Entry point
  └── index.css           # Global styles
```

## Available Scripts

- `npm run dev` - Start development server
- `npm run build` - Build for production
- `npm run preview` - Preview production build
- `npm run lint` - Run ESLint

## License

MIT

