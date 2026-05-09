build:
	docker build -t smart-botanist -f Dockerfile .

run:
	@docker run -ti --rm -v $(PWD):/smart-botanist smart-botanist

create-env:
	uv venv && source .venv/bin/activate && \
	uv pip install --no-cache-dir -r requirements.txt

clean:
	rm -rf .venv