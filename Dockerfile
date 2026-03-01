# Use the standard TensorFlow GPU image
FROM tensorflow/tensorflow:latest-gpu

# Set the working directory
WORKDIR /bc-classification

# Copy requirements and install them first (better for Docker caching)
COPY requirements.txt requirements.txt

# Upgrade pip and install requirements (ignoring system blinker to avoid uninstall errors)
RUN pip install --upgrade pip && \
    pip install --no-cache-dir --ignore-installed blinker -r requirements.txt

# Copy your scripts and notebooks
COPY bc_cleaning_pipeline.py ./bc_cleaning_pipeline.py
COPY blood_cell_classification_exp.ipynb ./blood_cell_classification_exp.ipynb

# Expose the Jupyter port
EXPOSE 8888

# Start JupyterLab by default
CMD ["jupyter", "lab", "--ip=0.0.0.0", "--allow-root", "--no-browser", "--port=8888"]