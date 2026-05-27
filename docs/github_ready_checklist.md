# GitHub Ready Checklist

Repository is prepared for GitHub with:

```text
README.md with project summary, report URL, screenshots, and workflow notes
docs/screenshots/ with final full-screen Power BI report screenshots
dax/measures.md with semantic measure definitions
notebooks/ and sql/ with Fabric transformation and validation assets
powerbi/ with the thin PBIX and PBIP/PBIR project files
.gitignore for local Power BI cache files, OS files, notebook checkpoints, and generated backups
```

Suggested first push:

```powershell
git init -b main
git add .
git commit -m "Build Fabric Power BI churn analytics portfolio"
git remote add origin <your-github-repo-url>
git push -u origin main
```

Before publishing publicly, confirm that no private credentials, tenant secrets, or personal tokens are present in the repository.
