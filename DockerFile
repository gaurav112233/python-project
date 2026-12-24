# Base image
FROM python:3.8

# Set the working directory inside the container
WORKDIR /app

# Copy only requirements first to leverage Docker layer caching
COPY requirements.txt .

# Install dependencies without caching pip files to keep the image small
RUN pip install --no-cache-dir -r requirements.txt

# Copy the rest of the application code
COPY . .

# Expose the port the Flask application will be listening on
EXPOSE 5000


cmd ["python","app.py"]




# 1. Why Copy requirements.txt First? (Docker Layer Caching)

# Docker builds an image step-by-step, saving each instruction (COPY, RUN, etc.) as a cached "layer." When you rebuild an image later, 
# Docker reuses cached layers until it hits a step where something changed—after that point, it must re-run every subsequent step from scratch.
# • Without copying requirements.txt first (COPY . . at the top): Every time you change a single line of code in app.py, the COPY . . layer changes. 
# This forces Docker to throw away the cache and re-download and reinstall all your Python libraries every single time you build.
# • With COPY requirements.txt . first:
# 	1. Docker checks if requirements.txt has changed since the last build.
# 	2. If you only edited app.py, requirements.txt is unchanged—so Docker skips pip install completely and finishes in seconds.
# 	3. Docker only re-runs pip install when you actually add, remove, or update a package inside requirements.txt.

# 2. Why Use --no-cache-dir?

# Normally, when pip installs a library (like Flask), it saves a copy of the downloaded installer archive (.whl or .tar.gz) in a local cache folder (~/.cache/pip) so future installations on a normal computer are faster.
# • Inside a Docker image, you only install packages once while building the image, so that cache folder is never needed again.
# • Adding --no-cache-dir tells pip not to save those downloaded archives, which prevents unnecessary bloat and keeps your Docker image size smaller.
# If you want to see how to build and run this image with docker build and docker run (including mapping port 5000), let me know and I can walk you through the commands.
# Try without personalization
