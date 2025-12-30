# Use the standard Python image
FROM python:3.13-slim AS builder

# Install system dependencies (curl for uv installation)
RUN apt-get update && apt-get install -y --no-install-recommends curl ca-certificates

# Install uv using the official installer
ADD https://astral.sh/uv/install.sh /install.sh
RUN chmod +x /install.sh && /install.sh && rm /install.sh
ENV PATH="/root/.local/bin/:$PATH"

# Set the working directory
WORKDIR /app

# Enable bytecode compilation
ENV UV_COMPILE_BYTECODE=1

# Copy only dependency files first
COPY pyproject.toml uv.lock ./

# Install dependencies
RUN uv sync --frozen --no-install-project --no-dev

# Copy the rest
COPY . .

# Final stage
FROM python:3.13-slim

WORKDIR /app

# Copy the app and virtual environment
COPY --from=builder /app /app

# Ensure we use the virtual environment
ENV PATH="/app/.venv/bin:$PATH"

# Expose port
EXPOSE 8000

# Command
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
