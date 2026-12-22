PARTS = test front back saddle cap
SCAD  = mount.scad

all: stl renders

stl: $(PARTS:%=stl/%.stl)
stl/%.stl: $(SCAD)
	@mkdir -p stl
	openscad -q -o $@ -D 'part="$*"' $<

renders: renders/assembly.png renders/exploded.png renders/back_inside.png renders/front_inside.png
renders/assembly.png: $(SCAD)
	@mkdir -p renders
	openscad -q -o $@ -D 'part="assembly"' --imgsize=1200,900 --camera=0,0,30,60,0,215,350 --colorscheme=Tomorrow --render=full $<
renders/exploded.png: $(SCAD)
	@mkdir -p renders
	openscad -q -o $@ -D 'part="exploded"' --imgsize=1200,900 --camera=0,0,75,65,0,215,560 --colorscheme=Tomorrow --render=full $<
renders/back_inside.png: $(SCAD)
	@mkdir -p renders
	openscad -q -o $@ -D 'part="back"' --imgsize=1200,900 --camera=0,0,0,40,0,30,290 --colorscheme=Tomorrow --render=full $<
renders/front_inside.png: $(SCAD)
	@mkdir -p renders
	openscad -q -o $@ -D 'part="front"' --imgsize=1200,900 --camera=0,0,10,35,0,30,320 --colorscheme=Tomorrow --render=full $<

# Kolizje: każda część wspólna musi być pusta
check:
	@for c in front back lid board; do \
	  printf "$$c: "; openscad -o /dev/null --export-format binstl -D "part=\"check_$$c\"" $(SCAD) 2>&1 | grep -E "empty|Volumes|Facets|ERROR" | tr '\n' ' '; echo; done

clean:
	rm -rf stl renders
.PHONY: all stl renders check clean
