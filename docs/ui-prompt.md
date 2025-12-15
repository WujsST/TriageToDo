### **Prompt dla generatora UI (np. Antigravity, v0)**

**Projekt:** Aplikacja mobilna TriageToDo (dla iOS)

**Główna idea:** Minimalistyczna aplikacja do zarządzania zadaniami, która pomaga użytkownikowi skupić się na 1-5 priorytetach. Kluczowa jest unikalna, satysfakcjonująca interakcja i poczucie "lekkości".

---

#### **Ekran Główny (Main View)**

1.  **Układ Ogólny:**
    *   Całkowicie minimalistyczny, dużo białej przestrzeni.
    *   Tło: Czysta biel (`#FFFFFF`).
    *   Na środku ekranu, wyśrodkowana w pionie, znajduje się lista **3 do 5 zadań**.

2.  **Elementy Listy Zadań:**
    *   Każdy element listy to pojedyncza linia tekstu z kwadratem po lewej stronie.
    *   **Tekst zadania:** Czysta, bezszeryfowa czcionka (podobna do Satoshi lub SF Pro). Kolor czarny.
    *   **Kwadrat Interakcji (kluczowy element!):**
        *   **Stan 1 (Nowe):** Pusty kwadrat z obramowaniem (`⬜`).
        *   **Stan 2 (W toku):** Po pierwszym kliknięciu, kwadrat wypełnia się **po przekątnej**, tworząc w połowie wypełniony trójkąt (`◩`). Wypełnienie w kolorze akcentującym.
        *   **Stan 3 (Ukończone):** Po drugim kliknięciu, kwadrat wypełnia się całkowicie (`◼`). Kolor wypełnienia to kolor akcentujący.
    *   **Interakcja z zadaniem:** Długie przytrzymanie zadania aktywuje tryb edycji (zmiana kolejności, usunięcie).

3.  **Nawigacja:**
    *   W prawym górnym rogu ekranu znajduje się minimalistyczna ikona **trzech kropek** (`...`) w kolorze szarym. Prowadzi do menu.

4.  **Pływający Przycisk Akcji (FAB):**
    *   W prawym dolnym rogu ekranu.
    *   Okrągły przycisk w kolorze akcentującym (`#00745E`).
    *   Wewnątrz przycisku znajduje się **wektorowa ikona mikrofonu** w kolorze białym.

---

#### **Menu Boczne (Side Menu)**

*   Wysuwa się z prawej strony po kliknięciu ikony trzech kropek.
*   Tło: Białe.
*   Prosta lista opcji:
    *   "Archiwum Notatek"
    *   "Ustawienia"
    *   Każda opcja to tekst z ikoną po lewej stronie.

---

**Podsumowanie Stylu:**

*   **Paleta Kolorów:** Głównie biel, czerń (dla tekstu) i jeden mocny kolor akcentujący (`#00745E`).
*   **Typografia:** Nowoczesna, czytelna, bezszeryfowa.
*   **Feeling:** Przewiewny, spokojny, skupiony, premium. Inspiracja: "The Minimalist".
