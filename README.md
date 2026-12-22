# Obudowa TFT 2,8" + ESP32 na kierownicę Kukirin G4

Model OpenSCAD (`mount.scad`) obudowy wyświetlacza z `../KukirinVESC0`:
TFT 2,8" ILI9341 + dotyk XPT2046 i ESP32 DevKit 30 pin, przylutowane na stałe do
płytki PCB z `../SakuraVESC-pcb`. Ekran poziomo, uszczelka pokrywy, bez otworu USB,
jedna obejma na kierownicę Ø31 mm.

![złożenie](renders/assembly.png)
![rozstrzelony](renders/exploded.png)

## Części

| Plik | Co to | Druk |
|---|---|---|
| `stl/test.stl` | niska ramka do przymiarki TFT, **wydrukować najpierw** | twarzą do stołu |
| `stl/front.stl` | korpus: okno, rowek uszczelki, 5 otworów na kable u dołu | twarzą do stołu, bez podpór |
| `stl/back.stl` | pokrywa: kołnierz, 4 słupki na płytkę PCB | zewnętrzną stroną do stołu, bez podpór |
| `stl/saddle.stl`, `stl/cap.stl` | obejma | na boku (tak jak w STL), bez podpór |

Wymiary: **108 × 61 × 29 mm** (72 mm z uszami śrub). PETG/ASA, min. 4 obrysy.

## Materiały

- 6× wkręt M3×12: pokrywa → korpus (poza linią uszczelki).
- 4× wkręt M3×6 + podkładka M3 **Ø7**: mocują TFT za krawędź płytki, obok niej.
  Mniejsze podkładki za słabo trzymają brzeg TFT, większe nie mieszczą się przy ścianie.
- 2× M3×8 z łbem stożkowym + 2 wtopki M3 (Ø4, dł. ≤6 mm): pokrywa → siodło.
- 2× M4×16 + 2 nakrętki M4: zacisk obejmy.
- Sznur silikonowy / gumowy **Ø2 mm**, ok. 32 cm (rowek 2,3 × 1,5 mm).
- Płytka PCB SakuraVESC 66 × 50 × 1,6 mm (`../SakuraVESC-pcb`) z elementami.
- Pianka 1 mm (słupki), pianka 5 mm (między TFT a płytką), silikon neutralny.

## Montaż

1. Polutuj elementy, ESP32 i TFT według `../SakuraVESC-pcb/README.md` (kolejność,
   testy, zworki). Piny ESP32 od strony TFT maks. 1,5 mm, zaklejone kaptonem.
2. Między TFT a płytką PCB ma być **5 mm odstępu** (na czas lutowania włóż
   przekładkę 5 mm). Pod wolny lewy koniec wklej piankę 5 mm.
3. Wokół okna połóż cienki pasek silikonu lub pianki, wsuń stos do korpusu, przykręć 4 wkrętami.
4. Kable przełóż przez otwory, ściągnij opaską od środka (nie wyrwie się), przylutuj
   od strony ESP32. Otwory uszczelnij silikonem neutralnym, nieużywane zaślep.
   Przydział otworów jest w tabeli niżej.
5. Siodło przykręć do pokrywy (kropla silikonu pod łby), włóż sznur w rowek, zamknij
   pokrywę, dokręcaj na krzyż.

### Otwory na kable

Od lewej, patrząc na ekran (x w układzie `mount.scad`, X na PCB od lewej krawędzi płytki):

| x | X na PCB | Średnica | Kabel |
|---|---|---|---|
| −32 | −7,8 | 5 mm | buzzer |
| −12 | 12,2 | 7 mm | główny, 8 żył |
| 10 | 34,2 | 5 mm | manetka |
| 20 | 44,2 | 5 mm | obie klamki razem |
| 30 | 54,2 | 5 mm | przełącznik |

## Układ współrzędnych

`mount.scad` opisuje x w prawo i z od patrzącego, czyli układ lewoskrętny. Wynik jest
dlatego odbijany raz, na końcu pliku (`mirror([1, 0, 0]) wynik();`), i w plikach STL x ma
przeciwny znak. Pokrywy (`back`) i korpusy (`front`) wydrukowane przed tą poprawką mają
otwory na kable po złej stronie; pokrywę trzeba wydrukować od nowa.

## Do potwierdzenia (parametry na górze `mount.scad`)

- `win_cx_left`, `win`: szeroki czarny margines szyby ma być po stronie złącza 14 pin.
  Jeśli jest po przeciwnej, zmierzyć okno od nowa przed drukiem.
- `esp_pcb`, `esp_comp_h`: typowy DevKit 30 pin, sprawdzić po zakupie.
- `cables`: średnice kabli przyjęte (7 mm główny, 4× 5 mm); sprawdzić, czy oba kable
  klamek mieszczą się razem w otworze 5 mm.
- `bar_d = 31`: średnica kierownicy.

`make` generuje STL i rendery, `make check` sprawdza kolizje.
