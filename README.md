# Studio Architect | Agentic AI

A Multi-Agent AI system for advanced hospitality design, utilizing CrewAI and Streamlit.

## Prerequisites
- [Docker Desktop](https://www.docker.com/products/docker-desktop/) installed and running.
- Valid API keys for Google Gemini and HuggingFace.

## Setup Instructions
1. Ensure your `.env` file in the project directory is filled out:
   ```env
   GOOGLE_API_KEY=your_gemini_api_key
   HUGGINGFACE_TOKEN=your_huggingface_token
   ```

## How to Run (For Demo)

**Step 1: Open Terminal**
Open PowerShell or Command Prompt and navigate to the project directory:
```powershell
cd C:\Users\hp\work\datagami-project\integrated-project
```

**Step 2: Build the Docker Image**
If you have made recent code changes, build the image first:
```powershell
docker build -t studio-architect .
```

**Step 3: Run the Container**
Start the application in the background:
```powershell
docker run -d --name studio-architect-app -p 8501:8501 --env-file .env studio-architect
```
*(If you get an error that the name is already in use, run `docker rm -f studio-architect-app` first).*

**Step 4: View the Application**
Open your web browser and go to: [http://localhost:8501](http://localhost:8501)

**Step 5: View the Agent Logs (Optional but impressive!)**
To show your mentor the AI agents thinking and collaborating in real-time in the terminal, run:
```powershell
docker logs -f studio-architect-app
```
*(Press **Ctrl + C** to exit the log view).*

---

### Stopping the Project
When your presentation is over, you can clean up by running:
```powershell
docker stop studio-architect-app
docker rm studio-architect-app
```