# Instrukcje Konfiguracji Clerk + Supabase

## Faza 1: Konfiguracja Clerk Dashboard

### Krok 1: Utwórz Clerk Account i Aplikację

1. Wejdź na https://dashboard.clerk.com
2. Zaloguj się lub utwórz nowe konto
3. Kliknij "Create Application"
4. Wybierz nazwę aplikacji (np. "2square" lub "TriageToDo")
5. Wybierz providers autentykacji:
   - ✅ Email
   - ✅ Google
   - ❌ Apple (dodamy później po otrzymaniu Apple Developer)

### Krok 2: Skonfiguruj Native iOS App

1. W Clerk Dashboard, przejdź do: **Native applications** (w menu bocznym)
2. Kliknij **"Add Native App"**
3. Wybierz **iOS**
4. Podaj dane z Xcode:
   - **App ID Prefix**: Znajdź w Xcode → Signing & Capabilities → Team (10-znakowy kod)
   - **Bundle ID**: `com.dawidstepien.2square` (lub twój Bundle ID z Xcode)
5. Kliknij **Save**

### Krok 3: Skopiuj Publishable Key

1. W Clerk Dashboard, przejdź do: **API Keys**
2. Skopiuj **Publishable Key** (zaczyna się od `pk_test_...` lub `pk_live_...`)
3. Otwórz plik: `2square/Secrets.xcconfig`
4. Zastąp linię:
   ```
   CLERK_PUBLISHABLE_KEY = YOUR_CLERK_PUBLISHABLE_KEY_HERE
   ```
   Swoim kluczem:
   ```
   CLERK_PUBLISHABLE_KEY = pk_test_abc123...
   ```

### Krok 4: Utwórz JWT Template dla Supabase

1. W Clerk Dashboard, przejdź do: **JWT Templates**
2. Kliknij **"New Template"**
3. Podaj nazwę: `supabase`
4. Wybierz **"Custom"** template
5. W sekcji **Claims**, wklej ten JSON:

```json
{
  "aud": "authenticated",
  "exp": {{user.expirationTime}},
  "iat": {{user.createdAt}},
  "iss": "https://YOUR_CLERK_FRONTEND_API.clerk.accounts.dev",
  "sub": "{{user.id}}",
  "user_id": "{{user.id}}",
  "email": "{{user.primaryEmailAddress.emailAddress}}",
  "email_verified": {{user.primaryEmailAddress.verification.status == "verified"}},
  "role": "authenticated"
}
```

**UWAGA:** Zastąp `YOUR_CLERK_FRONTEND_API` swoim Frontend API URL (znajdziesz w API Keys)

6. Ustaw **Token Lifetime**: `3600` sekund (1 godzina)
7. Kliknij **Save**

### Krok 5: Skopiuj JWKS URL

1. W Clerk Dashboard → **API Keys**
2. Znajdź sekcję **"Frontend API"**
3. Skopiuj URL (np. `https://your-app.clerk.accounts.dev`)
4. Dodaj na końcu: `/.well-known/jwks.json`
5. Pełny JWKS URL będzie wyglądał tak:
   ```
   https://your-app.clerk.accounts.dev/.well-known/jwks.json
   ```
6. Zachowaj ten URL - użyjesz go w Supabase

---

## Faza 2: Konfiguracja Supabase Database

### Krok 1: Uruchom SQL Migration

1. Wejdź na https://supabase.com/dashboard
2. Wybierz swój projekt
3. Przejdź do: **SQL Editor** (w menu bocznym)
4. Kliknij **"New Query"**
5. Otwórz plik: `supabase_migration.sql` (znajduje się w katalogu projektu)
6. Skopiuj **całą zawartość** pliku
7. Wklej do SQL Editor w Supabase
8. Kliknij **Run** (lub Cmd+Enter)
9. Sprawdź czy nie ma błędów (powinno pokazać: "Success. No rows returned")

### Krok 2: Zweryfikuj Tabele

1. Przejdź do: **Table Editor** (w menu Supabase)
2. Sprawdź czy powstały tabele:
   - ✅ `user_profiles`
   - ✅ `tasks`
   - ✅ `brain_dumps`
   - ✅ `time_entries`

### Krok 3: Skonfiguruj Clerk JWT w Supabase

1. W Supabase Dashboard, przejdź do: **Authentication → Settings**
2. Przewiń do sekcji **"JWT Settings"**
3. Znajdź opcję **"Custom JWT Provider"** lub **"Third-party Auth"**
4. Enable tę opcję
5. W polu **"JWKS URL"** wklej URL z Clerk (Krok 5 powyżej):
   ```
   https://your-app.clerk.accounts.dev/.well-known/jwks.json
   ```
6. Kliknij **Save**

**ALTERNATYWNIE** (jeśli nie ma opcji Custom JWT Provider):

Możesz użyć Supabase CLI lub ręcznie skonfigurować JWT secret:

1. Pobierz JWKS z Clerk:
   ```bash
   curl https://your-app.clerk.accounts.dev/.well-known/jwks.json
   ```
2. Skonwertuj JWK do PEM format (użyj narzędzia online lub biblioteki)
3. W Supabase Dashboard → Settings → API → JWT Settings
4. Wklej PEM key jako "JWT Secret"

---

## Faza 3: Weryfikacja Konfiguracji

### Test 1: Sprawdź Clerk w iOS

1. Otwórz Xcode
2. Build projekt (Cmd+B)
3. Jeśli zobaczysz błąd o brakującym CLERK_PUBLISHABLE_KEY:
   - Sprawdź czy `Secrets.xcconfig` ma poprawny klucz
   - Sprawdź czy `-square-Info.plist` ma `$(CLERK_PUBLISHABLE_KEY)`
   - Restart Xcode

### Test 2: Sprawdź RLS Policies w Supabase

1. Wejdź do Supabase SQL Editor
2. Uruchom test:
   ```sql
   SELECT auth.user_id();
   ```
3. Powinno zwrócić pusty string (bo nie jesteś zalogowany)
4. Sprawdź czy RLS jest enabled:
   ```sql
   SELECT tablename, rowsecurity FROM pg_tables
   WHERE schemaname = 'public'
   AND tablename IN ('user_profiles', 'tasks', 'brain_dumps', 'time_entries');
   ```
5. Wszystkie tabele powinny mieć `rowsecurity = TRUE`

### Test 3: Verify Indexes

```sql
SELECT
    tablename,
    indexname
FROM pg_indexes
WHERE schemaname = 'public'
ORDER BY tablename, indexname;
```

Powinieneś zobaczyć wszystkie indexy utworzone w migration script.

---

## Faza 4: Associated Domains (Xcode)

### Dodaj Associated Domains Capability

1. Otwórz Xcode
2. Wybierz projekt **2square** w Project Navigator
3. Wybierz target **2square**
4. Przejdź do zakładki **"Signing & Capabilities"**
5. Kliknij **"+ Capability"** (na górze)
6. Szukaj i dodaj: **"Associated Domains"**
7. W sekcji **Associated Domains**, kliknij **"+"**
8. Dodaj wpis:
   ```
   webcredentials:your-app.clerk.accounts.dev
   ```
   (Zastąp `your-app` swoim Frontend API z Clerk Dashboard)

---

## Następne Kroki

Po ukończeniu powyższej konfiguracji, jesteś gotowy do:

1. **Instalacji Clerk iOS SDK** (Faza 2 planu)
2. **Implementacji ClerkAuthService** (Faza 3 planu)
3. **Budowy Supabase Repositories** (Faza 4 planu)

---

## Troubleshooting

### Problem: "CLERK_PUBLISHABLE_KEY not found"
**Rozwiązanie:**
1. Sprawdź `Secrets.xcconfig` - czy klucz jest poprawnie skopiowany?
2. Sprawdź `-square-Info.plist` - czy ma `$(CLERK_PUBLISHABLE_KEY)`?
3. Clean Build Folder (Cmd+Shift+K) i rebuild

### Problem: "JWT validation failed" w Supabase
**Rozwiązanie:**
1. Sprawdź czy JWKS URL w Supabase jest poprawny
2. Zweryfikuj JWT template w Clerk - czy ma wszystkie required claims?
3. Test JWT w https://jwt.io - wklej token i sprawdź payload

### Problem: "RLS policy violation"
**Rozwiązanie:**
1. Sprawdź czy `auth.user_id()` function istnieje:
   ```sql
   SELECT routine_name FROM information_schema.routines
   WHERE routine_schema = 'auth' AND routine_name = 'user_id';
   ```
2. Jeśli nie istnieje, uruchom ponownie SQL migration
3. Sprawdź czy JWT zawiera `user_id` claim

### Problem: Associated Domains nie działa
**Rozwiązanie:**
1. Sprawdź Bundle ID - czy jest taki sam jak w Clerk Dashboard?
2. Sprawdź Team ID - czy jest poprawny?
3. Sprawdź URL - czy `webcredentials:` nie ma `https://`?
4. Clean, rebuild, restart device/simulator

---

## Checklist: Gotowość do Implementacji

Przed przejściem do Fazy 2 (kod), upewnij się że:

- [ ] Masz konto Clerk i utworzoną aplikację
- [ ] Masz Clerk Publishable Key w `Secrets.xcconfig`
- [ ] Utworzyłeś JWT Template "supabase" w Clerk
- [ ] Uruchomiłeś SQL migration w Supabase
- [ ] Tabele `user_profiles`, `tasks`, `brain_dumps`, `time_entries` istnieją
- [ ] RLS policies są enabled na wszystkich tabelach
- [ ] Skonfigurowałeś Clerk JWKS URL w Supabase
- [ ] Dodałeś Associated Domains capability w Xcode
- [ ] Projekt się buduje bez błędów (Cmd+B)

Gdy wszystkie checkboxy są ✅, możemy przejść do **Fazy 2: Instalacja Clerk iOS SDK**!
