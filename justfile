# ---------- Config (overridable with env vars) ----------
image := env_var_or_default("IMAGE", "python-cas")
name  := env_var_or_default("NAME",  "python-cas-jupyter")
port  := env_var_or_default("PORT",  "8898")
user  := env_var_or_default("USER",  "app")

# Use host UID/GID by default for bind-mount ownership
uid := env_var_or_default("UID",  `id -u`)
gid := env_var_or_default("GID",  `id -g`)
url := "http://localhost:"+port+"/lab"

# ---------- Default target ----------
default: jupyter-container

# Build the Docker image (from Dockerfile in this dir)
#  # DOCKER_BUILDKIT=1
build:
  docker build -t {{image}} .

# Run JupyterLab in a detached container
start-container:
  docker rm -f {{name}} >/dev/null 2>&1 || true
  docker run -d --name {{name}} \
    -p {{port}}:8888 \
    -v "$PWD":/workdir \
    {{image}} \
    jupyter lab \
      --ip=0.0.0.0 \
      --port=8888 \
      --ServerApp.token='' \
      --ServerApp.password='' \
      --ServerApp.open_browser=False
  echo "✔ JupyterLab is starting at {{url}}"

# Open the browser to the Jupyter URL (best-effort)
open-browser:
  open "{{url}}" >/dev/null
  echo "✔ Opened jupyterlab in browser at {{url}}"

jupyter-container: start-container open-browser

jupyter-local:
    uv run jupyter lab

# Tail logs
logs:
  docker logs -f {{name}}

# Exec a shell inside the running container
sh:
  docker exec -it {{name}} sh

run-sh:
  docker rm -f {{name}} >/dev/null 2>&1 || true
  docker run -it --rm --name {{name}} {{image}} sh

# Stop the container
stop:
  docker stop {{name}}

# Remove container
clean:
  docker rmi {{image}} >/dev/null 2>&1 || true

