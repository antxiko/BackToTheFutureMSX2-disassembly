# Back to the Future (Pony, 1986; programa de Data West) para MSX2 - desensamblado
#
# Dos discos de una cara: cuatro programas en BASIC (AUTOEXEC.BAS, NO1, NO2 y NO3), 334 bytes de codigo maquina (CPU.OBJ), 57 dibujos y la
# partida grabada (SAVE).
#
# El orden: sacar el codigo maquina -> trazarlo y generar los cinco listados -> ensamblarlos, volver a montar los dos discos y comprobar que
# salen byte a byte -> las comprobaciones que el reensamblado NO cubre.
# Los discos no se distribuyen: hacen falta en la raiz como bttf_1.dsk y bttf_2.dsk, y `make comprueba` verifica su sha256.

JUEGO  = cpu
SHA1   = cc87dde2be477c146f05b5261a31ddc1cf5093de0ef657cc11c48b3213c5bd7d
SHA2   = 3909ab00eea8d78c390dc7848e060e73731026d01ee73167035177175399a0bf
SRC    = src
WORK   = work
W      = $(WORK)
ORG    = 0xDB00
TAM    = 0x14E
PARTES = $(W)/partes
MONTA  = $(W)/monta
TITULO = Back to the Future (Pony, 1986) para MSX2: el codigo maquina, CPU.OBJ
BASICO = autoexec no1 no2 no3
export JUEGO TAM W ORG

all: listado verify sanity

bttf_1.dsk bttf_2.dsk:
	@echo "=================================================================="
	@echo " Falta $@, y este repositorio NO lo distribuye."
	@echo " Son los dos discos de Back to the Future (Pony, 1986) para MSX2,"
	@echo " de 737280 bytes cada uno."
	@echo "     bttf_1.dsk  sha256: $(SHA1)"
	@echo "     bttf_2.dsk  sha256: $(SHA2)"
	@echo "=================================================================="
	@false

comprueba: bttf_1.dsk bttf_2.dsk
	@echo "$(SHA1)  bttf_1.dsk" | shasum -a 256 -c -
	@echo "$(SHA2)  bttf_2.dsk" | shasum -a 256 -c -

$(PARTES)/$(JUEGO).bin: bttf_1.dsk bttf_2.dsk tools/monta.py tools/disco.py
	@python3 tools/monta.py extrae

$(W)/$(JUEGO).trace.json: $(PARTES)/$(JUEGO).bin $(SRC)/$(JUEGO).entries $(SRC)/$(JUEGO).nocode
	python3 tools/z80trace.py $(PARTES)/$(JUEGO).bin $(ORG) $(SRC)/$(JUEGO).entries $(W)/$(JUEGO) $(SRC)/$(JUEGO).nocode

trace: $(W)/$(JUEGO).trace.json

listado: comprueba $(W)/$(JUEGO).trace.json $(SRC)/$(JUEGO).notes
	python3 tools/mkasm.py $(PARTES)/$(JUEGO).bin $(ORG) $(W)/$(JUEGO).trace.json \
	        $(SRC)/$(JUEGO).notes $(WORK)/msx.sym $(SRC)/$(JUEGO).asm "$(TITULO)"
	python3 tools/programa.py genera

# La prueba que decide si el desensamblado es fiable: los cinco listados dan sus bytes, y con ellos salen los dos discos enteros.
verify: comprueba $(PARTES)/$(JUEGO).bin
	@mkdir -p $(MONTA)
	@sh tools/verify_build.sh $(SRC)/$(JUEGO).asm $(PARTES)/$(JUEGO).bin $(ORG) sin $(MONTA)
	@set -e; for n in $(BASICO); do sh tools/verify_build.sh $(SRC)/$$n.asm $(PARTES)/$$n.bin 0x8000 sin $(MONTA); done
	@echo "== los dos discos, montados con lo reensamblado =="
	@python3 tools/monta.py monta $(MONTA)

# Lo que el reensamblado NO puede cazar: que unos datos se esten leyendo como codigo, o lineas sin explicar.
sanity: $(W)/$(JUEGO).trace.json
	@echo "=================================================================="
	@echo " ningun byte declarado como datos puede salir como codigo, ni una entrada caer en datos"
	@echo "=================================================================="
	@python3 tools/check_trace.py $(W)/$(JUEGO).trace.json $(SRC)/$(JUEGO).nocode
	@python3 tools/check_datos_como_codigo.py $(W) $(SRC)
	@python3 tools/check_entradas.py $(SRC)/$(JUEGO).entries $(SRC)/$(JUEGO).notes $(SRC)/$(JUEGO).nocode
	@python3 tools/check_notas.py $(SRC)/$(JUEGO).notes $(SRC)/$(JUEGO).asm
	@echo "=================================================================="
	@echo " ni un byte del codigo maquina sin asignar"
	@echo "=================================================================="
	@python3 tools/presupuesto.py $(W) $(SRC)
	@python3 tools/densidad.py $(SRC)/$(JUEGO).asm
	@echo "=================================================================="
	@echo " ni una linea de los cuatro programas en BASIC sin explicar, ni un byte de los dos discos"
	@echo "=================================================================="
	@python3 tools/programa.py comprueba
	@echo "=================================================================="
	@echo " todos los textos en japones, traducidos"
	@echo "=================================================================="
	@python3 tools/textos.py comprueba

test:
	@python3 -m unittest tests.test_listado -v
	@$(PYIMG) -m unittest tests.test_juego -v

.PHONY: all comprueba trace listado verify sanity test

# ---------------------------------------------------------------------------
# Lo que sale de leer y ejecutar los discos. Necesitan PIL, numpy y lameenc (el python de Programs), gcc y las ROM de un MSX2 japones.
# ---------------------------------------------------------------------------
PYIMG ?= /c/Users/Antxiko/AppData/Local/Programs/Python/Python313/python.exe
SALIDA ?= $(W)/web
arbol:
	python3 tools/arbol.py

imagenes:
	$(PYIMG) tools/imagenes.py $(SALIDA)

gif:
	$(PYIMG) tools/escenas.py $(SALIDA)

.PHONY: arbol imagenes gif

JEKYLL ?= C:/msys64/mingw64/bin/ruby C:/msys64/mingw64/bin/jekyll
web:
	python3 tools/jekyll.py docs
	python3 tools/make_web.py docs/imagenes docs/index.html en
	python3 tools/make_web.py docs/imagenes docs/es/index.html es
	rm -rf $(WORK)/_site
	$(JEKYLL) build -s docs -d $(WORK)/_site
	python3 tools/check_enlaces.py $(WORK)/_site

.PHONY: web
