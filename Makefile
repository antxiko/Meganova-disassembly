# Meganova (Dinamic, MSX, cinta de dos caras) - desensamblado
#
# La cara A trae el cargador en BASIC, la pantalla de carga, el juego y la primera fase; la B, las otras dos fases.
# tools/modulos.py dice que trozo de la cinta es cada listado.
#
# Las cintas no se distribuyen: hacen falta en la raiz, meganova_a.tsx y meganova_b.tsx.

TSX_A = meganova_a.tsx
TSX_B = meganova_b.tsx
SHA_A = b7f8789bbb28136533834927f893e449e5a2a4cc4acc404bc181c9651ba63d4b
SHA_B = 9b3365f723433c233e5db2dfd52a56590c9341695b183142b6b548d97b4ce75f
SRC   = src
WORK  = work
W     = $(WORK)
SYMS  = $(W)/msx.sym
PY   ?= python3
PYIMG ?= /c/Users/Antxiko/AppData/Local/Programs/Python/Python313/python.exe
MSX_BIOS ?= C:/Users/Antxiko/Documents/openMSX/share/systemroms/vg8020_basic-bios1.rom
SALIDA ?= $(W)/web
export MSX_BIOS WORK W

MODS = pantalla juego fase1 fase2 fase3
ORG_pantalla = 0xB3B0
ORG_juego    = 0x88B8
ORG_fase1    = 0x4268
ORG_fase2    = 0x4268
ORG_fase3    = 0x4268
TIT_pantalla = MEGANOVA - MSX (Dinamic) - pa: la pantalla de carga, la biblioteca y las letras (cara A)
TIT_juego    = MEGANOVA - MSX (Dinamic) - ju: el juego (cara A)
TIT_fase1    = MEGANOVA - MSX (Dinamic) - A: los datos de la primera fase, donde el juego los lee (cara A)
TIT_fase2    = MEGANOVA - MSX (Dinamic) - b: los datos de la segunda fase, donde el juego los lee (cara B)
TIT_fase3    = MEGANOVA - MSX (Dinamic) - c: los datos de la tercera fase, donde el juego los lee (cara B)

.PHONY: all cinta trace listado verify sanity densidad test test_juego imagenes gif sonidos coteja ruta

all: listado verify sanity

$(TSX_A) $(TSX_B):
	@echo " Falta $@, y este repositorio NO la distribuye. Es Meganova (Dinamic) para MSX, una cara por fichero."
	@echo "     sha256 cara A: $(SHA_A)"
	@echo "     sha256 cara B: $(SHA_B)"
	@false

cinta: $(W)/.cinta
$(W)/.cinta: $(TSX_A) $(TSX_B) tools/tsx_parse.py tools/monta_cintas.py tools/modulos.py
	@echo "$(SHA_A)  $(TSX_A)" | shasum -a 256 -c -
	@echo "$(SHA_B)  $(TSX_B)" | shasum -a 256 -c -
	@$(PY) tools/tsx_parse.py $(TSX_A) $(W)/cinta_a --manifest >/dev/null
	@$(PY) tools/tsx_parse.py $(TSX_B) $(W)/cinta_b --manifest >/dev/null
	@$(PY) tools/monta_cintas.py prepara
	@touch $@

$(W)/%.trace.json: $(W)/.cinta $(SRC)/%.entries $(SRC)/%.nocode tools/z80trace.py
	$(PY) tools/z80trace.py $(W)/$*.raw $(ORG_$*) $(SRC)/$*.entries $(W)/$* $(SRC)/$*.nocode

trace: $(MODS:%=$(W)/%.trace.json)

# Las notas de cada listado, de lo escrito a mano (src/*.mano y src/variables.txt). Las de las fases las hace tools/notas_fases.py.
$(W)/.notas: $(wildcard $(SRC)/*.mano) $(SRC)/variables.txt $(MODS:%=$(W)/%.trace.json) tools/anota.py tools/notas_fases.py tools/formatos.py
	$(PY) tools/notas_fases.py
	$(PY) tools/anota.py
	@touch $@

$(SRC)/%.notes: $(W)/.notas ;

$(SRC)/%.asm: $(W)/%.trace.json $(SRC)/%.notes tools/mkasm.py
	$(PY) tools/mkasm.py $(W)/$*.raw $(ORG_$*) $(W)/$*.trace.json $(SRC)/$*.notes $(SYMS) $@ "$(TIT_$*)"

.PRECIOUS: $(W)/%.trace.json

listado: $(MODS:%=$(SRC)/%.asm)

# Los listados dan los ficheros, y con ellos se montan las dos cintas enteras.
verify: listado
	@mkdir -p $(W)/monta
	@for m in $(MODS); do sh tools/verify_build.sh $(SRC)/$$m.asm $(W)/$$m.raw - sin $(W)/monta || exit 1; done
	@echo "== las dos cintas, montadas con lo reensamblado =="
	@$(PY) tools/monta_cintas.py monta $(W)/monta

# Lo que el reensamblado NO puede cazar: que unos datos se esten leyendo como codigo, o que un byte no este explicado.
sanity: listado
	@for m in $(MODS); do echo "================ $$m"; \
	  $(PY) tools/check_trace.py $(W)/$$m.trace.json $(SRC)/$$m.nocode && \
	  JUEGO=$$m $(PY) tools/check_datos_como_codigo.py $(W) $(SRC) && \
	  $(PY) tools/check_entradas.py $(SRC)/$$m.entries $(SRC)/$$m.notes $(SRC)/$$m.nocode && \
	  $(PY) tools/check_notas.py $(SRC)/$$m.notes $(SRC)/$$m.asm && \
	  $(PY) tools/valida_c.py $(SRC)/$$m.asm $(SRC)/$$m.notes && \
	  $(PY) tools/presupuesto.py $(W) $(SRC) $$m || exit 1; done

densidad:
	@for m in $(MODS); do echo "== $$m"; $(PY) tools/densidad.py $(SRC)/$$m.asm; done

test:
	@$(PY) -m unittest tests.test_listado -v

# ---------------------------------------------------------------------------
# Lo que sale de leer y ejecutar la cinta. Necesitan PIL, numpy y lameenc (PYIMG), gcc y, menos las imagenes, la BIOS de un MSX1.
# ---------------------------------------------------------------------------
test_juego: listado
	$(PYIMG) -m unittest tests.test_juego -v

imagenes: cinta
	$(PYIMG) tools/imagenes.py $(SALIDA)/imagenes

gif: cinta
	$(PYIMG) tools/escenas.py $(SALIDA)/gif

sonidos: cinta
	$(PYIMG) tools/sonidos.py $(SALIDA)/audio

coteja: cinta
	$(PYIMG) tools/coteja.py

# Buscar de nuevo las tres partidas enteras (tests/ruta_1.json, ruta_2.json y ruta_3.json)
ruta: cinta
	$(PYIMG) tools/ruta.py

JEKYLL ?= C:/msys64/mingw64/bin/ruby C:/msys64/mingw64/bin/jekyll
web:
	python3 tools/jekyll.py docs
	python3 tools/make_web.py docs/imagenes docs/index.html en
	python3 tools/make_web.py docs/imagenes docs/es/index.html es
	rm -rf $(WORK)/_site
	$(JEKYLL) build -s docs -d $(WORK)/_site
	python3 tools/check_enlaces.py $(WORK)/_site

.PHONY: web
