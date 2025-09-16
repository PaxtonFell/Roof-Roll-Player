# Voice Only Roofing Role Play

A React Native web app built with Expo for practicing roofing sales calls through voice-only role play scenarios.

## Features

- **Voice-only role play** with difficulty levels (Laydown, Easy, Medium, Hard, Expert)
- **Real-time adherence tracking** with automatic hang-up below 75% adherence
- **Post-mortem analysis** showing missed script sections
- **Gamification** with XP, streaks, badges, and weekly leaderboards
- **Tutorial mode** with live script hints
- **Objection handling lab** for practicing common objections
- **Script editor** for customizing call flows and objection responses
- **Tone coaching** with actionable feedback

## Getting Started

### Prerequisites

- Node.js (v16 or later)
- npm or yarn
- Expo CLI

### Installation

#### Option 1: Using Install Scripts (Recommended)

**Windows:**
```cmd
install.bat
```

**macOS/Linux:**
```bash
chmod +x install.sh
./install.sh
```

**PowerShell (Windows):**
```powershell
.\install.ps1
```

#### Option 2: Manual Installation

1. Clone or download this project
2. Install dependencies:
   ```bash
   npm install
   ```

3. Start the development server:
   ```bash
   npm start
   ```

4. Open in web browser:
   ```bash
   npm run web
   ```

#### Option 3: No Installation Required

For quick testing without Node.js, simply open `index.html` in any web browser!

## Usage

### Practice Mode
- Select a difficulty level (starts with Laydown unlocked)
- Click "Start" to begin a role play session
- Use the "Dev typing" toggle to simulate voice input for testing
- Complete the call flow to earn XP and unlock higher levels

### Tutorial Mode
- Enable "Show hints" to see live script guidance
- Practice with guided assistance before attempting real scenarios

### Objection Lab
- Practice handling common objections like "We have a roofer" or "Send a report first"
- Get scored on your responses based on time windows and differentiation

### Script Editor
- Customize the decision tree and objection bank
- Validate your changes before publishing

## Development Notes

This is a scaffold implementation with voice pipeline stubs. The actual voice functionality (WebRTC, STT, TTS) would be implemented in Phase 1 of the backend development.

### Key Components

- **PracticePanel**: Main role play interface
- **ObjectionLab**: Objection handling practice
- **Editor**: Script customization
- **Leader**: Progress tracking and leaderboards
- **Docs**: Development documentation and testing guide

### Tech Stack

- React Native with Expo
- React Native Web for web compatibility
- Lucide React Native for icons
- Custom UI components built for React Native

## API Sketch

```
POST /session/start { level, script_id? } -> { session_id, voice_ws_url }
WS   /session/stream  // send audio chunks, receive persona audio
POST /session/score   -> { adherence, tone, pass, highlights, postmortem }
GET  /progress        -> { unlocked_levels, xp, streak, badges }
POST /script/publish  -> { version }
POST /objection/create -> { id }
```

## License

This project is for educational and training purposes.
