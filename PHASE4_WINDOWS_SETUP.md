# Phase 4 — Windows installation and first test

This guide adds Phase 4 to your existing URIA checkout without replacing your existing project or local database.

## 1. Get the Phase 4 branch

Open Command Prompt in the folder where you keep `Universal-Research-Assistant`:

```bat
git status
git fetch origin
git checkout phase-4-academic-applications
git pull origin phase-4-academic-applications
```

If you have uncommitted changes, do not discard them. Save or commit them before switching branches. If the branch is not present locally, the checkout command above creates a local tracking branch when Git is configured normally.

## 2. Check Python

Phase 4 uses the same project requirements as the existing URIA. Use **Python 3.11 (64-bit)** for a fresh Windows environment. The existing requirements include Rasterio, which can be difficult to install in older Python environments.

Check:

```bat
py -3.11 --version
```

If that command is not recognised, install Python 3.11 64-bit from https://www.python.org/downloads/ and enable the Python launcher during installation.

## 3. Create and activate a virtual environment

From the project folder:

```bat
py -3.11 -m venv .venv
.venv\Scripts\activate
python -m pip install --upgrade pip
pip install -r requirements.txt
```

Do not delete your existing environment until you have confirmed the new one works.

## 4. Configure the OpenAI API key

If you already have a working private `.env` file for Phase 3.2, keep it. Do not overwrite it. Confirm it contains your existing API key:

```text
OPENAI_API_KEY=your_existing_api_key
URIA_MODEL=gpt-5.5
```

The model name shown is the current project default; use the model already working in your Phase 3.2 setup if it differs. Never paste the API key into GitHub, this chat, screenshots or source code. API usage is billed separately from a ChatGPT subscription.

## 5. Start URIA

```bat
streamlit run app.py
```

The browser should open the local URIA dashboard. Scroll down to **Phase 4 — Academic Opportunities & Application Intelligence**.

## 6. First safe test

1. Open **Master academic profile**.
2. Save your profile text and upload your master CV and publication list.
3. Open **New opportunity** and test with a public call page that does not require a login.
4. Check the extracted eligibility, deadline, funding and required documents against the original call.
5. Generate an ATS CV and a compliance report.
6. Download and inspect the DOCX files.
7. Check **Application archive** to confirm the records are present.

Use a non-confidential public opportunity for the first test. Do not use a real application submission as the first test. Review every generated statement and placeholder.

## 7. Optional Gmail filing

Email filing is optional. It uses Gmail SMTP and a Google App Password, not your normal Gmail password.

Add these to your private local `.env` file only after creating an App Password in your Google Account:

```text
URIA_EMAIL_SENDER=your_gmail_address
URIA_EMAIL_APP_PASSWORD=your_google_app_password
URIA_EMAIL_RECIPIENT=your_filing_email_address
```

Restart Streamlit after editing `.env`. The first test should be sent to your own address. Never commit `.env` or app passwords.

## 8. Important data and privacy notes

- The master profile, opportunity register and generated files are stored locally in `data/academic_applications/`.
- The existing `data/` directory is excluded from Git by `.gitignore`; back it up securely.
- Keep your original master CV and publication record in a secure location too.
- Opportunity-page text and your profile/CV text are sent to the configured OpenAI API when you request analysis or generation. Do not upload confidential or sensitive third-party data.
- URIA prepares drafts and can email copies. It does not sign declarations, make payments or submit applications for you.
- A web page may block automated reading. Use the manual call-text expander and paste the official call text instead.

## 9. Troubleshooting

- **Python launcher not found:** install Python 3.11 64-bit and enable the launcher.
- **Rasterio installation error:** check that the environment is Python 3.11 64-bit, then retry `pip install -r requirements.txt`.
- **OpenAI authentication/model error:** check the API key, API billing/access and the model name configured in `.env`.
- **Page cannot be fetched:** the website may require login or block automated access; paste the call text manually.
- **Email authentication error:** confirm Gmail 2-Step Verification and App Password setup. Do not use your normal Gmail password.
- **Do not send passwords or API keys in screenshots or chat.** Share error messages with credentials removed.
