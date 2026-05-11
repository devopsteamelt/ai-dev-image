# AI Docker Image

Create docker image for development AI/
The docker image is based on ubuntu:24.04 docker image  

The image now provides `uv` as the Python project manager instead of creating a
global `/workspace/venv` and installing Python packages directly into the base
image. Project dependencies should be managed by each project with
`pyproject.toml` and `uv.lock`.

## What The Base Image Includes

- Ubuntu 24.04 system packages and development tools.
- Python from Ubuntu 24.04.
- `uv` pinned in the Dockerfile.
- `UV_PYTHON_DOWNLOADS=0`, so `uv` uses the Python already installed in the image.
- SSH startup/user bootstrap through `startSSH.sh`.
- Google Cloud CLI and `gcsfuse`.


## Docker build (in git bash)
~~~
docker build --progress plain -t zeevb053/ai-dev:1.9-uv . 2>&1 |  tee res.txt
docker push zeevb053/ai-dev:1.9-uv
~~~

## Test the image
~~~
docker run --rm ai-dev-uv:1.9-uv bash -lc "python3 --version && uv --version && test ! -d /workspace/venv && echo 'OK: uv base image works and /workspace/venv does not exist'"
~~~

To run the docker  
~~~
cd docker-compose
./compose_up.sh
~~~

