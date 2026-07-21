# 📧 AI Email Reply Generator

An AI-powered full-stack application that automatically generates contextual email replies using **Google Gemini AI**. The project combines a **Spring Boot REST API**, a **React.js web application**, and a **Chrome Extension** that integrates directly with Gmail, allowing users to generate professional and personalized email responses in seconds.

---

## 🚀 Features

- 🤖 AI-powered contextual email reply generation using **Google Gemini API**
- 🎯 Multiple response tones (Professional, Casual, Friendly, Formal, etc.)
- 🌐 React-based web application for email drafting
- 📧 Chrome Extension with seamless Gmail integration
- ⚡ Real-time AI-generated responses
- 📋 One-click copy-to-clipboard functionality
- 🔗 RESTful backend built with Spring Boot
- 📱 Responsive and user-friendly interface

---

## 🛠 Tech Stack

### Frontend
- React.js
- Vite
- JavaScript
- CSS

### Backend
- Java
- Spring Boot
- Spring Web
- WebClient
- Lombok

### AI
- Google Gemini API

### Browser Extension
- Chrome Extension API
- JavaScript
- HTML
- CSS

---

## 🏗️ System Architecture

```
                Gmail / Web Application
                         │
                         ▼
        React UI / Chrome Extension
                         │
                   REST API Request
                         │
                         ▼
              Spring Boot Backend
                         │
                         ▼
               Google Gemini API
                         │
                         ▼
             AI Generated Email Reply
```

---

## ✨ How It Works

1. Enter or select the email content.
2. Choose the desired reply tone.
3. The request is sent to the Spring Boot backend.
4. The backend communicates with the Google Gemini API.
5. Gemini generates a contextual reply.
6. The generated response is displayed instantly and can be copied or inserted directly into Gmail through the Chrome Extension.

---

## ⚙️ Installation

### 1. Clone the Repository

```bash
git clone https://github.com/your-username/ai-email-reply-generator.git
cd ai-email-reply-generator
```

### 2. Backend Setup

```bash
cd Backend
```

Configure your `application.properties`:

```properties
gemini.api.key=YOUR_GEMINI_API_KEY
```

Run the application:

```bash
./mvnw spring-boot:run
```

The backend will run on:

```
http://localhost:8080
```

---

### 3. Frontend Setup

```bash
cd Frontend
npm install
npm run dev
```

The frontend will run on:

```
http://localhost:5173
```

---

### 4. Chrome Extension Setup

1. Open Chrome.
2. Navigate to:

```
chrome://extensions
```

3. Enable **Developer Mode**.
4. Click **Load unpacked**.
5. Select the Chrome Extension folder.

The extension is now ready to use inside Gmail.

---

## 📌 API Endpoint

### Generate Email Reply

**POST**

```
POST /api/email/generate
```

### Request

```json
{
  "emailContent": "Can we schedule a meeting tomorrow?",
  "tone": "Professional"
}
```

### Response

```json
{
  "reply": "Thank you for reaching out. I'd be happy to schedule a meeting tomorrow. Please let me know a convenient time."
}
```

---

## 🎯 Key Highlights

- Integrated **Google Gemini AI** for intelligent, context-aware email generation.
- Developed a **Spring Boot REST API** using **WebClient** for efficient AI communication.
- Built a responsive **React.js** frontend with customizable reply tones.
- Created a **Chrome Extension** that injects an **AI Reply** button directly into Gmail for a seamless user experience.
- Enabled users to generate and insert professional email replies without leaving the Gmail interface.

---

## 🔮 Future Enhancements

- Email summarization
- Multi-language reply generation
- Custom AI prompts
- Conversation history
- Outlook integration
- User authentication
- Saved reply templates

---

## 👨‍💻 Author

**Anurag Kumar**

- Full Stack Developer
- Java & Spring Boot Developer
- AI & Machine Learning Enthusiast

---
