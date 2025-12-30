# Using `uv` with Isolated Python Environments

This project uses **uv** to manage Python versions, dependencies, and execution in an isolated manner.  
No global Python installation is modified, and the system Python can continue to exist independently.

---

## Why This Setup?
- Strict **project-level isolation**
- No dependency conflicts
- No PATH modification required
- Freedom to use uv or system Python separately
- uv automatically picks the right Python version for this project

---

## Python Version Management

This project specifies its Python version using:

```

.python-version

```

Example:

```

3.13

```

uv resolves this to the correct managed build (for example, `3.13.11`).

View available uv-managed Pythons:

```

uv python list

```

Verify Python version uv is using:

```

uv run python --version

```

Note:
- `python --version` in your terminal may show system Python
- `uv run python --version` shows the uv-managed interpreter  
- This difference is **intentional and expected**

---

## Working in This Project

### Run the application
```

uv run main.py

```

### Install dependencies
```

uv add package-name

```

### Sync dependencies
```

uv sync

```

### Show dependency tree
```

uv tree

```

---

## Important Rule

Do **not** install packages using:
```

pip install ...

```

Do **not** run code using:
```

python main.py

```

Those may accidentally use system Python.

Always prefer:
```

uv run ...

```

---

## Using VS Code

You may optionally select the uv shim interpreter:

```

C:\Users<your-user>.local\bin\python3.xx.exe

```

Even if the VS Code terminal shows a different `python --version`, uv execution remains isolated when using:

- `uv run`
- Debug / Run execution configured with uv
- Linting/interpreter configured to uv shim

---

## Summary
- uv controls runtime and dependencies  
- System Python remains untouched  
- `uv run` is the execution gateway  
- Clean, reproducible, isolated workflows
