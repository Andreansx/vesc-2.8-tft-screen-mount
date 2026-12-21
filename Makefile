PARTS = front back saddle cap
SCAD  = mount.scad

all: stl renders

stl: $(PARTS:%=stl/%.stl)
stl/%.stl: $(SCAD)
	@mkdir -p stl
	openscad -q -o $@ -D 'part="$*"' $<

renders: renders/assembly.png renders/exploded.png renders/back_inside.png
renders/assembly.png: $(SCAD)
	@mkdir -p renders
	openscad -q -o $@ -D 'part="assembly"' --imgsize=1200,900 --camera=0,0,30,60,0,215,300 --colorscheme=Tomorrow --render=full $<
renders/exploded.png: $(SCAD)
	@mkdir -p renders
	openscad -q -o $@ -D 'part="exploded"' --imgsize=1200,900 --camera=0,0,40,60,0,215,380 --colorscheme=Tomorrow --render=full $<
renders/back_inside.png: $(SCAD)
	@mkdir -p renders
	openscad -q -o $@ -D 'part="back"' --imgsize=1200,900 --camera=0,0,0,40,0,30,230 --colorscheme=Tomorrow --render=full $<

clean:
	rm -rf stl renders
.PHONY: all stl renders clean
