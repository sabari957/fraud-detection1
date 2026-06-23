# Fraud Detection Dashboard

A Streamlit dashboard for evaluating credit card fraud risk using a trained Random Forest model.

## Files
- `dashboard.py` — Streamlit app source code
- `corrected_model_rf.joblib` — saved Random Forest model
- `features_5.joblib` — feature order used by the dashboard
- `requirements.txt` — Python dependencies for deployment
- `Procfile` — optional deployment entrypoint for hosts like Heroku/Render

## Run locally
1. Install Python 3.10+.
2. Create a virtual environment:
   ```bash
   python -m venv .venv
   .venv\Scripts\activate
   ```
3. Install dependencies:
   ```bash
   pip install -r requirements.txt
   ```
4. Start the app:
   ```bash
   streamlit run dashboard.py
   ```

## Deploy to Streamlit Cloud
1. Push this repository to GitHub.
2. Go to [Streamlit Community Cloud](https://share.streamlit.io).
3. Connect your GitHub repo.
4. Set the app file to `dashboard.py`.
5. Deploy.

## Deploy with a cloud provider
### Render / Heroku / similar
- Use `requirements.txt` and `Procfile`.
- The app command is:
  ```bash
  streamlit run dashboard.py --server.port $PORT --server.address 0.0.0.0
  ```

## Notes
- Ensure `corrected_model_rf.joblib` and `features_5.joblib` are in the same folder as `dashboard.py`.
- If your model depends on a specific `scikit-learn` version, adjust `requirements.txt` accordingly.
