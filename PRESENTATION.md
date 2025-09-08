# CI/CD Pipeline for Java Calculator App

- **Step 1:** Code in Git repository
- **Step 2:** Jenkins checks out code
- **Step 3:** Gradle builds and runs JUnit tests
- **Step 4:** Docker builds container image
- **Step 5:** Push image to DockerHub
- **Step 6:** (Optional) Deploy container
- **Step 7:** GitHub Webhook triggers Jenkins via ngrok

Demo Flow: Push code → GitHub → Webhook → Jenkins → Build/Test → Docker → Deploy
