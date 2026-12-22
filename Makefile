.PHONY: all force help clean clean-songs watch fmt-ly song upload-prod upload-dev download-prod download-dev run-from-s3 prod dev sync-prod sync-dev fmt a b check-mp3 upload-prod-or-dev sync download reindex refresh-prod refresh-dev upload-mp3 upload-mp3-prod upload-mp3-dev dates upload-zip upload-gdrive upload-msb upload-tablet upload-prod-tarball prod-tarballs upload-prod-sources sanitize check-prod-mp3 download-prod-mp3 upload-prod-delivery update-build-image upload-aup3 upload-aup3-prod upload-aup3-dev download-aup3 download-aup3-prod download-aup3-dev playalong
.DEFAULT_GOAL := help

-include .env
export

sandbox:=sandbox
srcdir:=songs
booksdir:=books
delivery:=delivery

# The targets that build the pdf (all, song, and so force, watch, upload-zip, upload-gdrive, upload-msb, upload-tablet,
# upload-prod-tarball) run band-songbook with the tools installed on this machine (lilypond, lualatex, fluidsynth,
# ffmpeg), or in the songbook-build image with DOCKER=1, e.g.  make song song="black keys" DOCKER=1
#   IMAGE=...   the image, default the one the CI uses, built in the songbook-lambda repo (docker/build/Dockerfile): it
#               has band-songbook, the toolchain and the chord fonts. A local one works too, from a clone of that repo:
#               docker build -f docker/build/Dockerfile -t songbook-build . && make all DOCKER=1 IMAGE=songbook-build
# In the container: your user (so the files in sandbox/ and delivery/ are yours), the project mounted on /work, and
# ~/.cache/songbook-ci as its home, for the font and luaotfload caches between runs. The band-songbook and the fonts
# are the ones of the image, not yours: `make install` does not change them, a new image does (docker pull).
IMAGE ?= ghcr.io/laurentcarrie/songbook-build:latest
ci_home := $(HOME)/.cache/songbook-ci
ifeq ($(DOCKER),1)
band_songbook := docker run --rm --user $(shell id -u):$(shell id -g) -e HOME=/home/ci -e RUST_LOG \
	-v $(ci_home):/home/ci \
	-v $(CURDIR):/work -w /work $(IMAGE) band-songbook
$(shell mkdir -p $(ci_home))
else
band_songbook := band-songbook
endif

all: ## build all songs and books, DOCKER=1 to build in the CI image instead of with the local tools
	$(band_songbook) --songs-srcdir $(srcdir) --books-srcdir $(booksdir) --sandbox $(sandbox) --settings $(srcdir)/settings.yml --delivery $(delivery)

force: ## force rebuild all songs (clears sandbox first)
	rm -rf $(sandbox)
	$(MAKE) all

help: ## show this help
	@grep -hE '^[a-zA-Z0-9_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-22s\033[0m %s\n", $$1, $$2}'

# song= is a fuzzy subsequence match on "<author> <title>" from song.yml,
# NOT on the directory name. Case-insensitive but accent-sensitive, so
# song="finist" builds L'Autre Finistere but song="finistere" matches nothing,
# and song="black keys" works where song="black_keys" does not.
song: ## build specific song, song=<fuzzy match on "author title">, e.g. song="black keys" (DOCKER=1: in the CI image)
	RUST_LOG=info $(band_songbook) --songs-srcdir $(srcdir) --sandbox $(sandbox) --settings $(srcdir)/settings.yml \
	--pattern "$(song)" \
	--delivery "$(delivery)"

# Rebuilds on every change under songs/. Polls mtimes once a second rather than
# using inotify: entr and inotify-tools are not installed and pulling them in
# needs root, while this works out of the box. INTERVAL overrides the period.
watch: ## rebuild on every source change, song=... to narrow it down
	@interval=$${INTERVAL:-1}; prev=""; \
	echo "watching $(srcdir)/ - Ctrl+C to stop$${song:+ (song=$(song))}"; \
	while true; do \
		cur=$$(find $(srcdir) \( -name '*.ly' -o -name '*.ily' -o -name '*.tex' -o -name '*.yml' -o -name '*.tikz' \) \
			-printf '%T@ %p\n' 2>/dev/null | sort | md5sum); \
		if [ "$$cur" != "$$prev" ]; then \
			[ -n "$$prev" ] && echo "--- change detected, rebuilding at $$(date +%H:%M:%S)"; \
			prev=$$cur; \
			if [ -n "$(song)" ]; then $(MAKE) --no-print-directory song song="$(song)"; \
			else $(MAKE) --no-print-directory all; fi; \
		fi; \
		sleep $$interval; \
	done

clean: ## clean sandbox and delivery
	@makefile_dir=$$(cd $(dir $(abspath $(lastword $(MAKEFILE_LIST)))) && pwd); \
	for dir in $(sandbox) $(delivery); do \
		dir_abs=$$(cd "$$dir" 2>/dev/null && pwd); \
		if [ -z "$$dir_abs" ]; then \
			echo "$$dir directory does not exist"; \
		elif [ "$${dir_abs##$$makefile_dir}" = "$$dir_abs" ]; then \
			echo "Error: '$$dir_abs' is not a subdirectory of '$$makefile_dir'"; \
			exit 1; \
		else \
			echo "Removing $$dir_abs"; \
			rm -rf "$$dir_abs"; \
		fi; \
	done

clean-songs: ## remove generated files under songs/ (pdf, midi, *~, overlay.mp3), keeps song.mp3
	@git ls-files -z --others $(srcdir) \
		| grep -zE '\.(pdf|midi)$$|~$$|/overlay\.mp3$$' \
		| xargs -0 -r rm -v

check-mp3: ## verify songs/ holds at least as many mp3 as S3, before a destructive upload
	@missing=""; \
	[ -n "$(BUCKET)" ] || missing="$$missing BUCKET (set it in .env)"; \
	[ -n "$(BPATH)" ] || missing="$$missing BPATH (pass BPATH=prod or BPATH=dev)"; \
	if [ -n "$$missing" ]; then \
		echo "check-mp3: not set:$$missing"; exit 1; \
	fi; \
	local_n=$$(find songs -name '*.mp3' 2>/dev/null | wc -l); \
	remote_n=$$(aws s3 ls s3://$(BUCKET)/$(BPATH)/songs/ --recursive | grep -c '\.mp3' || true); \
	echo "mp3: songs/=$$local_n  s3://$(BUCKET)/$(BPATH)/songs=$$remote_n"; \
	if [ "$$local_n" -lt "$$remote_n" ]; then \
		echo ""; \
		echo "REFUSING TO UPLOAD: songs/ has fewer mp3 than S3 ($$local_n < $$remote_n)."; \
		echo "upload deletes s3://$(BUCKET)/$(BPATH)/songs first, then re-uploads from songs/,"; \
		echo "so $$(($$remote_n - $$local_n)) audio file(s) would be lost."; \
		echo ""; \
		echo "  fix:      make download-$(BPATH)   # pull the audio down first"; \
		echo "  override: make upload-$(BPATH) FORCE_MP3=1"; \
		echo ""; \
		[ -n "$(FORCE_MP3)" ] || exit 1; \
		echo "FORCE_MP3 set - continuing anyway."; \
	fi

upload-prod-or-dev: check-mp3
	aws s3 rm --recursive s3://$(BUCKET)/$(BPATH)/songs
	aws s3 rm --recursive s3://$(BUCKET)/$(BPATH)/books
	aws s3 rm --recursive s3://$(BUCKET)/$(BPATH)/delivery
	aws s3 rm --recursive s3://$(BUCKET)/$(BPATH)/drums
	aws s3 cp --recursive songs s3://$(BUCKET)/$(BPATH)/songs
	aws s3 cp --recursive $(booksdir) s3://$(BUCKET)/$(BPATH)/books
	aws s3 cp --recursive $(delivery) s3://$(BUCKET)/$(BPATH)/delivery
	aws s3 cp --recursive drums s3://$(BUCKET)/$(BPATH)/drums
	@printf 'header = "X-Write-Password: %s"\n' "$$WRITE_PASSWORD" \
		| curl -sk -K - -X POST $(if $(filter localhost%,$(URL)),http,https)://$(URL)/api/world


upload-prod: ## upload songs to S3 prod
	@WRITE_PASSWORD="$$WRITE_PROD_PASSWORD" $(MAKE) upload-prod-or-dev BPATH=prod URL='move-the-line.org'

# What the CI uploads. Not upload-prod: that one deletes songs/ on S3 and uploads it again, mp3 included, and the
# mp3 are not in git (the CI checkout has none), so check-mp3 refuses it, rightly. Here the mp3 on S3 are left
# alone (--exclude applies to the destination too, so --delete does not remove them); the rest is mirrored.
# No delivery/ to upload: the band-songbook Lambda builds it from these sources.
upload-prod-sources: ## upload songs (not the mp3 nor aup3), books and drums to S3 prod, deleting what is gone from git (CI)
	@[ -n "$(BUCKET)" ] || { echo "BUCKET is not set (set it in .env)"; exit 1; }
	aws s3 sync songs s3://$(BUCKET)/prod/songs --delete --exclude '*.mp3' --exclude '*.aup3' --only-show-errors
	aws s3 sync $(booksdir) s3://$(BUCKET)/prod/books --delete --only-show-errors
	aws s3 sync drums s3://$(BUCKET)/prod/drums --delete --only-show-errors

# The mp3 are not in git and only `make upload-mp3-prod` puts them in the bucket, so nothing else checks them: this
# fails when a song with has_mp3: true has no song.mp3 in the prod bucket, or when the bucket holds an mp3 for a
# song that is no longer in git. Read only.
check-prod-mp3: ## fail if the prod mp3 do not match the songs in git (missing song.mp3 / orphan mp3), CI step
	@[ -n "$(BUCKET)" ] || { echo "BUCKET is not set (set it in .env)"; exit 1; }
	@python3 -I scripts/check-prod-mp3.py

# The deploy runs in ghcr.io/laurentcarrie/songbook-build:<sha>, built by songbook-lambda (build-image.yml) and tagged
# with the commit that built it. That workflow only runs when band-songbook or docker/build change, so this takes the
# sha of its last successful run on main, not the head of main. Needs `gh`. Then commit and open a PR: merging deploys.
update-build-image: ## pin deploy-songs.yml to the latest songbook-build image built by songbook-lambda
	@sha=$$(gh run list --repo laurentcarrie/songbook-lambda --workflow build-image.yml --branch main --status success --limit 1 --json headSha --jq '.[0].headSha'); \
	echo "$$sha" | grep -Eq '^[0-9a-f]{40}$$' || { echo "no successful build-image run found on songbook-lambda main"; exit 1; }; \
	sed -i -E "s#(songbook-build:)[0-9a-f]{40}#\1$$sha#" .github/workflows/deploy-songs.yml; \
	grep -n 'songbook-build:' .github/workflows/deploy-songs.yml

# The CI build runs on the runner, which has no mp3 (gitignored): fetch them from the bucket, nothing else.
download-prod-mp3: ## download only the mp3 under prod/songs in the bucket into songs/ (CI, before the build)
	@[ -n "$(BUCKET)" ] || { echo "BUCKET is not set (set it in .env)"; exit 1; }
	aws s3 sync s3://$(BUCKET)/prod/songs songs --exclude '*' --include '*.mp3' --only-show-errors

# Mirrors delivery/ to the bucket (what upload-prod-or-dev does with rm + cp), after a full build (the CI).
upload-prod-delivery: ## mirror delivery/ to the prod bucket, deleting what is not in it any more (CI)
	@[ -n "$(BUCKET)" ] || { echo "BUCKET is not set (set it in .env)"; exit 1; }
	@[ -d "$(delivery)/pdf" ] || { echo "$(delivery)/pdf does not exist: build first (make all)"; exit 1; }
	aws s3 sync $(delivery) s3://$(BUCKET)/prod/delivery --delete --only-show-errors


# Packs three parts of the delivery into tarballs (paths inside start with "delivery/<part>/") and uploads them to
# s3://$(BUCKET)/prod/delivery-<part>.tar.gz, for part in pdf, mp3, mp3-renders.
# The tarballs are deterministic (sorted members, fixed mtime/owner/mode, no gzip name/timestamp): same content =>
# same bytes => same S3 ETag, so the app does not see them as modified, whoever builds them (umask included).
# The pdf tarball also holds delivery/raw, delivery/pdfcellpositions and delivery/world.yml.
# Needs BUCKET (from .env) and AWS credentials (AWS_PROFILE).
tarball_parts := pdf mp3 mp3-renders
upload-prod-tarball: all prod-tarballs ## build all songs, make 3 tar.gz (pdf, mp3, mp3-renders) of the delivery and upload them to the prod bucket

# The packing and the upload alone, for a delivery already there: the CI downloads it from the prod bucket,
# where the band-songbook Lambda has built it, instead of building all the songs on the runner.
prod-tarballs: ## make the 3 tar.gz of the existing delivery/ and upload them to the prod bucket (no build)
	@[ -n "$(BUCKET)" ] || { echo "BUCKET is not set (set it in .env)"; exit 1; }
	@for part in $(tarball_parts); do \
		dirs="$$part"; [ "$$part" = pdf ] && dirs="pdf raw pdfcellpositions world.yml"; \
		for d in $$dirs; do \
			[ -e "$(delivery)/$$d" ] || { echo "$(delivery)/$$d does not exist"; exit 1; }; \
		done; \
	done
	@for part in $(tarball_parts); do \
		dirs="$$part"; [ "$$part" = pdf ] && dirs="pdf raw pdfcellpositions world.yml"; \
		paths=""; for d in $$dirs; do paths="$$paths $(delivery)/$$d"; done; \
		echo "delivery-$$part.tar.gz:$$paths"; \
		rm -f delivery-$$part.tar delivery-$$part.tar.gz; \
		tar --sort=name --mtime='2000-01-01 UTC' --owner=0 --group=0 --numeric-owner --mode='u=rwX,go=rX' -cf delivery-$$part.tar $$paths || exit 1; \
		gzip -n -9 delivery-$$part.tar || exit 1; \
		aws s3 cp delivery-$$part.tar.gz s3://$(BUCKET)/prod/delivery-$$part.tar.gz || exit 1; \
	done

upload-dev: ## upload songs to S3 dev
	@WRITE_PASSWORD="$$WRITE_PASSWORD" $(MAKE) upload-prod-or-dev BPATH=dev URL=localhost:6662


upload-mp3: ## upload only the mp3 under songs/ to S3, needs BPATH
	@missing=""; \
	[ -n "$(BUCKET)" ] || missing="$$missing BUCKET (set it in .env)"; \
	[ -n "$(BPATH)" ] || missing="$$missing BPATH (pass BPATH=prod or BPATH=dev)"; \
	if [ -n "$$missing" ]; then \
		echo "upload-mp3: not set:$$missing"; exit 1; \
	fi; \
	local_n=$$(find songs -name '*.mp3' 2>/dev/null | wc -l); \
	if [ "$$local_n" -eq 0 ]; then \
		echo "upload-mp3: no mp3 under songs/ - nothing to upload"; exit 1; \
	fi; \
	echo "uploading $$local_n mp3 to s3://$(BUCKET)/$(BPATH)/songs"; \
	aws s3 sync songs s3://$(BUCKET)/$(BPATH)/songs --exclude '*' --include '*.mp3'

upload-mp3-prod: ## upload local mp3 to S3 prod
	make BPATH=prod upload-mp3

upload-mp3-dev: ## upload local mp3 to S3 dev
	make BPATH=dev upload-mp3

# Piano, bass and drums to play along with, as mp3 and Audacity project (scripts/playalong.py), e.g.
#   make playalong song="one of us"              the whole song, from song.yml
#   make playalong song="one of us" ly=solo.ly   the chords of that file only
# AUP=0: the mp3 only. FORCE=1: replace an existing .aup3.
playalong: ## make a play-along, song=<fuzzy match or dir> [ly=<file.ly>] [AUP=0] [FORCE=1]
	@[ -n "$(song)" ] || { echo 'playalong: pass song="..."'; exit 1; }
	python3 scripts/playalong.py "$(song)" $(if $(ly),--ly "$(ly)") $(if $(filter 0,$(AUP)),--no-aup) $(if $(filter 1,$(FORCE)),--force)

upload-aup3: ## upload only the Audacity projects (.aup3) under songs/ to S3, needs BPATH; close them in Audacity first
	@[ -n "$(BUCKET)" ] || { echo "upload-aup3: BUCKET is not set (set it in .env)"; exit 1; }
	@[ -n "$(BPATH)" ] || { echo "upload-aup3: BPATH is not set (pass BPATH=prod or BPATH=dev)"; exit 1; }
	@open=$$(find songs -name '*.aup3-wal'); \
	if [ -n "$$open" ]; then \
		echo "upload-aup3: project still open in Audacity (or not closed cleanly):"; echo "$$open"; exit 1; \
	fi
	aws s3 sync songs s3://$(BUCKET)/$(BPATH)/songs --exclude '*' --include '*.aup3' --exclude '*playalong*'

upload-aup3-prod: ## upload local .aup3 to S3 prod
	$(MAKE) BPATH=prod upload-aup3

upload-aup3-dev: ## upload local .aup3 to S3 dev
	$(MAKE) BPATH=dev upload-aup3

download-aup3: ## download only the .aup3 from S3 into songs/, needs BPATH
	@[ -n "$(BUCKET)" ] || { echo "download-aup3: BUCKET is not set (set it in .env)"; exit 1; }
	@[ -n "$(BPATH)" ] || { echo "download-aup3: BPATH is not set (pass BPATH=prod or BPATH=dev)"; exit 1; }
	aws s3 sync s3://$(BUCKET)/$(BPATH)/songs songs --exclude '*' --include '*.aup3'

download-aup3-prod: ## download .aup3 from S3 prod
	$(MAKE) BPATH=prod download-aup3

download-aup3-dev: ## download .aup3 from S3 dev
	$(MAKE) BPATH=dev download-aup3

sync: ## upload songs and books to S3
	aws s3 sync songs s3://$(BUCKET)/$(BPATH)/songs
	aws s3 sync $(booksdir) s3://$(BUCKET)/$(BPATH)/books

sync-prod: ## upload songs to S3 prod
	make sync BPATH=prod

sync-dev: ## upload songs to S3 dev
	make sync BPATH=dev

reindex: ## POST /api/world to re-index a site (needs WRITE_PASSWORD and URL)
	@missing=""; \
	[ -n "$$WRITE_PASSWORD" ] || missing="$$missing WRITE_PASSWORD (from .env)"; \
	[ -n "$(URL)" ] || missing="$$missing URL (pass URL=move-the-line.org or URL=localhost:3000)"; \
	if [ -n "$$missing" ]; then \
		echo "reindex: not set:$$missing"; exit 1; \
	fi; \
	body=$$(mktemp); \
	code=$$(printf 'header = "X-Write-Password: %s"\n' "$$WRITE_PASSWORD" \
		| curl -sk -K - -X POST -o "$$body" -w '%{http_code}' '$(if $(filter localhost%,$(URL)),http,https)://$(URL)/api/world'); \
	echo "POST $(if $(filter localhost%,$(URL)),http,https)://$(URL)/api/world -> HTTP $$code"; \
	head -c 500 "$$body"; echo; rm -f "$$body"; \
	case "$$code" in \
		2*) echo "reindex ok";; \
		000) echo "reindex FAILED: could not reach $(URL)"; exit 1;; \
		*) echo "reindex FAILED (HTTP $$code)"; exit 1;; \
	esac

refresh-prod: ## sync songs to S3 prod, then re-index move-the-line.org
	$(MAKE) sync BPATH=prod
	@WRITE_PASSWORD="$$WRITE_PROD_PASSWORD" $(MAKE) reindex URL=move-the-line.org

refresh-dev: ## sync songs to S3 dev, then re-index localhost:6662
	$(MAKE) sync BPATH=dev
	@WRITE_PASSWORD="$$WRITE_PASSWORD" $(MAKE) reindex URL=localhost:6662

download: ## download prod data from S3
	aws s3 sync s3://$(BUCKET)/$(BPATH)/songs songs
	aws s3 sync s3://$(BUCKET)/$(BPATH)/drums drums


download-prod: ## download prod data from S3
	make BPATH=prod download

dates: ## set meta.date in every song.yml from the song's last git commit
	@n=0; \
	for f in $$(find songs -name song.yml | sort); do \
		d=$$(dirname "$$f"); \
		gd=$$(git log -1 --format=%ad --date=short -- "$$d"); \
		if [ -z "$$gd" ]; then \
			echo "skip    $$d (not committed yet)"; continue; \
		fi; \
		dirty=""; \
		if ! git diff --quiet -- "$$d" || [ -n "$$(git ls-files --others --exclude-standard -- "$$d")" ]; then \
			dirty=" (uncommitted changes - $$gd is the last commit)"; \
		fi; \
		cur=$$(sed -n 's/^  date: *"\?\([0-9-]*\)"\?.*/\1/p' "$$f" | head -1); \
		if [ "$$cur" = "$$gd" ]; then \
			[ -n "$$dirty" ] && echo "ok      $$d$$dirty"; \
			continue; \
		fi; \
		if grep -q '^  date:' "$$f"; then \
			sed -i "s|^  date: .*|  date: \"$$gd\"|" "$$f"; \
		elif grep -q '^meta:' "$$f"; then \
			sed -i "/^meta:/a\\  date: \"$$gd\"" "$$f"; \
		else \
			printf '\nmeta:\n  date: "%s"\n' "$$gd" >> "$$f"; \
		fi; \
		echo "update  $$d  $$cur -> $$gd$$dirty"; \
		n=$$((n+1)); \
	done; \
	echo "$$n song.yml updated"

fmt-ly: ## reindent every .ly and .ily under songs/ with python-ly
	@ly=$${LY:-ly}; \
	if ! command -v "$$ly" >/dev/null 2>&1; then \
		echo "fmt-ly: '$$ly' not found."; \
		echo "  install it with:  pip install --user python-ly"; \
		echo "  or point at one:  make fmt-ly LY=/path/to/ly"; \
		exit 1; \
	fi; \
	n=0; bad=0; \
	for f in $$(find $(srcdir) \( -name '*.ly' -o -name '*.ily' \) | sort); do \
		if "$$ly" reformat -i "$$f" >/dev/null 2>&1; then \
			n=$$((n+1)); \
		else \
			echo "  failed: $$f"; bad=$$((bad+1)); \
		fi; \
	done; \
	echo "fmt-ly: $$n file(s) reformatted, $$bad failed"; \
	[ "$$bad" -eq 0 ]

# Piped through xargs rather than `find -exec ... +`: the sed script contains a
# literal {} (\songwordfb{}), which find counts as a second substitution slot
# and refuses. The old form also used `sed -i ''`, the BSD spelling - GNU sed
# reads the '' as a file name.
fmt: ## format lyrics files
	@find $(srcdir) -path '*/lyrics/*.tex' -print0 \
		| xargs -0 -r sed -i 's/\\songwordfb{ }/\\songwordfb{}/g'
	@find $(srcdir) -path '*/lyrics/*.tex' -print0 \
		| xargs -0 -r sed -i 's/  / /g'
	@echo "fmt: lyrics .tex normalised"

# Add any new formatter here. The steps run one after the other (not as prerequisites) so that `make -j` cannot
# interleave them.
sanitize: ## run all the code formatters: fmt-ly (.ly/.ily with python-ly) and fmt (lyrics .tex)
	$(MAKE) --no-print-directory fmt-ly
	$(MAKE) --no-print-directory fmt
	@echo "sanitize: done, review the changes with git diff"

download-dev: ## download dev data from S3
	make BPATH=dev download

run-from-s3: ## build from S3 source, deliver locally
	band-songbook --songs-srcdir s3://$(BUCKET)/songs --books-srcdir s3://$(BUCKET)/books --sandbox $(sandbox) --settings s3://$(BUCKET)/songs/settings.yml --delivery $(delivery)

prod: ## build prod from S3 with S3 delivery
	band-songbook \
		--songs-srcdir s3://$(BUCKET)/prod/songs \
		--books-srcdir s3://$(BUCKET)/prod/books \
		--sandbox $(sandbox) \
		--settings s3://$(BUCKET)/prod/songs/settings.yml \
		--delivery s3://$(BUCKET)/prod/delivery \
		--drum-patterns-dir s3://$(BUCKET)/prod/drums

dev: ## build dev from S3 with S3 delivery
	band-songbook \
		--songs-srcdir s3://$(BUCKET)/dev/songs \
		--books-srcdir s3://$(BUCKET)/dev/books \
		--sandbox $(sandbox) \
		--settings s3://$(BUCKET)/dev/songs/settings.yml \
		--delivery s3://$(BUCKET)/dev/delivery \
		--drum-patterns-dir s3://$(BUCKET)/dev/drums

upload-zip: all ## build all songs, zip delivery/pdf, and upload it to gdrive:/zik/pdf.zip
	rm -f pdf.zip
	cd $(delivery)/pdf && zip -r ../../pdf.zip .
	rclone copyto pdf.zip gdrive:/zik/pdf.zip

upload-gdrive: all ## build all songs and books, then upload the book PDFs from delivery/pdf to gdrive:/zik
	rclone copy $(delivery)/pdf gdrive:/zik/books --include "book-*.pdf"

# Builds the MobileSheets backup (one collection per song.yml tag) from delivery/pdf and copies it to the
# tablet as /sdcard/Download/songbook/current.msb over ssh.
upload-msb: all ## build current.msb (MobileSheets backup) and copy it to the tablet (ssh tablet)
	$(MAKE) -C musicsheets-msb msb
	scp musicsheets-msb/current.msb tablet:/sdcard/Download/songbook/current.msb

# Mirrors the delivery folder to /sdcard/Download/songbook/delivery on the tablet over ssh (needs rsync on both ends).
upload-tablet: all ## build all songs and rsync delivery/ to the tablet (ssh tablet)
	rsync -rtv --delete $(delivery)/ tablet:/sdcard/Download/songbook/delivery/
