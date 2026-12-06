help:
	@echo ""
	@echo "Hezekiah Bernadas"
	@echo ""
	@echo "To build the package: make build"
	@echo ""
	@echo "To deploy the package: make deploy"

build: sed.sh sample.txt README.md
	zip my_files.zip sed.sh sample.txt README.md

deploy: build
	git add my_files.zip
	git commit -m "Deployed Package through Makefile"
	git push
	git status
