# TalentAlign (Uiii)

## Project Overview

**Project Name:** TalentALign
**Type:** Prototype Application
**Developer(s):** [Nurul Husna Binti Abdul Kadir, Afifah Amni Binti Mohd Sukri / PixelPaws]

###  Purpose

This project is a prototype developed to demonstrate the implementation of an application using API integration. The system allows users to upload resume, paste job descriptions, automatically analyze job descriptions and resumes, extracting required skills and identifying alignment between candidates and industry needs through a connected backend service.

###  Problem Statement

Many users face struggle to understand whether their skills match industry requirements. Job descriptions are often long, technical, and unclear, causing applicants (user) to:
   - Apply blindly without understanding required competencies
   - Miss critical skill gaps
   - Experience repeated rejection due to misalignment with employer expectations
   - Recruiters spend significant time manually reviewing resumes.
   - There is a lack of accessible AI-based resume evaluation tools for early-stage candidates.

Manual resume screening is:
- Time-consuming  
- Subjective  
- Inconsistent  

There is a need for an intelligent, automated system that:

- Analyzes resumes against job descriptions
- Identifies skill gaps
- Calculates compatibility percentage
- Provides structured, data-driven feedback

TalentAlign addresses this problem using AI-driven analysis.


###  Target Users

* Students / General users for job application / Engineers / Recruiters 
* Users who need to evaluate how well a resume matches a specific job description.

###  Key Features

-  PDF Resume Upload
- Job Description Input
- AI-Powered Resume–Job Matching
- Match Percentage Calculation
- Required Skills Extraction
- Missing Skills Detection
- AI-Generated Professional Summary
- Structured JSON Response Handling
- Web-based Interface (Flutter Web)


## Technical Architecture

### 1️ Presentation Layer
- Built using Flutter Web
- Handles:
  - Resume upload
  - PDF text extraction
  - User input validation
  - Result display

### 2️ Application Service Layer
- AIService (Dart)
- Manages:
  - API request construction
  - HTTP communication
  - JSON parsing
  - Response cleaning

### 3️ AI Processing Layer
- Google Gemini API (gemini-2.0-flash)
- Performs:
  - Natural Language Processing (NLP)
  - Skill extraction
  - Gap analysis
  - Match scoring
  - Summary generation


### System Architecture Diagram

┌──────────────────────────────┐
│ End User                     │
│ (Student / Recruiter / HR)   │
└───────────────┬──────────────┘
                ↓
┌──────────────────────────────┐
│ Flutter Web App              │
│ - UI Layer                   │
│ - PDF Upload                 │
│ - Form Validation            │
└───────────────┬──────────────┘
                ↓ (HTTP Request)
┌──────────────────────────────┐
│ AIService (Dart Layer)       │
│ - Builds Prompt              │
│ - Sends API Request          │
│ - Parses JSON                │
└───────────────┬──────────────┘
                ↓
┌──────────────────────────────┐
│ Google Gemini API            │
│ - NLP Processing             │
│ - Skill Matching             │
│ - Reasoning Engine           │
└───────────────┬──────────────┘
                ↓
┌──────────────────────────────┐
│ Structured JSON Response     │
│ Returned to Flutter UI       │
└──────────────────────────────┘

# Technologies Used

| Component            | Technology Used                                      |
|---------------------|------------------------------------------------------|
| Frontend            | Flutter Web                                          |
| Backend/API         | Google Gemini API (REST API)                         |
| Programming Language| Dart                                                 |
| AI Model            | gemini-2.0-flash (Google AI Studio)                  |
| Data Format         | JSON                                                 |
| PDF Processing      | Syncfusion Flutter PDF                               |
| Environment Config  | flutter_dotenv (.env file)                           |
| HTTP Communication  | http package (Dart)                                  |
| Storage             | No persistent storage (Client-side processing only)  |
| Version Control     | Git & GitHub                                         |
| Development Tool    | Visual Studio Code / Android Studio                  |

# Project Structure

lib/
├── pages/
│ └── home_page.dart
├── services/
│ └── ai_service.dart
└── main.dart

# Implementation Details

### 1 Frontend Development

# Implementation Details

## 1️ Frontend Development

The frontend interface was developed using **Flutter Web** to provide a responsive, browser-based, and user-friendly experience.

The UI is responsible for handling user interaction, PDF uploads, job description input, and displaying AI-generated results.

### Main Screens

- **Home Screen**
  - Application introduction
  - Navigation and instructions

- **Upload / Input Screen**
  - Resume PDF upload
  - Job description text input
  - Analyze button trigger

- **Result / Display Screen**
  - Match percentage
  - Extracted skills
  - Missing skills
  - AI-generated professional summary

### Key Functionalities

- PDF text extraction using Syncfusion Flutter PDF
- Form validation before submission
- API request triggering via AIService
- Structured JSON response parsing
- Dynamic UI updates using asynchronous programming (`async/await`)

## 2️ API Integration

The application integrates directly with **Google Gemini API (gemini-2.0-flash)** using RESTful HTTP requests.

There is no traditional backend server. The Flutter Web application communicates directly with the AI API.

### API Method Used

- `POST` → Send resume text and job description for AI processing

### Data Flow

1. User uploads resume (PDF).
2. Resume text is extracted in Flutter.
3. User enters job description.
4. AIService constructs a structured prompt.
5. HTTP `POST` request is sent to Gemini API endpoint.
6. Gemini processes the input using NLP and reasoning.
7. Structured JSON response is returned.
8. Response is cleaned, parsed, and displayed in the UI.

### Example Request Structure (Simplified)

```json
{
  "contents": [
    {
      "parts": [
        {
          "text": "Analyze this resume and job description..."
        }
      ]
    }
  ]
}
```

## Challenges Faced

| Challenge                           | Description                             | Solution                                             |
| ---------------------------------   | -----------------------------------     | ---------------------------------------------------- |
| API connection errors               | Incorrect endpoint or URI issues        | Verified API routes and corrected configuration      |
| Asynchronous data loading           | UI updated before response received     | Implemented async/await handling                     |
| Permission issues                   | File access denied on device            | Added runtime permissions                            |
| Debugging API responses             | Unexpected JSON format                  | Added response logging and validation                |
| PDF text extraction inconsistencies | Formatting issues from resume PDFs      | Cleaned and normalized extracted text                |
| API Rate Limit /                    | Free-tier Gemini API quota was exceeded,| Monitored usage in Google AI Studio, reduced request |
|   Quota Error (429)                 | resulting in `RESOURCE_EXHAUSTED` error | frequency, and implemented error handling with user  |     
|                                     |                                         | notification (late redemption of token)              |

## Future Roadmap

Planned improvements for future development:
*  User authentication system
*  Cloud database integration
*  Improved UI/UX design
*  Performance optimization
*  Offline mode support
*  Deployment to production environment

## Prototype Screenshots

### Home Screen
![home screen](home_page_ss.png)

### Upload Screen
![upload screen](upload_ss.png)

### Result Screen
![result screen](result_ss.png)

## How to Run the Project

### Prerequisites

- Flutter SDK (latest stable version)
- Chrome browser
- Internet connection
- Google Gemini API key

### Installation

git clone https://github.com/your-username/project-name.git
talentalign
flutter pub get

### Environment Configuration

Create a .env file in the project root:
GEMINI_API_KEY=YOUR_API_KEY_HERE

### Run Application
at the terminal:
```bash
flutter pub get
flutter run
```

## Project Status

* Prototype Completed
* Under Further Development

## Author

Name: Nurul Husna Binti Abdul Kadir
Program: Bachelor of Electrical & Electronic Engineering
Institution: International Islamic University Malaysia (IIUM)

## License

This project is developed for educational and prototype demonstration purposes.

