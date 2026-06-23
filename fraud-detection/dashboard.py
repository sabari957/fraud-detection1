import streamlit as st
import joblib
import numpy as np
import pandas as pd

# Page config
st.set_page_config(
    page_title="Fraud Detection Dashboard",
    page_icon="💳",
    layout="wide",
)

# Header
st.markdown(
    "# 💳 Fraud Detection Analytics Dashboard\n"
    "Use this dashboard to evaluate a single transaction, understand model risk, and explore feature impact like a Power BI dashboard for an analyst intern."
)

# Load model + feature order
try:
    model = joblib.load('random_forest.joblib')
    feature_order = joblib.load('features_5.joblib')
except FileNotFoundError:
    st.error(
        "Model files not found! Put `random_forest.joblib` and `features_5.joblib` in the same folder as `dashboard.py`."
    )
    st.stop()

# Sidebar context and quick insights
with st.sidebar:
    st.header("Dashboard Guide")
    st.write(
        "- Enter transaction feature values in the same order used for training.\n"
        "- Click **Predict Transaction** to display fraud risk, model health, and feature importance.\n"
        "- Use this view to explain fraud scores and compare results across transactions."
    )
    st.markdown("---")
    st.subheader("Model summary")
    st.write("**Random Forest classifier** saved in `random_forest.joblib`")
    st.write("**Features used:**")
    for feature in feature_order:
        st.write(f"- {feature}")
    st.markdown("---")
    st.write("**Recommended workflow**")
    st.write(
        "1. Enter values.\n"
        "2. Review probability and recommendation.\n"
        "3. Check feature impact to understand why risk is high."
    )

# Input panel
st.subheader("Transaction Input")
inputs = []
input_cols = st.columns(2)
for i, feature_name in enumerate(feature_order):
    with input_cols[i % 2]:
        value = st.number_input(
            label=feature_name.upper(),
            format="%.6f",
            value=0.0,
            key=feature_name,
        )
        inputs.append(value)

predict_button = st.button("Predict Transaction", type="primary")

# Output section
if predict_button:
    try:
        X_input = pd.DataFrame([inputs], columns=feature_order)
        prob = float(model.predict_proba(X_input)[0, 1])
        pred = int(model.predict(X_input)[0])

        risk_level = "High" if prob >= 0.5 else "Low"
        risk_color = "red" if prob >= 0.5 else "green"

        st.markdown("---")
        st.subheader("Prediction Summary")

        left, right = st.columns([2, 1])

        with left:
            st.metric("Fraud Probability",
                      f"{prob * 100:.2f}%", delta="Compared to safe threshold")
            st.write(
                f"**Prediction:** {'Fraud' if pred == 1 else 'Legitimate'}  \\"
                f"**Risk level:** {risk_level}"
            )
            if pred == 1:
                st.error(
                    "⚠️ This transaction is likely fraudulent. Recommend analyst review and case escalation.")
            else:
                st.success(
                    "✅ This transaction is likely legitimate. Continue monitoring for anomalies.")

        with right:
            st.write("#### Risk gauge")
            st.progress(prob)
            st.markdown(
                f"<div style='margin-top:10px;color:{risk_color};font-weight:bold;'>"
                f"Risk score based on model confidence.</div>",
                unsafe_allow_html=True,
            )

        st.markdown("---")

        # Feature importance
        st.subheader("Feature Importance")
        if hasattr(model, 'feature_importances_'):
            imp = model.feature_importances_
            importance_df = pd.DataFrame(
                {'feature': feature_order, 'importance': imp}
            ).sort_values('importance', ascending=False)
            st.bar_chart(
                importance_df.set_index('feature'),
                height=320,
            )
            st.write(
                "The chart shows how much each input feature influenced the Random Forest decision."
            )
        else:
            st.info("Feature importance is not available for this model type.")

        st.markdown("---")
        st.subheader("Actionable Insights")
        st.write(
            "- Use the fraud probability as an analyst alert score.\n"
            "- If the transaction is flagged, investigate account history and device data.\n"
            "- Compare predicted risk with business rules before closing the case."
        )

        st.info("Model ROC-AUC on test set: 0.9398 | Recall: 0.74")

    except Exception as e:
        st.error(f"Error running prediction: {e}")
        st.write(
            "Please verify that feature values are numeric and model files are valid.")

# Footer summary
st.markdown("---")
st.caption(
    "Fraud Detection Dashboard for analytics interns · Model: Random Forest · Features: V14, V12, V10, V17, V3"
)
