# Obudowa TFT 2,8" + ESP32 na kierownicę Kukirin G4

Model OpenSCAD (`mount.scad`) obudowy wyświetlacza z `../KukirinVESC0`
(TFT 2,8" ILI9341 + dotyk XPT2046, ESP32 DevKit WROOM), ekran poziomo,
jedna obejma na kierownicę Ø31 mm.

![złożenie](renders/assembly.png)
![rozstrzelony](renders/exploded.png)

## Części

| Plik | Co to | Druk |
|---|---|---|
| `stl/front.stl` | korpus z oknem ekranu, otwory na kable (lewy, prawy bok, dół) i micro-USB | twarzą do stołu, bez podpór |
| `stl/back.stl` | pokrywa: kołnierz, 4 słupki dociskające rogi płytki TFT, gniazdo ESP32 | zewnętrzną stroną do stołu, bez podpór |
| `stl/saddle.stl` | siodło obejmy, przykręcane do pokrywy | na boku (tak jak w STL), bez podpór |
| `stl/cap.stl` | górna połowa obejmy | na boku, bez podpór |

Wymiary zewnętrzne obudowy: **91 × 55 × 30 mm**, oś kierownicy 24 mm za pokrywą.
PETG/ASA (słońce, ciepło), 4 obrysy dla obejmy.

## Śruby

- 4× wkręt M3×8 (samogwintujący do plastiku): korpus → pokrywa, 2 u góry, 2 u dołu.
- 2× M3×8 + 2 wtopki M3 (Ø4, dł. ≤6 mm) w siodle: pokrywa → siodło, łby wewnątrz
  obudowy. Bez wtopek: ustaw `insert_d = 2.5` i wkręty samogwintujące.
- 2× M4×16 + 2 nakrętki M4 (wsuwane z boku siodła): zacisk obejmy.
- Guma / taśma ok. 0,5 mm na kierownicę (`bar_clear = 1.0` na średnicy).

## Montaż

1. Płytkę TFT wsuń do korpusu szkłem do okna.
2. Na końce 4 słupków pokrywy przyklej piankę ok. 1 mm (`pillar_gap = 0.5`):
   docisk płytki i tłumienie drgań.
3. ESP32 na podkładkach pokrywy, elementami w stronę TFT, USB do lewej ścianki
   (otwór w korpusie). Przyklej taśmą piankową.
4. Siodło przykręć do pokrywy, zamknij pokrywę, załóż na kierownicę, ustaw kąt
   ekranu obrotem wokół kierownicy i dokręć M4.

## Założenia do sprawdzenia (parametry na górze `mount.scad`)

- `tft_glass_t = 4.0`: grubość wyświetlacza nad płytką. Zmierz suwmiarką.
- `tft_active = 57.6 × 43.2`, wyśrodkowany na szkle (`tft_active_off`).
- 11 mm margines płytki (złącze 14-pin) po prawej (`tft_margin_right`).
- ESP32 `55 × 28.5`, bez długich pinów w stronę pokrywy (`esp_lift = 4`).
  Z fabrycznymi goldpinami w dół: `esp_lift ≈ 11`, wtedy przewody lutuj do pinów
  (na wtyki dupont nie ma miejsca).

`make` generuje STL i rendery.
