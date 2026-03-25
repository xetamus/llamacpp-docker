# llamacpp-docker
Dockerfile for llamacpp repo, specifically to generate GGUFs from HF

I am using this to download HF repos with the CLI then generate GGUF with 
the llama.cpp helper scripts.

Following instructions assume that `./models` will be used to download model 
files and as such has been added to the `.gitignore` file.

Pull a copy of llama.cpp repo:

```
git submodule init
```

Build docker image

```
docker buildx build -t lcpp-git .
```

Download model from HF
```
docker run --rm -it -v ./models:/tmp lcpp-git hf download --local-dir /tmp/Qwen3.5 Qwen/Qwen3.5-0.8B
```

Create GGUF from downloaded Model
```
docker run  --rm -it -v ./models:/tmp lcpp-git:latest ./convert_hf_to_gguf.py /tmp/Qwen3.5
```

All-in-one command
```
docker run  --rm -it -v ./models:/tmp lcpp-git:latest ./convert_hf_to_gguf.py --remote Qwen/Qwen3.5-0.8B --outfile /tmp/
```

Any other scripts within the `llama.cpp` repo can be used as well.
Use `--help` for a full list of args.

```
docker run --rm it -v ./models:/tmp lcpp-git:latest ./convert_hf_to_gguf.py --help
```
