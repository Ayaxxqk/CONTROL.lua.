local L, setLanguage, showLanguageSelect
do
--[[ ===================================================================
    CONTROL X 4.0 - SPRACHMODUL
    Dieses Modul kommt VOR den restlichen Code (ganz oben einfügen).
    Enthält: 11 Sprachen, Übersetzungsfunktion L(key), Sprachauswahl
    =================================================================== ]]

local LANG_DEFAULT = "de"
local CurrentLanguage = LANG_DEFAULT

-- Verfügbare Sprachen (Reihenfolge = Reihenfolge im Auswahlfenster)
local LANGUAGES = {
    { Code = "de", Name = "Deutsch" },
    { Code = "en", Name = "English" },
    { Code = "es", Name = "Español" },
    { Code = "fr", Name = "Français" },
    { Code = "it", Name = "Italiano" },
    { Code = "pt", Name = "Português" },
    { Code = "ru", Name = "Русский" },
    { Code = "tr", Name = "Türkçe" },
    { Code = "pl", Name = "Polski" },
    { Code = "ja", Name = "日本語" },
    { Code = "ko", Name = "한국어" },
}

-- Übersetzungstabelle: Schlüssel -> Text je Sprache
local Translations = {
    -- Tabs
    Tab_Dashboard = { de = "Dashboard", en = "Dashboard", es = "Panel", fr = "Tableau de bord", it = "Pannello", pt = "Painel", ru = "Панель", tr = "Gösterge", pl = "Panel", ja = "ダッシュボード", ko = "대시보드" },
    Tab_Information = { de = "Information", en = "Information", es = "Información", fr = "Informations", it = "Informazioni", pt = "Informações", ru = "Информация", tr = "Bilgi", pl = "Informacje", ja = "情報", ko = "정보" },
    Tab_Movement = { de = "Bewegung", en = "Movement", es = "Movimiento", fr = "Déplacement", it = "Movimento", pt = "Movimento", ru = "Движение", tr = "Hareket", pl = "Ruch", ja = "移動", ko = "이동" },
    Tab_Jump = { de = "Sprung", en = "Jump", es = "Salto", fr = "Saut", it = "Salto", pt = "Pulo", ru = "Прыжок", tr = "Zıplama", pl = "Skok", ja = "ジャンプ", ko = "점프" },
    Tab_PlayerBrowser = { de = "Spieler", en = "Player Browser", es = "Explorar jugadores", fr = "Joueurs", it = "Giocatori", pt = "Jogadores", ru = "Игроки", tr = "Oyuncular", pl = "Gracze", ja = "プレイヤー", ko = "플레이어" },
    Tab_Character = { de = "Charakter", en = "Character", es = "Personaje", fr = "Personnage", it = "Personaggio", pt = "Personagem", ru = "Персонаж", tr = "Karakter", pl = "Postać", ja = "キャラクター", ko = "캐릭터" },
    Tab_HitboxDebugger = { de = "Hitbox-Debug", en = "Hitbox Debugger", es = "Depurar hitbox", fr = "Débogueur de hitbox", it = "Debug hitbox", pt = "Depurador de hitbox", ru = "Отладка хитбоксов", tr = "Hitbox hata ayıklayıcı", pl = "Debugger hitboxów", ja = "ヒットボックス", ko = "히트박스 디버그" },
    Tab_Camera = { de = "Kamera", en = "Camera", es = "Cámara", fr = "Caméra", it = "Camera", pt = "Câmera", ru = "Камера", tr = "Kamera", pl = "Kamera", ja = "カメラ", ko = "카메라" },
    Tab_Visuals = { de = "Visuals", en = "Visuals", es = "Visuales", fr = "Visuels", it = "Grafica", pt = "Visuais", ru = "Визуал", tr = "Görseller", pl = "Wizualne", ja = "表示", ko = "시각 효과" },
    Tab_Accessories = { de = "Zubehör", en = "Accessories", es = "Accesorios", fr = "Accessoires", it = "Accessori", pt = "Acessórios", ru = "Аксессуары", tr = "Aksesuarlar", pl = "Akcesoria", ja = "アクセサリー", ko = "액세서리" },
    Tab_World = { de = "Welt", en = "World", es = "Mundo", fr = "Monde", it = "Mondo", pt = "Mundo", ru = "Мир", tr = "Dünya", pl = "Świat", ja = "ワールド", ko = "월드" },
    Tab_Lighting = { de = "Licht", en = "Lighting", es = "Iluminación", fr = "Éclairage", it = "Illuminazione", pt = "Iluminação", ru = "Освещение", tr = "Aydınlatma", pl = "Oświetlenie", ja = "ライティング", ko = "조명" },
    Tab_Performance = { de = "Leistung", en = "Performance", es = "Rendimiento", fr = "Performance", it = "Prestazioni", pt = "Desempenho", ru = "Производительность", tr = "Performans", pl = "Wydajność", ja = "パフォーマンス", ko = "성능" },
    Tab_Diagnostics = { de = "Diagnose", en = "Diagnostics", es = "Diagnóstico", fr = "Diagnostic", it = "Diagnostica", pt = "Diagnóstico", ru = "Диагностика", tr = "Tanılama", pl = "Diagnostyka", ja = "診断", ko = "진단" },
    Tab_Settings = { de = "Einstellungen", en = "Settings", es = "Ajustes", fr = "Paramètres", it = "Impostazioni", pt = "Configurações", ru = "Настройки", tr = "Ayarlar", pl = "Ustawienia", ja = "設定", ko = "설정" },

    -- Allgemeine Oberfläche
    Language_Title = { de = "Sprache wählen", en = "Choose language", es = "Elige el idioma", fr = "Choisir la langue", it = "Scegli la lingua", pt = "Escolha o idioma", ru = "Выберите язык", tr = "Dil seçin", pl = "Wybierz język", ja = "言語を選択", ko = "언어 선택" },
    Language_Confirm = { de = "Weiter", en = "Continue", es = "Continuar", fr = "Continuer", it = "Continua", pt = "Continuar", ru = "Продолжить", tr = "Devam", pl = "Dalej", ja = "次へ", ko = "계속" },
    Common_Enabled = { de = "Aktiviert", en = "Enabled", es = "Activado", fr = "Activé", it = "Attivato", pt = "Ativado", ru = "Включено", tr = "Etkin", pl = "Włączone", ja = "有効", ko = "사용" },
    Common_Disabled = { de = "Deaktiviert", en = "Disabled", es = "Desactivado", fr = "Désactivé", it = "Disattivato", pt = "Desativado", ru = "Выключено", tr = "Devre dışı", pl = "Wyłączone", ja = "無効", ko = "사용 안 함" },
    Common_Reset = { de = "Zurücksetzen", en = "Reset", es = "Restablecer", fr = "Réinitialiser", it = "Ripristina", pt = "Redefinir", ru = "Сбросить", tr = "Sıfırla", pl = "Resetuj", ja = "リセット", ko = "초기화" },
    Common_ResetAll = { de = "Alles zurücksetzen", en = "Reset all", es = "Restablecer todo", fr = "Tout réinitialiser", it = "Ripristina tutto", pt = "Redefinir tudo", ru = "Сбросить всё", tr = "Tümünü sıfırla", pl = "Resetuj wszystko", ja = "すべてリセット", ko = "모두 초기화" },
    Common_OK = { de = "OK", en = "OK", es = "OK", fr = "OK", it = "OK", pt = "OK", ru = "OK", tr = "Tamam", pl = "OK", ja = "OK", ko = "확인" },
    Common_Error = { de = "Fehler", en = "Error", es = "Error", fr = "Erreur", it = "Errore", pt = "Erro", ru = "Ошибка", tr = "Hata", pl = "Błąd", ja = "エラー", ko = "오류" },
    Common_Status = { de = "Status", en = "Status", es = "Estado", fr = "Statut", it = "Stato", pt = "Status", ru = "Статус", tr = "Durum", pl = "Status", ja = "状態", ko = "상태" },
    Common_Walkspeed = { de = "WalkSpeed", en = "WalkSpeed", es = "Velocidad", fr = "Vitesse de marche", it = "Velocità", pt = "Velocidade", ru = "Скорость", tr = "Yürüme hızı", pl = "Prędkość", ja = "移動速度", ko = "이동 속도" },
    Common_JumpPower = { de = "JumpPower", en = "JumpPower", es = "Potencia de salto", fr = "Puissance de saut", it = "Potenza salto", pt = "Potência do pulo", ru = "Сила прыжка", tr = "Zıplama gücü", pl = "Siła skoku", ja = "ジャンプ力", ko = "점프력" },
    Common_Sprint = { de = "Sprint", en = "Sprint", es = "Sprint", fr = "Sprint", it = "Sprint", pt = "Sprint", ru = "Спринт", tr = "Koşu", pl = "Sprint", ja = "スプリント", ko = "스프린트" },
    Common_Spectate = { de = "Spectate", en = "Spectate", es = "Observar", fr = "Observer", it = "Osserva", pt = "Observar", ru = "Наблюдать", tr = "İzle", pl = "Obserwuj", ja = "観戦", ko = "관전" },
    Common_Close = { de = "Schließen", en = "Close", es = "Cerrar", fr = "Fermer", it = "Chiudi", pt = "Fechar", ru = "Закрыть", tr = "Kapat", pl = "Zamknij", ja = "閉じる", ko = "닫기" },
    Common_Minimize = { de = "Minimieren", en = "Minimize", es = "Minimizar", fr = "Réduire", it = "Riduci", pt = "Minimizar", ru = "Свернуть", tr = "Küçült", pl = "Minimalizuj", ja = "最小化", ko = "최소화" },
    Common_Maximize = { de = "Maximieren", en = "Maximize", es = "Maximizar", fr = "Agrandir", it = "Ingrandisci", pt = "Maximizar", ru = "Развернуть", tr = "Büyüt", pl = "Maksymalizuj", ja = "最大化", ko = "최대화" },
    Common_Restore = { de = "Wiederherstellen", en = "Restore", es = "Restaurar", fr = "Restaurer", it = "Ripristina", pt = "Restaurar", ru = "Восстановить", tr = "Geri yükle", pl = "Przywróć", ja = "元に戻す", ko = "복원" },
    Common_Loaded = { de = "CONTROL X 4.0 geladen", en = "CONTROL X 4.0 loaded", es = "CONTROL X 4.0 cargado", fr = "CONTROL X 4.0 chargé", it = "CONTROL X 4.0 caricato", pt = "CONTROL X 4.0 carregado", ru = "CONTROL X 4.0 загружен", tr = "CONTROL X 4.0 yüklendi", pl = "CONTROL X 4.0 załadowany", ja = "CONTROL X 4.0 読み込み完了", ko = "CONTROL X 4.0 로드됨" },
}

-- ===== ÜBERSETZUNGEN ALLER MENÜTEXTE =====
local UI_TEXTS = {
    ["Account-Alter (Tage)"] = { de = "Account-Alter (Tage)", en = "Account age (days)", es = "Antigüedad de la cuenta (días)", fr = "Ancienneté du compte (jours)", it = "Età account (giorni)", pt = "Idade da conta (dias)", ru = "Возраст аккаунта (дней)", tr = "Hesap yaşı (gün)", pl = "Wiek konta (dni)", ja = "アカウント経過日数", ko = "계정 나이(일)" },
    ["Aktuell"] = { de = "Aktuell", en = "Current", es = "Actual", fr = "Actuel", it = "Attuale", pt = "Atual", ru = "Текущее", tr = "Güncel", pl = "Aktualne", ja = "現在", ko = "현재" },
    ["Alle Einstellungen zurückgesetzt"] = { de = "Alle Einstellungen zurückgesetzt", en = "All settings reset", es = "Todos los ajustes restablecidos", fr = "Tous les paramètres réinitialisés", it = "Tutte le impostazioni ripristinate", pt = "Todas as configurações redefinidas", ru = "Все настройки сброшены", tr = "Tüm ayarlar sıfırlandı", pl = "Wszystkie ustawienia zresetowane", ja = "すべての設定をリセットしました", ko = "모든 설정이 초기화됨" },
    ["Alle Einstellungen zurücksetzen"] = { de = "Alle Einstellungen zurücksetzen", en = "Reset all settings", es = "Restablecer todos los ajustes", fr = "Réinitialiser tous les paramètres", it = "Ripristina tutte le impostazioni", pt = "Redefinir todas as configurações", ru = "Сбросить все настройки", tr = "Tüm ayarları sıfırla", pl = "Resetuj wszystkie ustawienia", ja = "すべての設定をリセット", ko = "모든 설정 초기화" },
    ["Alle Werte zurückgesetzt"] = { de = "Alle Werte zurückgesetzt", en = "All values reset", es = "Todos los valores restablecidos", fr = "Toutes les valeurs réinitialisées", it = "Tutti i valori ripristinati", pt = "Todos os valores redefinidos", ru = "Все значения сброшены", tr = "Tüm değerler sıfırlandı", pl = "Wszystkie wartości zresetowane", ja = "すべての値をリセットしました", ko = "모든 값이 초기화됨" },
    ["Alles zurücksetzen"] = { de = "Alles zurücksetzen", en = "Reset all", es = "Restablecer todo", fr = "Tout réinitialiser", it = "Ripristina tutto", pt = "Redefinir tudo", ru = "Сбросить всё", tr = "Tümünü sıfırla", pl = "Resetuj wszystko", ja = "すべてリセット", ko = "모두 초기화" },
    ["Anker verankert"] = { de = "Anker verankert", en = "Anchored", es = "Anclado", fr = "Ancré", it = "Ancorato", pt = "Ancorado", ru = "Закреплён", tr = "Sabitlendi", pl = "Zakotwiczony", ja = "固定", ko = "고정됨" },
    ["Anzahl am Charakter"] = { de = "Anzahl am Charakter", en = "Count on character", es = "Cantidad en el personaje", fr = "Nombre sur le personnage", it = "Numero sul personaggio", pt = "Quantidade no personagem", ru = "Количество на персонаже", tr = "Karakterdeki sayı", pl = "Liczba na postaci", ja = "キャラクター上の数", ko = "캐릭터의 개수" },
    ["Anzeige"] = { de = "Anzeige", en = "Display", es = "Pantalla", fr = "Affichage", it = "Visualizzazione", pt = "Exibição", ru = "Отображение", tr = "Görüntü", pl = "Wyświetlanie", ja = "表示", ko = "표시" },
    ["Anzeigename"] = { de = "Anzeigename", en = "Display name", es = "Nombre visible", fr = "Nom affiché", it = "Nome visualizzato", pt = "Nome de exibição", ru = "Отображаемое имя", tr = "Görünen ad", pl = "Nazwa wyświetlana", ja = "表示名", ko = "표시 이름" },
    ["Ausgewählter Spieler"] = { de = "Ausgewählter Spieler", en = "Selected player", es = "Jugador seleccionado", fr = "Joueur sélectionné", it = "Giocatore selezionato", pt = "Jogador selecionado", ru = "Выбранный игрок", tr = "Seçilen oyuncu", pl = "Wybrany gracz", ja = "選択中のプレイヤー", ko = "선택한 플레이어" },
    ["Auswahl"] = { de = "Auswahl", en = "Selection", es = "Selección", fr = "Sélection", it = "Selezione", pt = "Seleção", ru = "Выбор", tr = "Seçim", pl = "Wybór", ja = "選択", ko = "선택" },
    ["Benachrichtigungen anzeigen"] = { de = "Benachrichtigungen anzeigen", en = "Show notifications", es = "Mostrar notificaciones", fr = "Afficher les notifications", it = "Mostra notifiche", pt = "Mostrar notificações", ru = "Показывать уведомления", tr = "Bildirimleri göster", pl = "Pokazuj powiadomienia", ja = "通知を表示", ko = "알림 표시" },
    ["Benutzername"] = { de = "Benutzername", en = "Username", es = "Nombre de usuario", fr = "Nom d"utilisateur", it = "Nome utente", pt = "Nome de usuário", ru = "Имя пользователя", tr = "Kullanıcı adı", pl = "Nazwa użytkownika", ja = "ユーザー名", ko = "사용자 이름" },
    ["Bitte zuerst einen Spieler wählen"] = { de = "Bitte zuerst einen Spieler wählen", en = "Please select a player first", es = "Selecciona primero un jugador", fr = "Veuillez d"abord choisir un joueur", it = "Seleziona prima un giocatore", pt = "Selecione primeiro um jogador", ru = "Сначала выберите игрока", tr = "Önce bir oyuncu seçin", pl = "Najpierw wybierz gracza", ja = "先にプレイヤーを選択してください", ko = "먼저 플레이어를 선택하세요" },
    ["Brightness"] = { de = "Brightness", en = "Brightness", es = "Brillo", fr = "Luminosité", it = "Luminosità", pt = "Brilho", ru = "Яркость", tr = "Parlaklık", pl = "Jasność", ja = "明るさ", ko = "밝기" },
    ["Brightness (live)"] = { de = "Brightness (live)", en = "Brightness (live)", es = "Brillo (en vivo)", fr = "Luminosité (en direct)", it = "Luminosità (in tempo reale)", pt = "Brilho (ao vivo)", ru = "Яркость (живая)", tr = "Parlaklık (canlı)", pl = "Jasność (na żywo)", ja = "明るさ（リアルタイム）", ko = "밝기(실시간)" },
    ["Charakter"] = { de = "Charakter", en = "Character", es = "Personaje", fr = "Personnage", it = "Personaggio", pt = "Personagem", ru = "Персонаж", tr = "Karakter", pl = "Postać", ja = "キャラクター", ko = "캐릭터" },
    ["Charakter-Bounds zeigen"] = { de = "Charakter-Bounds zeigen", en = "Show character bounds", es = "Mostrar límites del personaje", fr = "Afficher les limites du personnage", it = "Mostra limiti personaggio", pt = "Mostrar limites do personagem", ru = "Показать границы персонажа", tr = "Karakter sınırlarını göster", pl = "Pokaż granice postaci", ja = "キャラクターの範囲を表示", ko = "캐릭터 경계 표시" },
    ["Debug-Informationen"] = { de = "Debug-Informationen", en = "Debug information", es = "Información de depuración", fr = "Informations de débogage", it = "Informazioni di debug", pt = "Informações de depuração", ru = "Отладочная информация", tr = "Hata ayıklama bilgisi", pl = "Informacje debugowania", ja = "デバッグ情報", ko = "디버그 정보" },
    ["Debug-Overlay (FPS, Position, Ping)"] = { de = "Debug-Overlay (FPS, Position, Ping)", en = "Debug overlay (FPS, position, ping)", es = "Superposición de depuración (FPS, posición, ping)", fr = "Superposition de débogage (FPS, position, ping)", it = "Overlay di debug (FPS, posizione, ping)", pt = "Sobreposição de depuração (FPS, posição, ping)", ru = "Отладочный оверлей (FPS, позиция, пинг)", tr = "Hata ayıklama katmanı (FPS, konum, ping)", pl = "Nakładka debugowania (FPS, pozycja, ping)", ja = "デバッグオーバーレイ（FPS・位置・Ping）", ko = "디버그 오버레이(FPS, 위치, 핑)" },
    ["Details"] = { de = "Details", en = "Details", es = "Detalles", fr = "Détails", it = "Dettagli", pt = "Detalhes", ru = "Подробности", tr = "Ayrıntılar", pl = "Szczegóły", ja = "詳細", ko = "세부 정보" },
    ["Diagnostik"] = { de = "Diagnostik", en = "Diagnostics", es = "Diagnóstico", fr = "Diagnostic", it = "Diagnostica", pt = "Diagnóstico", ru = "Диагностика", tr = "Tanılama", pl = "Diagnostyka", ja = "診断", ko = "진단" },
    ["Einträge"] = { de = "Einträge", en = "Entries", es = "Entradas", fr = "Entrées", it = "Voci", pt = "Entradas", ru = "Записи", tr = "Girdiler", pl = "Wpisy", ja = "エントリ", ko = "항목" },
    ["Entfernung"] = { de = "Entfernung", en = "Distance", es = "Distancia", fr = "Distance", it = "Distanza", pt = "Distância", ru = "Расстояние", tr = "Mesafe", pl = "Odległość", ja = "距離", ko = "거리" },
    ["Ergebnis"] = { de = "Ergebnis", en = "Result", es = "Resultado", fr = "Résultat", it = "Risultato", pt = "Resultado", ru = "Результат", tr = "Sonuç", pl = "Wynik", ja = "結果", ko = "결과" },
    ["Fehler"] = { de = "Fehler", en = "Error", es = "Error", fr = "Erreur", it = "Errore", pt = "Erro", ru = "Ошибка", tr = "Hata", pl = "Błąd", ja = "エラー", ko = "오류" },
    ["Fehler im Protokoll"] = { de = "Fehler im Protokoll", en = "Errors in log", es = "Errores en el registro", fr = "Erreurs dans le journal", it = "Errori nel registro", pt = "Erros no registro", ru = "Ошибки в журнале", tr = "Günlükteki hatalar", pl = "Błędy w dzienniku", ja = "ログ内のエラー", ko = "로그의 오류" },
    ["Fehler leeren"] = { de = "Fehler leeren", en = "Clear errors", es = "Borrar errores", fr = "Effacer les erreurs", it = "Cancella errori", pt = "Limpar erros", ru = "Очистить ошибки", tr = "Hataları temizle", pl = "Wyczyść błędy", ja = "エラーを消去", ko = "오류 지우기" },
    ["Fenster"] = { de = "Fenster", en = "Window", es = "Ventana", fr = "Fenêtre", it = "Finestra", pt = "Janela", ru = "Окно", tr = "Pencere", pl = "Okno", ja = "ウィンドウ", ko = "창" },
    ["Fenster zentrieren und normal setzen"] = { de = "Fenster zentrieren und normal setzen", en = "Center and reset window", es = "Centrar y restablecer la ventana", fr = "Centrer et réinitialiser la fenêtre", it = "Centra e ripristina la finestra", pt = "Centralizar e redefinir a janela", ru = "Центрировать и сбросить окно", tr = "Pencereyi ortala ve sıfırla", pl = "Wyśrodkuj i zresetuj okno", ja = "ウィンドウを中央に戻す", ko = "창 가운데 정렬 및 초기화" },
    ["Field of View"] = { de = "Field of View", en = "Field of View", es = "Campo de visión", fr = "Champ de vision", it = "Campo visivo", pt = "Campo de visão", ru = "Поле зрения", tr = "Görüş alanı", pl = "Pole widzenia", ja = "視野角", ko = "시야각" },
    ["FOV (live)"] = { de = "FOV (live)", en = "FOV (live)", es = "FOV (en vivo)", fr = "FOV (en direct)", it = "FOV (in tempo reale)", pt = "FOV (ao vivo)", ru = "FOV (живой)", tr = "FOV (canlı)", pl = "FOV (na żywo)", ja = "FOV（リアルタイム）", ko = "FOV(실시간)" },
    ["FPS"] = { de = "FPS", en = "FPS", es = "FPS", fr = "FPS", it = "FPS", pt = "FPS", ru = "FPS", tr = "FPS", pl = "FPS", ja = "FPS", ko = "FPS" },
    ["Frame-Zeit"] = { de = "Frame-Zeit", en = "Frame time", es = "Tiempo de fotograma", fr = "Temps d"image", it = "Tempo di frame", pt = "Tempo de quadro", ru = "Время кадра", tr = "Kare süresi", pl = "Czas klatki", ja = "フレーム時間", ko = "프레임 시간" },
    ["Fadenkreuz"] = { de = "Fadenkreuz", en = "Crosshair", es = "Mira", fr = "Viseur", it = "Mirino", pt = "Mira", ru = "Прицел", tr = "Nişangah", pl = "Celownik", ja = "照準", ko = "십자선" },
    ["Funktionstests"] = { de = "Funktionstests", en = "Function tests", es = "Pruebas de funciones", fr = "Tests de fonctions", it = "Test delle funzioni", pt = "Testes de funções", ru = "Тесты функций", tr = "İşlev testleri", pl = "Testy funkcji", ja = "機能テスト", ko = "기능 테스트" },
    ["Gesamtgröße"] = { de = "Gesamtgröße", en = "Total size", es = "Tamaño total", fr = "Taille totale", it = "Dimensione totale", pt = "Tamanho total", ru = "Общий размер", tr = "Toplam boyut", pl = "Całkowity rozmiar", ja = "合計サイズ", ko = "전체 크기" },
    ["Geschwindigkeit"] = { de = "Geschwindigkeit", en = "Speed", es = "Velocidad", fr = "Vitesse", it = "Velocità", pt = "Velocidade", ru = "Скорость", tr = "Hız", pl = "Prędkość", ja = "速度", ko = "속도" },
    ["Gravitation"] = { de = "Gravitation", en = "Gravity", es = "Gravedad", fr = "Gravité", it = "Gravità", pt = "Gravidade", ru = "Гравитация", tr = "Yerçekimi", pl = "Grawitacja", ja = "重力", ko = "중력" },
    ["Gravitation (live)"] = { de = "Gravitation (live)", en = "Gravity (live)", es = "Gravedad (en vivo)", fr = "Gravité (en direct)", it = "Gravità (in tempo reale)", pt = "Gravidade (ao vivo)", ru = "Гравитация (живая)", tr = "Yerçekimi (canlı)", pl = "Grawitacja (na żywo)", ja = "重力（リアルタイム）", ko = "중력(실시간)" },
    ["Größe"] = { de = "Größe", en = "Size", es = "Tamaño", fr = "Taille", it = "Dimensione", pt = "Tamanho", ru = "Размер", tr = "Boyut", pl = "Rozmiar", ja = "サイズ", ko = "크기" },
    ["Hinweis"] = { de = "Hinweis", en = "Note", es = "Nota", fr = "Remarque", it = "Nota", pt = "Nota", ru = "Примечание", tr = "Not", pl = "Uwaga", ja = "メモ", ko = "참고" },
    ["Humanoid-Status"] = { de = "Humanoid-Status", en = "Humanoid state", es = "Estado del Humanoid", fr = "État du Humanoid", it = "Stato dell"Humanoid", pt = "Estado do Humanoid", ru = "Состояние Humanoid", tr = "Humanoid durumu", pl = "Stan Humanoid", ja = "Humanoidの状態", ko = "Humanoid 상태" },
    ["Info"] = { de = "Info", en = "Info", es = "Info", fr = "Infos", it = "Info", pt = "Info", ru = "Инфо", tr = "Bilgi", pl = "Info", ja = "情報", ko = "정보" },
    ["Job-ID"] = { de = "Job-ID", en = "Job ID", es = "ID de trabajo", fr = "ID de tâche", it = "ID del job", pt = "ID do job", ru = "ID задания", tr = "İş kimliği", pl = "ID zadania", ja = "ジョブID", ko = "작업 ID" },
    ["Jump zurückgesetzt"] = { de = "Jump zurückgesetzt", en = "Jump reset", es = "Salto restablecido", fr = "Saut réinitialisé", it = "Salto ripristinato", pt = "Pulo redefinido", ru = "Прыжок сброшен", tr = "Zıplama sıfırlandı", pl = "Skok zresetowany", ja = "ジャンプをリセットしました", ko = "점프 초기화됨" },
    ["Jump zurücksetzen"] = { de = "Jump zurücksetzen", en = "Reset jump", es = "Restablecer salto", fr = "Réinitialiser le saut", it = "Ripristina salto", pt = "Redefinir pulo", ru = "Сбросить прыжок", tr = "Zıplamayı sıfırla", pl = "Resetuj skok", ja = "ジャンプをリセット", ko = "점프 초기화" },
    ["JumpHeight"] = { de = "JumpHeight", en = "JumpHeight", es = "Altura de salto", fr = "Hauteur de saut", it = "Altezza salto", pt = "Altura do pulo", ru = "Высота прыжка", tr = "Zıplama yüksekliği", pl = "Wysokość skoku", ja = "ジャンプの高さ", ko = "점프 높이" },
    ["JumpPower"] = { de = "JumpPower", en = "JumpPower", es = "Potencia de salto", fr = "Puissance de saut", it = "Potenza salto", pt = "Potência do pulo", ru = "Сила прыжка", tr = "Zıplama gücü", pl = "Siła skoku", ja = "ジャンプ力", ko = "점프력" },
    ["Kamera zurückgesetzt"] = { de = "Kamera zurückgesetzt", en = "Camera reset", es = "Cámara restablecida", fr = "Caméra réinitialisée", it = "Camera ripristinata", pt = "Câmera redefinida", ru = "Камера сброшена", tr = "Kamera sıfırlandı", pl = "Kamera zresetowana", ja = "カメラをリセットしました", ko = "카메라 초기화됨" },
    ["Kamera zurücksetzen"] = { de = "Kamera zurücksetzen", en = "Reset camera", es = "Restablecer cámara", fr = "Réinitialiser la caméra", it = "Ripristina camera", pt = "Redefinir câmera", ru = "Сбросить камеру", tr = "Kamerayı sıfırla", pl = "Resetuj kamerę", ja = "カメラをリセット", ko = "카메라 초기화" },
    ["Keine Kamera verfügbar"] = { de = "Keine Kamera verfügbar", en = "No camera available", es = "No hay cámara disponible", fr = "Aucune caméra disponible", it = "Nessuna camera disponibile", pt = "Nenhuma câmera disponível", ru = "Камера недоступна", tr = "Kamera mevcut değil", pl = "Brak dostępnej kamery", ja = "利用できるカメラがありません", ko = "사용 가능한 카메라 없음" },
    ["Keine Teile"] = { de = "Keine Teile", en = "No parts", es = "Sin partes", fr = "Aucune pièce", it = "Nessuna parte", pt = "Nenhuma parte", ru = "Нет частей", tr = "Parça yok", pl = "Brak części", ja = "パーツなし", ko = "부품 없음" },
    ["Kollision"] = { de = "Kollision", en = "Collision", es = "Colisión", fr = "Collision", it = "Collisione", pt = "Colisão", ru = "Столкновение", tr = "Çarpışma", pl = "Kolizja", ja = "衝突", ko = "충돌" },
    ["Körperteile"] = { de = "Körperteile", en = "Body parts", es = "Partes del cuerpo", fr = "Parties du corps", it = "Parti del corpo", pt = "Partes do corpo", ru = "Части тела", tr = "Vücut parçaları", pl = "Części ciała", ja = "body部位", ko = "신체 부위" },
    ["Körperteile neu laden"] = { de = "Körperteile neu laden", en = "Reload body parts", es = "Recargar partes del cuerpo", fr = "Recharger les parties du corps", it = "Ricarica parti del corpo", pt = "Recarregar partes do corpo", ru = "Перезагрузить части тела", tr = "Vücut parçalarını yenile", pl = "Przeładuj części ciała", ja = "パーツを再読み込み", ko = "신체 부위 다시 불러오기" },
    ["Körperteile untersuchen"] = { de = "Körperteile untersuchen", en = "Inspect body parts", es = "Inspeccionar partes del cuerpo", fr = "Inspecter les parties du corps", it = "Ispeziona parti del corpo", pt = "Inspecionar partes do corpo", ru = "Осмотреть части тела", tr = "Vücut parçalarını incele", pl = "Zbadaj części ciała", ja = "パーツを調べる", ko = "신체 부위 검사" },
    ["Leben"] = { de = "Leben", en = "Health", es = "Salud", fr = "Santé", it = "Salute", pt = "Vida", ru = "Здоровье", tr = "Can", pl = "Zdrowie", ja = "体力", ko = "체력" },
    ["Licht"] = { de = "Licht", en = "Light", es = "Luz", fr = "Lumière", it = "Luce", pt = "Luz", ru = "Свет", tr = "Işık", pl = "Światło", ja = "ライト", ko = "조명" },
    ["Lighting zurückgesetzt"] = { de = "Lighting zurückgesetzt", en = "Lighting reset", es = "Iluminación restablecida", fr = "Éclairage réinitialisé", it = "Illuminazione ripristinata", pt = "Iluminação redefinida", ru = "Освещение сброшено", tr = "Aydınlatma sıfırlandı", pl = "Oświetlenie zresetowane", ja = "ライティングをリセットしました", ko = "조명 초기화됨" },
    ["Lighting zurücksetzen"] = { de = "Lighting zurücksetzen", en = "Reset lighting", es = "Restablecer iluminación", fr = "Réinitialiser l"éclairage", it = "Ripristina illuminazione", pt = "Redefinir iluminação", ru = "Сбросить освещение", tr = "Aydınlatmayı sıfırla", pl = "Resetuj oświetlenie", ja = "ライティングをリセット", ko = "조명 초기화" },
    ["Liste aktualisieren"] = { de = "Liste aktualisieren", en = "Refresh list", es = "Actualizar lista", fr = "Actualiser la liste", it = "Aggiorna elenco", pt = "Atualizar lista", ru = "Обновить список", tr = "Listeyi yenile", pl = "Odśwież listę", ja = "リストを更新", ko = "목록 새로고침" },
    ["Lokale Namensanzeige"] = { de = "Lokale Namensanzeige", en = "Local name tag", es = "Etiqueta de nombre local", fr = "Nom local affiché", it = "Nome locale visualizzato", pt = "Nome local exibido", ru = "Локальная подпись имени", tr = "Yerel isim etiketi", pl = "Lokalna etykieta imienia", ja = "ローカルの名前表示", ko = "로컬 이름표" },
    ["Masse"] = { de = "Masse", en = "Mass", es = "Masa", fr = "Masse", it = "Massa", pt = "Massa", ru = "Масса", tr = "Kütle", pl = "Masa", ja = "質量", ko = "질량" },
    ["Material"] = { de = "Material", en = "Material", es = "Material", fr = "Matériau", it = "Materiale", pt = "Material", ru = "Материал", tr = "Malzeme", pl = "Materiał", ja = "素材", ko = "재질" },
    ["Max. Leben"] = { de = "Max. Leben", en = "Max health", es = "Salud máx.", fr = "Santé max.", it = "Salute max", pt = "Vida máx.", ru = "Макс. здоровье", tr = "Maks. can", pl = "Maks. zdrowie", ja = "最大体力", ko = "최대 체력" },
    ["Mittelpunkt"] = { de = "Mittelpunkt", en = "Center", es = "Centro", fr = "Centre", it = "Centro", pt = "Centro", ru = "Центр", tr = "Merkez", pl = "Środek", ja = "中心", ko = "중심" },
    ["Movement zurückgesetzt"] = { de = "Movement zurückgesetzt", en = "Movement reset", es = "Movimiento restablecido", fr = "Déplacement réinitialisé", it = "Movimento ripristinato", pt = "Movimento redefinido", ru = "Движение сброшено", tr = "Hareket sıfırlandı", pl = "Ruch zresetowany", ja = "移動をリセットしました", ko = "이동 초기화됨" },
    ["Movement zurücksetzen"] = { de = "Movement zurücksetzen", en = "Reset movement", es = "Restablecer movimiento", fr = "Réinitialiser le déplacement", it = "Ripristina movimento", pt = "Redefinir movimento", ru = "Сбросить движение", tr = "Hareketi sıfırla", pl = "Resetuj ruch", ja = "移動をリセット", ko = "이동 초기화" },
    ["Name"] = { de = "Name", en = "Name", es = "Nombre", fr = "Nom", it = "Nome", pt = "Nome", ru = "Имя", tr = "Ad", pl = "Nazwa", ja = "名前", ko = "이름" },
    ["Oberfläche"] = { de = "Oberfläche", en = "Interface", es = "Interfaz", fr = "Interface", it = "Interfaccia", pt = "Interface", ru = "Интерфейс", tr = "Arayüz", pl = "Interfejs", ja = "インターフェース", ko = "인터페이스" },
    ["Objekte im Workspace"] = { de = "Objekte im Workspace", en = "Objects in Workspace", es = "Objetos en Workspace", fr = "Objets dans Workspace", it = "Oggetti nel Workspace", pt = "Objetos no Workspace", ru = "Объекты в Workspace", tr = "Workspace"teki nesneler", pl = "Obiekty w Workspace", ja = "Workspace内のオブジェクト", ko = "Workspace 내 개체" },
    ["Objektiv"] = { de = "Objektiv", en = "Lens", es = "Lente", fr = "Objectif", it = "Obiettivo", pt = "Lente", ru = "Объектив", tr = "Mercek", pl = "Obiektyw", ja = "レンズ", ko = "렌즈" },
    ["Overlay-Status"] = { de = "Overlay-Status", en = "Overlay status", es = "Estado de la superposición", fr = "État de la superposition", it = "Stato overlay", pt = "Estado da sobreposição", ru = "Статус оверлея", tr = "Katman durumu", pl = "Stan nakładki", ja = "オーバーレイの状態", ko = "오버레이 상태" },
    ["Physik"] = { de = "Physik", en = "Physics", es = "Física", fr = "Physique", it = "Fisica", pt = "Física", ru = "Физика", tr = "Fizik", pl = "Fizyka", ja = "物理", ko = "물리" },
    ["Ping"] = { de = "Ping", en = "Ping", es = "Ping", fr = "Ping", it = "Ping", pt = "Ping", ru = "Пинг", tr = "Ping", pl = "Ping", ja = "Ping", ko = "핑" },
    ["Place-ID"] = { de = "Place-ID", en = "Place ID", es = "ID del lugar", fr = "ID du lieu", it = "ID del luogo", pt = "ID do lugar", ru = "ID места", tr = "Yer kimliği", pl = "ID miejsca", ja = "Place ID", ko = "장소 ID" },
    ["Position Y"] = { de = "Position Y", en = "Position Y", es = "Posición Y", fr = "Position Y", it = "Posizione Y", pt = "Posição Y", ru = "Позиция Y", tr = "Konum Y", pl = "Pozycja Y", ja = "位置Y", ko = "위치 Y" },
    ["Programm"] = { de = "Programm", en = "Program", es = "Programa", fr = "Programme", it = "Programma", pt = "Programa", ru = "Программа", tr = "Program", pl = "Program", ja = "プログラム", ko = "프로그램" },
    ["Protokoll (letzte 15)"] = { de = "Protokoll (letzte 15)", en = "Log (last 15)", es = "Registro (últimos 15)", fr = "Journal (15 dernières)", it = "Registro (ultimi 15)", pt = "Registro (últimos 15)", ru = "Журнал (последние 15)", tr = "Günlük (son 15)", pl = "Dziennik (ostatnie 15)", ja = "ログ（直近15件）", ko = "로그(최근 15개)" },
    ["Protokoll aktualisieren"] = { de = "Protokoll aktualisieren", en = "Refresh log", es = "Actualizar registro", fr = "Actualiser le journal", it = "Aggiorna registro", pt = "Atualizar registro", ru = "Обновить журнал", tr = "Günlüğü yenile", pl = "Odśwież dziennik", ja = "ログを更新", ko = "로그 새로고침" },
    ["Protokoll geleert"] = { de = "Protokoll geleert", en = "Log cleared", es = "Registro borrado", fr = "Journal effacé", it = "Registro svuotato", pt = "Registro limpo", ru = "Журнал очищен", tr = "Günlük temizlendi", pl = "Dziennik wyczyszczony", ja = "ログを消去しました", ko = "로그 지워짐" },
    ["Protokoll in die Konsole geschrieben"] = { de = "Protokoll in die Konsole geschrieben", en = "Log written to console", es = "Registro escrito en la consola", fr = "Journal écrit dans la console", it = "Registro scritto nella console", pt = "Registro gravado no console", ru = "Журнал записан в консоль", tr = "Günlük konsola yazıldı", pl = "Dziennik zapisany w konsoli", ja = "ログをコンソールに出力しました", ko = "로그를 콘솔에 기록함" },
    ["Protokolleinträge"] = { de = "Protokolleinträge", en = "Log entries", es = "Entradas del registro", fr = "Entrées du journal", it = "Voci del registro", pt = "Entradas do registro", ru = "Записи журнала", tr = "Günlük girdileri", pl = "Wpisy dziennika", ja = "ログのエントリ数", ko = "로그 항목" },
    ["Schatten"] = { de = "Schatten", en = "Shadows", es = "Sombras", fr = "Ombres", it = "Ombre", pt = "Sombras", ru = "Тени", tr = "Gölgeler", pl = "Cienie", ja = "影", ko = "그림자" },
    ["Schatten (live)"] = { de = "Schatten (live)", en = "Shadows (live)", es = "Sombras (en vivo)", fr = "Ombres (en direct)", it = "Ombre (in tempo reale)", pt = "Sombras (ao vivo)", ru = "Тени (живые)", tr = "Gölgeler (canlı)", pl = "Cienie (na żywo)", ja = "影（リアルタイム）", ko = "그림자(실시간)" },
    ["Schnellaktionen"] = { de = "Schnellaktionen", en = "Quick actions", es = "Acciones rápidas", fr = "Actions rapides", it = "Azioni rapide", pt = "Ações rápidas", ru = "Быстрые действия", tr = "Hızlı işlemler", pl = "Szybkie akcje", ja = "クイックアクション", ko = "빠른 작업" },
    ["Schwebenden Button anzeigen"] = { de = "Schwebenden Button anzeigen", en = "Show floating button", es = "Mostrar botón flotante", fr = "Afficher le bouton flottant", it = "Mostra pulsante mobile", pt = "Mostrar botão flutuante", ru = "Показывать плавающую кнопку", tr = "Yüzen düğmeyi göster", pl = "Pokaż pływający przycisk", ja = "フローティングボタンを表示", ko = "플로팅 버튼 표시" },
    ["Server"] = { de = "Server", en = "Server", es = "Servidor", fr = "Serveur", it = "Server", pt = "Servidor", ru = "Сервер", tr = "Sunucu", pl = "Serwer", ja = "サーバー", ko = "서버" },
    ["Server-Verbindung"] = { de = "Server-Verbindung", en = "Server connection", es = "Conexión con el servidor", fr = "Connexion au serveur", it = "Connessione al server", pt = "Conexão com o servidor", ru = "Подключение к серверу", tr = "Sunucu bağlantısı", pl = "Połączenie z serwerem", ja = "サーバー接続", ko = "서버 연결" },
    ["Sichtbar"] = { de = "Sichtbar", en = "Visible", es = "Visible", fr = "Visible", it = "Visibile", pt = "Visível", ru = "Видимо", tr = "Görünür", pl = "Widoczne", ja = "表示", ko = "표시됨" },
    ["Spectate beendet"] = { de = "Spectate beendet", en = "Spectate ended", es = "Observación terminada", fr = "Observation terminée", it = "Osservazione terminata", pt = "Observação encerrada", ru = "Наблюдение завершено", tr = "İzleme sona erdi", pl = "Obserwowanie zakończone", ja = "観戦を終了しました", ko = "관전 종료됨" },
    ["Spectate starten"] = { de = "Spectate starten", en = "Start spectate", es = "Iniciar observación", fr = "Démarrer l"observation", it = "Avvia osservazione", pt = "Iniciar observação", ru = "Начать наблюдение", tr = "İzlemeyi başlat", pl = "Rozpocznij obserwowanie", ja = "観戦を開始", ko = "관전 시작" },
    ["Speicherverbrauch"] = { de = "Speicherverbrauch", en = "Memory usage", es = "Uso de memoria", fr = "Utilisation de la mémoire", it = "Utilizzo memoria", pt = "Uso de memória", ru = "Использование памяти", tr = "Bellek kullanımı", pl = "Zużycie pamięci", ja = "メモリ使用量", ko = "메모리 사용량" },
    ["Spiel"] = { de = "Spiel", en = "Game", es = "Juego", fr = "Jeu", it = "Gioco", pt = "Jogo", ru = "Игра", tr = "Oyun", pl = "Gra", ja = "ゲーム", ko = "게임" },
    ["Spieler"] = { de = "Spieler", en = "Players", es = "Jugadores", fr = "Joueurs", it = "Giocatori", pt = "Jogadores", ru = "Игроки", tr = "Oyuncular", pl = "Gracze", ja = "プレイヤー", ko = "플레이어" },
    ["Spieler hat keinen Charakter"] = { de = "Spieler hat keinen Charakter", en = "Player has no character", es = "El jugador no tiene personaje", fr = "Le joueur n"a pas de personnage", it = "Il giocatore non ha un personaggio", pt = "O jogador não tem personagem", ru = "У игрока нет персонажа", tr = "Oyuncunun karakteri yok", pl = "Gracz nie ma postaci", ja = "プレイヤーにキャラクターがいません", ko = "플레이어에게 캐릭터가 없음" },
    ["Spieler im Server"] = { de = "Spieler im Server", en = "Players in server", es = "Jugadores en el servidor", fr = "Joueurs sur le serveur", it = "Giocatori nel server", pt = "Jogadores no servidor", ru = "Игроков на сервере", tr = "Sunucudaki oyuncular", pl = "Gracze na serwerze", ja = "サーバー内のプレイヤー", ko = "서버 내 플레이어" },
    ["Spielname"] = { de = "Spielname", en = "Game name", es = "Nombre del juego", fr = "Nom du jeu", it = "Nome del gioco", pt = "Nome do jogo", ru = "Название игры", tr = "Oyun adı", pl = "Nazwa gry", ja = "ゲーム名", ko = "게임 이름" },
    ["Sprint"] = { de = "Sprint", en = "Sprint", es = "Sprint", fr = "Sprint", it = "Sprint", pt = "Sprint", ru = "Спринт", tr = "Koşu", pl = "Sprint", ja = "スプリント", ko = "스프린트" },
    ["Sprint aktivieren"] = { de = "Sprint aktivieren", en = "Enable sprint", es = "Activar sprint", fr = "Activer le sprint", it = "Attiva sprint", pt = "Ativar sprint", ru = "Включить спринт", tr = "Koşuyu etkinleştir", pl = "Włącz sprint", ja = "スプリントを有効化", ko = "스프린트 켜기" },
    ["Sprint dauerhaft an"] = { de = "Sprint dauerhaft an", en = "Sprint always on", es = "Sprint siempre activo", fr = "Sprint permanent", it = "Sprint sempre attivo", pt = "Sprint sempre ativo", ru = "Спринт постоянно", tr = "Koşu sürekli açık", pl = "Sprint zawsze włączony", ja = "スプリント常時ON", ko = "스프린트 항상 켜짐" },
    ["Sprint erlauben (LeftShift)"] = { de = "Sprint erlauben (LeftShift)", en = "Allow sprint (LeftShift)", es = "Permitir sprint (LeftShift)", fr = "Autoriser le sprint (Maj gauche)", it = "Consenti sprint (Shift sinistro)", pt = "Permitir sprint (Shift esquerdo)", ru = "Разрешить спринт (левый Shift)", tr = "Koşuya izin ver (Sol Shift)", pl = "Zezwól na sprint (lewy Shift)", ja = "スプリント許可（左Shift）", ko = "스프린트 허용(왼쪽 Shift)" },
    ["SprintSpeed"] = { de = "SprintSpeed", en = "SprintSpeed", es = "Velocidad de sprint", fr = "Vitesse de sprint", it = "Velocità sprint", pt = "Velocidade de sprint", ru = "Скорость спринта", tr = "Koşu hızı", pl = "Prędkość sprintu", ja = "スプリント速度", ko = "스프린트 속도" },
    ["Sprung"] = { de = "Sprung", en = "Jump", es = "Salto", fr = "Saut", it = "Salto", pt = "Pulo", ru = "Прыжок", tr = "Zıplama", pl = "Skok", ja = "ジャンプ", ko = "점프" },
    ["Sprung am Humanoid"] = { de = "Sprung am Humanoid", en = "Jump on humanoid", es = "Salto del Humanoid", fr = "Saut du Humanoid", it = "Salto dell"Humanoid", pt = "Pulo do Humanoid", ru = "Прыжок у Humanoid", tr = "Humanoid zıplaması", pl = "Skok Humanoida", ja = "Humanoidのジャンプ", ko = "Humanoid 점프" },
    ["Sprunghöhe statt Sprungkraft verwenden"] = { de = "Sprunghöhe statt Sprungkraft verwenden", en = "Use jump height instead of jump power", es = "Usar altura de salto en lugar de potencia", fr = "Utiliser la hauteur de saut au lieu de la puissance", it = "Usa altezza salto invece di potenza", pt = "Usar altura do pulo em vez de potência", ru = "Использовать высоту прыжка вместо силы", tr = "Zıplama gücü yerine yüksekliği kullan", pl = "Użyj wysokości skoku zamiast siły", ja = "ジャンプ力の代わりにジャンプの高さを使う", ko = "점프력 대신 점프 높이 사용" },
    ["Sprungkraft"] = { de = "Sprungkraft", en = "Jump power", es = "Potencia de salto", fr = "Puissance de saut", it = "Potenza di salto", pt = "Potência do pulo", ru = "Сила прыжка", tr = "Zıplama gücü", pl = "Siła skoku", ja = "ジャンプ力", ko = "점프력" },
    ["Status"] = { de = "Status", en = "Status", es = "Estado", fr = "Statut", it = "Stato", pt = "Status", ru = "Статус", tr = "Durum", pl = "Status", ja = "状態", ko = "상태" },
    ["System"] = { de = "System", en = "System", es = "Sistema", fr = "Système", it = "Sistema", pt = "Sistema", ru = "Система", tr = "Sistem", pl = "System", ja = "システム", ko = "시스템" },
    ["Team"] = { de = "Team", en = "Team", es = "Equipo", fr = "Équipe", it = "Squadra", pt = "Equipe", ru = "Команда", tr = "Takım", pl = "Drużyna", ja = "チーム", ko = "팀" },
    ["Testergebnisse"] = { de = "Testergebnisse", en = "Test results", es = "Resultados de las pruebas", fr = "Résultats des tests", it = "Risultati dei test", pt = "Resultados dos testes", ru = "Результаты тестов", tr = "Test sonuçları", pl = "Wyniki testów", ja = "テスト結果", ko = "테스트 결과" },
    ["Tests ausführen"] = { de = "Tests ausführen", en = "Run tests", es = "Ejecutar pruebas", fr = "Lancer les tests", it = "Esegui test", pt = "Executar testes", ru = "Запустить тесты", tr = "Testleri çalıştır", pl = "Uruchom testy", ja = "テストを実行", ko = "테스트 실행" },
    ["Transparenz"] = { de = "Transparenz", en = "Transparency", es = "Transparencia", fr = "Transparence", it = "Trasparenza", pt = "Transparência", ru = "Прозрачность", tr = "Saydamlık", pl = "Przezroczystość", ja = "透明度", ko = "투명도" },
    ["Typ"] = { de = "Typ", en = "Type", es = "Tipo", fr = "Type", it = "Tipo", pt = "Tipo", ru = "Тип", tr = "Tür", pl = "Typ", ja = "種類", ko = "유형" },
    ["Uhrzeit"] = { de = "Uhrzeit", en = "Time of day", es = "Hora del día", fr = "Heure", it = "Ora del giorno", pt = "Hora do dia", ru = "Время суток", tr = "Günün saati", pl = "Pora dnia", ja = "時刻", ko = "시간" },
    ["Uhrzeit (Stunden)"] = { de = "Uhrzeit (Stunden)", en = "Time of day (hours)", es = "Hora del día (horas)", fr = "Heure (heures)", it = "Ora del giorno (ore)", pt = "Hora do dia (horas)", ru = "Время суток (часы)", tr = "Günün saati (saat)", pl = "Pora dnia (godziny)", ja = "時刻（時）", ko = "시간(시)" },
    ["Uhrzeit für alle Spieler senden"] = { de = "Uhrzeit für alle Spieler senden", en = "Send time to all players", es = "Enviar hora a todos los jugadores", fr = "Envoyer l"heure à tous les joueurs", it = "Invia l"ora a tutti i giocatori", pt = "Enviar hora a todos os jogadores", ru = "Отправить время всем игрокам", tr = "Saati tüm oyunculara gönder", pl = "Wyślij czas do wszystkich graczy", ja = "全プレイヤーに時刻を送信", ko = "모든 플레이어에게 시간 전송" },
    ["User-ID"] = { de = "User-ID", en = "User ID", es = "ID de usuario", fr = "ID utilisateur", it = "ID utente", pt = "ID do usuário", ru = "ID пользователя", tr = "Kullanıcı kimliği", pl = "ID użytkownika", ja = "ユーザーID", ko = "사용자 ID" },
    ["Version"] = { de = "Version", en = "Version", es = "Versión", fr = "Version", it = "Versione", pt = "Versão", ru = "Версия", tr = "Sürüm", pl = "Wersja", ja = "バージョン", ko = "버전" },
    ["WalkSpeed"] = { de = "WalkSpeed", en = "WalkSpeed", es = "Velocidad de caminar", fr = "Vitesse de marche", it = "Velocità di camminata", pt = "Velocidade de caminhada", ru = "Скорость ходьбы", tr = "Yürüme hızı", pl = "Prędkość chodzenia", ja = "歩行速度", ko = "걷기 속도" },
    ["WalkSpeed am Humanoid"] = { de = "WalkSpeed am Humanoid", en = "WalkSpeed on humanoid", es = "Velocidad de caminar del Humanoid", fr = "Vitesse de marche du Humanoid", it = "Velocità di camminata dell"Humanoid", pt = "Velocidade do Humanoid", ru = "Скорость ходьбы у Humanoid", tr = "Humanoid yürüme hızı", pl = "Prędkość Humanoida", ja = "Humanoidの歩行速度", ko = "Humanoid 걷기 속도" },
    ["Welt zurückgesetzt"] = { de = "Welt zurückgesetzt", en = "World reset", es = "Mundo restablecido", fr = "Monde réinitialisé", it = "Mondo ripristinato", pt = "Mundo redefinido", ru = "Мир сброшен", tr = "Dünya sıfırlandı", pl = "Świat zresetowany", ja = "ワールドをリセットしました", ko = "월드 초기화됨" },
    ["Welt zurücksetzen"] = { de = "Welt zurücksetzen", en = "Reset world", es = "Restablecer mundo", fr = "Réinitialiser le monde", it = "Ripristina mondo", pt = "Redefinir mundo", ru = "Сбросить мир", tr = "Dünyayı sıfırla", pl = "Resetuj świat", ja = "ワールドをリセット", ko = "월드 초기화" },
    ["Werte"] = { de = "Werte", en = "Values", es = "Valores", fr = "Valeurs", it = "Valori", pt = "Valores", ru = "Значения", tr = "Değerler", pl = "Wartości", ja = "値", ko = "값" },
    ["Workspace"] = { de = "Workspace", en = "Workspace", es = "Workspace", fr = "Workspace", it = "Workspace", pt = "Workspace", ru = "Workspace", tr = "Workspace", pl = "Workspace", ja = "Workspace", ko = "Workspace" },
    ["Zoom (live)"] = { de = "Zoom (live)", en = "Zoom (live)", es = "Zoom (en vivo)", fr = "Zoom (en direct)", it = "Zoom (in tempo reale)", pt = "Zoom (ao vivo)", ru = "Зум (живой)", tr = "Yakınlaştırma (canlı)", pl = "Zoom (na żywo)", ja = "ズーム（リアルタイム）", ko = "줌(실시간)" },
    ["Zoom-Distanz"] = { de = "Zoom-Distanz", en = "Zoom distance", es = "Distancia de zoom", fr = "Distance de zoom", it = "Distanza zoom", pt = "Distância de zoom", ru = "Дистанция зума", tr = "Yakınlaştırma mesafesi", pl = "Odległość zoomu", ja = "ズーム距離", ko = "줌 거리" },
    ["Zubehör"] = { de = "Zubehör", en = "Accessories", es = "Accesorios", fr = "Accessoires", it = "Accessori", pt = "Acessórios", ru = "Аксессуары", tr = "Aksesuarlar", pl = "Akcesoria", ja = "アクセサリー", ko = "액세서리" },
    ["Zubehör aktualisiert"] = { de = "Zubehör aktualisiert", en = "Accessories updated", es = "Accesorios actualizados", fr = "Accessoires mis à jour", it = "Accessori aggiornati", pt = "Acessórios atualizados", ru = "Аксессуары обновлены", tr = "Aksesuarlar güncellendi", pl = "Akcesoria zaktualizowane", ja = "アクセサリーを更新しました", ko = "액세서리 업데이트됨" },
    ["Zubehör ausblenden"] = { de = "Zubehör ausblenden", en = "Hide accessories", es = "Ocultar accesorios", fr = "Masquer les accessoires", it = "Nascondi accessori", pt = "Ocultar acessórios", ru = "Скрыть аксессуары", tr = "Aksesuarları gizle", pl = "Ukryj akcesoria", ja = "アクセサリーを隠す", ko = "액세서리 숨기기" },
    ["Zubehör neu anwenden"] = { de = "Zubehör neu anwenden", en = "Reapply accessories", es = "Volver a aplicar accesorios", fr = "Réappliquer les accessoires", it = "Riapplica accessori", pt = "Reaplicar acessórios", ru = "Применить аксессуары снова", tr = "Aksesuarları yeniden uygula", pl = "Ponownie zastosuj akcesoria", ja = "アクセサリーを再適用", ko = "액세서리 다시 적용" },
    ["Zurücksetzen"] = { de = "Zurücksetzen", en = "Reset", es = "Restablecer", fr = "Réinitialiser", it = "Ripristina", pt = "Redefinir", ru = "Сбросить", tr = "Sıfırla", pl = "Resetuj", ja = "リセット", ko = "초기화" },
    ["Öffnen/Schließen"] = { de = "Öffnen/Schließen", en = "Open/Close", es = "Abrir/Cerrar", fr = "Ouvrir/Fermer", it = "Apri/Chiudi", pt = "Abrir/Fechar", ru = "Открыть/Закрыть", tr = "Aç/Kapat", pl = "Otwórz/Zamknij", ja = "開く/閉じる", ko = "열기/닫기" },
    ["Über CONTROL X"] = { de = "Über CONTROL X", en = "About CONTROL X", es = "Acerca de CONTROL X", fr = "À propos de CONTROL X", it = "Info su CONTROL X", pt = "Sobre o CONTROL X", ru = "О CONTROL X", tr = "CONTROL X hakkında", pl = "O CONTROL X", ja = "CONTROL Xについて", ko = "CONTROL X 정보" },
    ["Spectate: "] = { de = "Spectate: ", en = "Spectate: ", es = "Observar: ", fr = "Observer : ", it = "Osserva: ", pt = "Observar: ", ru = "Наблюдать: ", tr = "İzle: ", pl = "Obserwuj: ", ja = "観戦: ", ko = "관전: " },
    ["Abgebrochen"] = { de = "Abgebrochen", en = "Cancelled", es = "Cancelado", fr = "Annulé", it = "Annullato", pt = "Cancelado", ru = "Отменено", tr = "İptal edildi", pl = "Anulowano", ja = "キャンセル", ko = "취소됨" },
    ["Ausführen"] = { de = "Ausführen", en = "Run", es = "Ejecutar", fr = "Exécuter", it = "Esegui", pt = "Executar", ru = "Выполнить", tr = "Çalıştır", pl = "Wykonaj", ja = "実行", ko = "실행" },
}
for key, entry in pairs(UI_TEXTS) do Translations[key] = entry end

-- Übersetzt einen Schlüssel in die aktuelle Sprache.
-- Fehlt eine Übersetzung, wird Englisch und danach der Schlüssel selbst verwendet.
L = function(key)
    local entry = Translations[key]
    if not entry then
        return tostring(key)
    end
    return entry[CurrentLanguage] or entry.en or tostring(key)
end

-- Setzt die Sprache (nur gültige Codes werden akzeptiert)
setLanguage = function(code)
    for _, language in ipairs(LANGUAGES) do
        if language.Code == code then
            CurrentLanguage = code
            return true
        end
    end
    return false
end

-- ===== SPRACHAUSWAHL-FENSTER =====
-- Zeigt beim Start eine Auswahl. onDone wird nach "Weiter" mit dem Code aufgerufen.
showLanguageSelect = function(parentGui, onDone)
    local overlay = Instance.new("Frame")
    overlay.Name = "LanguageSelect"
    overlay.Size = UDim2.fromScale(1, 1)
    overlay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    overlay.BackgroundTransparency = 0.4
    overlay.BorderSizePixel = 0
    overlay.ZIndex = 500
    overlay.Parent = parentGui

    local panel = Instance.new("Frame")
    panel.Size = UDim2.fromOffset(300, 380)
    panel.AnchorPoint = Vector2.new(0.5, 0.5)
    panel.Position = UDim2.fromScale(0.5, 0.5)
    panel.BackgroundColor3 = Color3.fromRGB(20, 20, 29)
    panel.BorderSizePixel = 0
    panel.ZIndex = 501
    panel.Parent = overlay
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 10)
    corner.Parent = panel

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0, 40)
    title.BackgroundTransparency = 1
    title.Font = Enum.Font.GothamBold
    title.Text = L("Language_Title")
    title.TextColor3 = Color3.fromRGB(236, 236, 246)
    title.TextSize = 16
    title.ZIndex = 502
    title.Parent = panel

    local list = Instance.new("ScrollingFrame")
    list.Position = UDim2.fromOffset(10, 44)
    list.Size = UDim2.new(1, -20, 1, -100)
    list.BackgroundTransparency = 1
    list.BorderSizePixel = 0
    list.ScrollBarThickness = 4
    list.CanvasSize = UDim2.new(0, 0, 0, 0)
    list.AutomaticCanvasSize = Enum.AutomaticSize.Y
    list.ZIndex = 502
    list.Parent = panel

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 5)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = list

    local selected = CurrentLanguage
    local buttons = {}

    local function paint()
        for code, button in pairs(buttons) do
            local active = code == selected
            button.BackgroundColor3 = active and Color3.fromRGB(99, 102, 241) or Color3.fromRGB(28, 28, 40)
        end
    end

    for index, language in ipairs(LANGUAGES) do
        local button = Instance.new("TextButton")
        button.Size = UDim2.new(1, -4, 0, 30)
        button.LayoutOrder = index
        button.BorderSizePixel = 0
        button.AutoButtonColor = false
        button.Font = Enum.Font.GothamMedium
        button.Text = language.Name
        button.TextColor3 = Color3.fromRGB(236, 236, 246)
        button.TextSize = 13
        button.ZIndex = 503
        button.Parent = list
        local bc = Instance.new("UICorner")
        bc.CornerRadius = UDim.new(0, 7)
        bc.Parent = button
        buttons[language.Code] = button

        button.MouseButton1Click:Connect(function()
            selected = language.Code
            paint()
        end)
    end
    paint()

    local confirm = Instance.new("TextButton")
    confirm.Size = UDim2.new(1, -20, 0, 36)
    confirm.Position = UDim2.new(0, 10, 1, -46)
    confirm.BackgroundColor3 = Color3.fromRGB(99, 102, 241)
    confirm.BorderSizePixel = 0
    confirm.AutoButtonColor = false
    confirm.Font = Enum.Font.GothamBold
    confirm.Text = L("Language_Confirm")
    confirm.TextColor3 = Color3.fromRGB(236, 236, 246)
    confirm.TextSize = 14
    confirm.ZIndex = 503
    confirm.Parent = panel
    local cc = Instance.new("UICorner")
    cc.CornerRadius = UDim.new(0, 8)
    cc.Parent = confirm

    confirm.MouseButton1Click:Connect(function()
        setLanguage(selected)
        overlay:Destroy()
        if onDone then
            local ok, err = pcall(onDone, selected)
            if not ok then
                warn("[CONTROL X] Sprachauswahl Callback: " .. tostring(err))
            end
        end
    end)
end



end

--[[
    CONTROL X 4.0 - Admin- & Debug-Menü
    Abschnitt 1/9: Grundlagen
    Typ: LocalScript (StarterPlayerScripts)
]]

-- ===== SERVICES =====
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Stats = game:GetService("Stats")
local GuiService = game:GetService("GuiService")

local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

-- ===== KONFIGURATION =====
local CONFIG = {
    WINDOW_WIDTH = 430,
    WINDOW_HEIGHT = 310,
    WINDOW_MIN_WIDTH = 300,
    WINDOW_MIN_HEIGHT = 220,
    TITLE_BAR_HEIGHT = 36,
    TAB_BAR_WIDTH = 124,
    SCREEN_MARGIN = 8,
    CORNER_RADIUS = 10,
    ANIM_TIME = 0.25,
    HOVER_TIME = 0.15,
    OPEN_KEY = Enum.KeyCode.RightShift,
    TOGGLE_BUTTON_SIZE = 44,
    MAX_LOG_ENTRIES = 300,
    MOBILE_BREAKPOINT = 700,
    REMOTE_FOLDER_NAME = "ControlXRemotes",
    REMOTE_TIMEOUT = 5,
}

-- ===== THEME =====
local Theme = {
    Background = Color3.fromRGB(12, 12, 18),
    Window = Color3.fromRGB(20, 20, 29),
    Panel = Color3.fromRGB(28, 28, 40),
    PanelHover = Color3.fromRGB(38, 38, 54),
    PanelPressed = Color3.fromRGB(48, 48, 68),
    Accent = Color3.fromRGB(99, 102, 241),
    AccentHover = Color3.fromRGB(122, 124, 255),
    Text = Color3.fromRGB(236, 236, 246),
    SubText = Color3.fromRGB(150, 150, 172),
    Success = Color3.fromRGB(67, 181, 129),
    Warning = Color3.fromRGB(250, 166, 26),
    Danger = Color3.fromRGB(237, 66, 69),
    Stroke = Color3.fromRGB(58, 58, 80),
    Font = Enum.Font.GothamMedium,
    FontBold = Enum.Font.GothamBold,
}

-- ===== LOGGING =====
local LogEntries = {}

local function logMessage(level, message)
    local entry = {
        Time = os.clock(),
        Level = level,
        Message = tostring(message),
    }
    table.insert(LogEntries, entry)
    if #LogEntries > CONFIG.MAX_LOG_ENTRIES then
        table.remove(LogEntries, 1)
    end
    if level == "ERROR" then
        warn("[CONTROL X] " .. entry.Message)
    end
    return entry
end

-- Führt eine Funktion geschützt aus und protokolliert Fehler
local function safeCall(context, fn, ...)
    local ok, result = pcall(fn, ...)
    if not ok then
        logMessage("ERROR", context .. ": " .. tostring(result))
        return false, result
    end
    return true, result
end

-- ===== VERBINDUNGEN =====
-- "Global": bleibt über Respawns bestehen (UI-Elemente)
-- "Character": wird bei jedem Respawn getrennt und neu aufgebaut
local Bindings = {
    Global = {},
    Character = {},
}

local function bind(signal, callback, bucket)
    local ok, connection = pcall(function()
        return signal:Connect(callback)
    end)
    if not ok then
        logMessage("ERROR", "Verbindung fehlgeschlagen: " .. tostring(connection))
        return nil
    end
    table.insert(Bindings[bucket or "Global"], connection)
    return connection
end

local function disconnectBucket(bucket)
    for _, connection in ipairs(Bindings[bucket]) do
        connection:Disconnect()
    end
    table.clear(Bindings[bucket])
end

-- ===== UI-HILFSFUNKTIONEN =====
local function tween(object, goal, duration)
    local info = TweenInfo.new(
        duration or CONFIG.ANIM_TIME,
        Enum.EasingStyle.Quint,
        Enum.EasingDirection.Out
    )
    local animation = TweenService:Create(object, info, goal)
    animation:Play()
    return animation
end

-- Erstellt eine Instanz sicher. Ungültige Eigenschaften werden protokolliert statt das Script abzubrechen.
local function create(className, properties, children)
    local ok, instance = pcall(Instance.new, className)
    if not ok then
        logMessage("ERROR", "Instance.new(" .. tostring(className) .. ") fehlgeschlagen")
        return nil
    end

    local parent = nil
    for key, value in pairs(properties or {}) do
        if key == "Parent" then
            parent = value
        else
            local setOk, err = pcall(function()
                instance[key] = value
            end)
            if not setOk then
                logMessage("ERROR", className .. "." .. tostring(key) .. ": " .. tostring(err))
            end
        end
    end

    for _, child in ipairs(children or {}) do
        child.Parent = instance
    end

    if parent then
        instance.Parent = parent
    end

    return instance
end

local function addCorner(parent, radius)
    return create("UICorner", {
        CornerRadius = UDim.new(0, radius or CONFIG.CORNER_RADIUS),
        Parent = parent,
    })
end

local function addStroke(parent, color, thickness)
    return create("UIStroke", {
        Color = color or Theme.Stroke,
        Thickness = thickness or 1,
        Transparency = 0.2,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Parent = parent,
    })
end

local function addPadding(parent, pixels)
    return create("UIPadding", {
        PaddingTop = UDim.new(0, pixels),
        PaddingBottom = UDim.new(0, pixels),
        PaddingLeft = UDim.new(0, pixels),
        PaddingRight = UDim.new(0, pixels),
        Parent = parent,
    })
end

-- Hover- und Klick-Feedback für Buttons
local function attachButtonFeedback(button, normal, hover, pressed)
    normal = normal or Theme.Panel
    hover = hover or Theme.PanelHover
    pressed = pressed or Theme.PanelPressed

    button.BackgroundColor3 = normal

    bind(button.MouseEnter, function()
        tween(button, { BackgroundColor3 = hover }, CONFIG.HOVER_TIME)
    end)
    bind(button.MouseLeave, function()
        tween(button, { BackgroundColor3 = normal }, CONFIG.HOVER_TIME)
    end)
    bind(button.MouseButton1Down, function()
        tween(button, { BackgroundColor3 = pressed }, 0.08)
    end)
    bind(button.MouseButton1Up, function()
        tween(button, { BackgroundColor3 = hover }, CONFIG.HOVER_TIME)
    end)
end

-- Gibt eine Bildschirmgröße zurück, die bei Handy und PC passt
local function getViewportSize()
    local viewport = Camera and Camera.ViewportSize or Vector2.new(1280, 720)
    return viewport
end

local function isMobileLayout()
    local viewport = getViewportSize()
    return math.min(viewport.X, viewport.Y) < CONFIG.MOBILE_BREAKPOINT
        or UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
end

-- ===== ZUSTAND =====
local State = {
    WindowVisible = true,
    Minimized = false,
    Maximized = false,
    ActiveTab = nil,
    NormalSize = nil,
    NormalPosition = nil,
    Dragging = false,
    Character = nil,
    Humanoid = nil,
    RootPart = nil,
    Connected = false,
}

-- Zentrale Ablage für Einstellungen, die von mehreren Tabs gelesen werden
local Settings = {
    WalkSpeed = 16,
    JumpPower = 50,
    JumpHeight = 7.2,
    Sprint = false,
    SprintSpeed = 32,
    FieldOfView = 70,
    ZoomDistance = 16,
    HitboxTransparency = 0.6,
    ShowCrosshair = false,
    ShowNameTag = false,
    ShowHitboxes = false,
    Gravity = 196.2,
    ClockTime = 14,
    Brightness = 2,
    Shadows = true,
}

-- Originalwerte, damit sie beim Zurücksetzen wiederhergestellt werden können
local Defaults = {
    WalkSpeed = 16,
    JumpPower = 50,
    JumpHeight = 7.2,
    FieldOfView = 70,
    ZoomDistance = 16,
    Gravity = Workspace.Gravity,
    ClockTime = Lighting.ClockTime,
    Brightness = Lighting.Brightness,
    Shadows = Lighting.GlobalShadows,
}

-- Hinweis: Abschnitt 2 erstellt das Hauptfenster. Die Variable "ScreenGui" wird dort angelegt.

--[[ ENDE ABSCHNITT 1/9 - Schreib "Weiter" für Abschnitt 2 ]]

--[[ ===================================================================
    ABSCHNITT 2/9: HAUPTFENSTER, TITELLEISTE, TAB-SYSTEM
    =================================================================== ]]

local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local ScreenGui = create("ScreenGui", {
    Name = "ControlXGui",
    ResetOnSpawn = false,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    IgnoreGuiInset = true,
    DisplayOrder = 1000,
    Parent = PlayerGui,
})

-- Liefert die Bildschirmgröße mit Fallback, falls die Kamera noch nicht bereit ist
local function viewportSize()
    local cam = Workspace.CurrentCamera
    if cam then
        return cam.ViewportSize
    end
    return Vector2.new(1280, 720)
end

-- Normale Fenstergröße, passt sich bei kleinen Bildschirmen (Handy) an
local function normalWindowSize()
    local vp = viewportSize()
    local m = CONFIG.SCREEN_MARGIN
    local width = math.clamp(CONFIG.WINDOW_WIDTH, CONFIG.WINDOW_MIN_WIDTH, math.max(CONFIG.WINDOW_MIN_WIDTH, vp.X - 2 * m))
    local height = math.clamp(CONFIG.WINDOW_HEIGHT, CONFIG.WINDOW_MIN_HEIGHT, math.max(CONFIG.WINDOW_MIN_HEIGHT, vp.Y - 2 * m))
    return Vector2.new(width, height)
end

-- Startposition: zentriert, aber immer innerhalb des Bildschirms
local function centeredWindowPosition(size)
    local vp = viewportSize()
    return Vector2.new(
        math.max(CONFIG.SCREEN_MARGIN, (vp.X - size.X) / 2),
        math.max(CONFIG.SCREEN_MARGIN, (vp.Y - size.Y) / 2)
    )
end

-- Hält ein Fenster vollständig im sichtbaren Bereich
local function clampToScreen(position, size)
    local vp = viewportSize()
    local m = CONFIG.SCREEN_MARGIN
    local maxX = math.max(m, vp.X - size.X - m)
    local maxY = math.max(m, vp.Y - size.Y - m)
    return Vector2.new(math.clamp(position.X, m, maxX), math.clamp(position.Y, m, maxY))
end

local initialSize = normalWindowSize()
local initialPos = centeredWindowPosition(initialSize)

-- Zustand des Fensters (ergänzt die Werte aus Abschnitt 1)
State.NormalSize = initialSize
State.NormalPosition = initialPos
State.WindowVisible = true

local Window = create("Frame", {
    Name = "Window",
    AnchorPoint = Vector2.new(0, 0),
    Size = UDim2.fromOffset(initialSize.X, initialSize.Y),
    Position = UDim2.fromOffset(initialPos.X, initialPos.Y),
    BackgroundColor3 = Theme.Window,
    BorderSizePixel = 0,
    ClipsDescendants = true,
    Active = true,
    Parent = ScreenGui,
})
addCorner(Window)
addStroke(Window, Theme.Stroke)

-- Titelleiste: Ziehpunkt für das Verschieben
local TitleBar = create("Frame", {
    Name = "TitleBar",
    Size = UDim2.new(1, 0, 0, CONFIG.TITLE_BAR_HEIGHT),
    BackgroundColor3 = Theme.Background,
    BorderSizePixel = 0,
    Active = true,
    Parent = Window,
})
addCorner(TitleBar)

-- Füllt die unteren Ecken der Titelleiste aus, damit nur die oberen Ecken rund sind
create("Frame", {
    Name = "TitleFill",
    Size = UDim2.new(1, 0, 0, 10),
    Position = UDim2.new(0, 0, 1, -10),
    BackgroundColor3 = Theme.Background,
    BorderSizePixel = 0,
    Parent = TitleBar,
})

local TitleLabel = create("TextLabel", {
    Name = "Title",
    BackgroundTransparency = 1,
    Position = UDim2.fromOffset(12, 0),
    Size = UDim2.new(1, -120, 1, 0),
    Font = Theme.FontBold,
    Text = "CONTROL X  4.0",
    TextColor3 = Theme.Text,
    TextSize = 14,
    TextXAlignment = Enum.TextXAlignment.Left,
    Parent = TitleBar,
})

-- Hilfsfunktion für die drei Fenster-Buttons rechts in der Titelleiste
local function makeTitleButton(name, text, index, hoverColor)
    local button = create("TextButton", {
        Name = name,
        Size = UDim2.fromOffset(26, 26),
        Position = UDim2.new(1, -(index * 30) - 4, 0.5, -13),
        BackgroundColor3 = Theme.Panel,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Font = Theme.FontBold,
        Text = text,
        TextColor3 = Theme.SubText,
        TextSize = 13,
        Parent = TitleBar,
    })
    addCorner(button, 7)
    attachButtonFeedback(button, Theme.Panel, hoverColor or Theme.PanelHover, Theme.PanelPressed)
    return button
end

local CloseButton = makeTitleButton("Close", "X", 1, Theme.Danger)
local MaximizeButton = makeTitleButton("Maximize", "[]", 2, Theme.PanelHover)
local MinimizeButton = makeTitleButton("Minimize", "-", 3, Theme.PanelHover)

-- Inhaltsbereich unterhalb der Titelleiste
local Content = create("Frame", {
    Name = "Content",
    Position = UDim2.new(0, 0, 0, CONFIG.TITLE_BAR_HEIGHT),
    Size = UDim2.new(1, 0, 1, -CONFIG.TITLE_BAR_HEIGHT),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    Parent = Window,
})

-- ===== FENSTERZUSTAND: Anzeige berechnen und anwenden =====
local function computeWindowTarget()
    local vp = viewportSize()
    local m = CONFIG.SCREEN_MARGIN
    local size, position

    if State.Maximized then
        -- Maximiert: fast ganzer Bildschirm, aber mit Rand
        size = Vector2.new(math.max(CONFIG.WINDOW_MIN_WIDTH, vp.X - 2 * m), math.max(CONFIG.WINDOW_MIN_HEIGHT, vp.Y - 2 * m))
        position = Vector2.new(m, m)
    else
        size = State.NormalSize
        position = clampToScreen(State.NormalPosition, size)
    end

    if State.Minimized then
        size = Vector2.new(size.X, CONFIG.TITLE_BAR_HEIGHT)
    end

    return size, position
end

local function applyWindowState(animated)
    local size, position = computeWindowTarget()
    local goal = {
        Size = UDim2.fromOffset(size.X, size.Y),
        Position = UDim2.fromOffset(position.X, position.Y),
    }

    if animated then
        local anim = tween(Window, goal, CONFIG.ANIM_TIME)
        bind(anim.Completed, function()
            -- Inhalt erst nach dem Einklappen ausblenden
            Content.Visible = not State.Minimized
        end)
    else
        Window.Size = goal.Size
        Window.Position = goal.Position
        Content.Visible = not State.Minimized
    end

    -- Button-Symbole an den Zustand anpassen
    MaximizeButton.Text = State.Maximized and "><" or "[]"
    MinimizeButton.Text = State.Minimized and "+" or "-"
end

-- Minimieren: klappt auf die Titelleiste zusammen
local function toggleMinimize()
    State.Minimized = not State.Minimized
    if not State.Minimized then
        Content.Visible = true
    end
    applyWindowState(true)
end

-- Maximieren: größer, bleibt aber im Bildschirm
local function toggleMaximize()
    if State.Maximized then
        State.Maximized = false
    else
        State.Maximized = true
        State.Minimized = false
    end
    Content.Visible = true
    applyWindowState(true)
end

-- Schließen: Fenster ausblenden, der schwebende Button bleibt sichtbar
local function setWindowVisible(visible)
    State.WindowVisible = visible
    Window.Visible = visible
end

bind(CloseButton.MouseButton1Click, function()
    setWindowVisible(false)
end)
bind(MaximizeButton.MouseButton1Click, toggleMaximize)
bind(MinimizeButton.MouseButton1Click, toggleMinimize)

-- ===== VERSCHIEBEN (Maus und Touch) =====
local dragStartInput = Vector2.new(0, 0)
local dragStartWindow = Vector2.new(0, 0)

bind(TitleBar.InputBegan, function(input)
    local isPointer = input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch
    if not isPointer or State.Maximized then
        return
    end
    State.Dragging = true
    dragStartInput = Vector2.new(input.Position.X, input.Position.Y)
    dragStartWindow = Vector2.new(Window.AbsolutePosition.X, Window.AbsolutePosition.Y)
end)

bind(UserInputService.InputChanged, function(input)
    if not State.Dragging then
        return
    end
    local isMove = input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    if not isMove then
        return
    end
    local delta = Vector2.new(input.Position.X, input.Position.Y) - dragStartInput
    local target = clampToScreen(dragStartWindow + delta, Window.AbsoluteSize)
    Window.Position = UDim2.fromOffset(target.X, target.Y)
end)

bind(UserInputService.InputEnded, function(input)
    local isRelease = input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch
    if isRelease and State.Dragging then
        State.Dragging = false
        -- Neue Position merken, damit "Wiederherstellen" dorthin zurückkehrt
        State.NormalPosition = Vector2.new(Window.AbsolutePosition.X, Window.AbsolutePosition.Y)
    end
end)

-- Bei Änderung der Bildschirmgröße (Drehen des Handys) neu einpassen
bind(Workspace:GetPropertyChangedSignal("CurrentCamera"), function()
    local cam = Workspace.CurrentCamera
    if cam then
        bind(cam:GetPropertyChangedSignal("ViewportSize"), function()
            State.NormalSize = normalWindowSize()
            applyWindowState(false)
        end)
    end
end)

-- ===== SCHWEBENDER ÖFFNEN-BUTTON =====
local ToggleButton = create("TextButton", {
    Name = "FloatingToggle",
    Size = UDim2.fromOffset(CONFIG.TOGGLE_BUTTON_SIZE, CONFIG.TOGGLE_BUTTON_SIZE),
    Position = UDim2.new(1, -CONFIG.TOGGLE_BUTTON_SIZE - 12, 1, -CONFIG.TOGGLE_BUTTON_SIZE - 12),
    BackgroundColor3 = Theme.Accent,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Font = Theme.FontBold,
    Text = "CX",
    TextColor3 = Theme.Text,
    TextSize = 14,
    Visible = false,
    Parent = ScreenGui,
})
addCorner(ToggleButton, CONFIG.TOGGLE_BUTTON_SIZE / 2)
addStroke(ToggleButton, Theme.AccentHover, 1.5)
attachButtonFeedback(ToggleButton, Theme.Accent, Theme.AccentHover, Theme.PanelPressed)

local function refreshToggleButton()
    ToggleButton.Visible = not State.WindowVisible
end

bind(ToggleButton.MouseButton1Click, function()
    setWindowVisible(true)
    refreshToggleButton()
end)

bind(CloseButton.MouseButton1Click, refreshToggleButton)

-- Tastatur: RightShift öffnet und schließt das Fenster (nicht im Chat/Textfeld)
bind(UserInputService.InputBegan, function(input, gameProcessed)
    if gameProcessed then
        return
    end
    if input.KeyCode == CONFIG.OPEN_KEY then
        setWindowVisible(not State.WindowVisible)
        refreshToggleButton()
    end
end)

-- ===== TAB-SYSTEM =====
local TAB_LABEL_KEYS = {
    ["Dashboard"] = "Tab_Dashboard",
    ["Information"] = "Tab_Information",
    ["Movement"] = "Tab_Movement",
    ["Jump"] = "Tab_Jump",
    ["Player Browser"] = "Tab_PlayerBrowser",
    ["Character"] = "Tab_Character",
    ["Hitbox Debugger"] = "Tab_HitboxDebugger",
    ["Camera"] = "Tab_Camera",
    ["Visuals"] = "Tab_Visuals",
    ["Accessories"] = "Tab_Accessories",
    ["World"] = "Tab_World",
    ["Lighting"] = "Tab_Lighting",
    ["Performance"] = "Tab_Performance",
    ["Diagnostics"] = "Tab_Diagnostics",
    ["Settings"] = "Tab_Settings",
}

local TAB_NAMES = {
    "Dashboard",
    "Information",
    "Movement",
    "Jump",
    "Player Browser",
    "Character",
    "Hitbox Debugger",
    "Camera",
    "Visuals",
    "Accessories",
    "World",
    "Lighting",
    "Performance",
    "Diagnostics",
    "Settings",
}

-- Seitenleiste links mit den Tab-Buttons
local Sidebar = create("ScrollingFrame", {
    Name = "Sidebar",
    Position = UDim2.fromOffset(0, 0),
    Size = UDim2.new(0, CONFIG.TAB_BAR_WIDTH, 1, 0),
    BackgroundColor3 = Theme.Background,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    ScrollBarImageColor3 = Theme.Accent,
    CanvasSize = UDim2.new(0, 0, 0, 0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    Parent = Content,
})
addPadding(Sidebar, 6)
create("UIListLayout", {
    Padding = UDim.new(0, 4),
    SortOrder = Enum.SortOrder.LayoutOrder,
    Parent = Sidebar,
})

-- Bereich rechts für die Inhalte der Tabs
local PageArea = create("Frame", {
    Name = "PageArea",
    Position = UDim2.fromOffset(CONFIG.TAB_BAR_WIDTH, 0),
    Size = UDim2.new(1, -CONFIG.TAB_BAR_WIDTH, 1, 0),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    Parent = Content,
})

-- Tab-Registry: pro Tab ein Button und eine Seite (ScrollingFrame)
local Tabs = {}

local function setActiveTab(name)
    if not Tabs[name] then
        logMessage("ERROR", "Unbekannter Tab: " .. tostring(name))
        return
    end
    State.ActiveTab = name
    for tabName, tab in pairs(Tabs) do
        local active = tabName == name
        tab.Page.Visible = active
        tween(tab.Button, {
            BackgroundColor3 = active and Theme.Accent or Theme.Panel,
            TextColor3 = active and Theme.Text or Theme.SubText,
        }, CONFIG.HOVER_TIME)
    end
end

-- Erstellt Button und Seite für einen Tab. Die Inhalte füllen spätere Abschnitte.
local function createTab(name, order)
    local button = create("TextButton", {
        Name = "Tab_" .. name,
        Size = UDim2.new(1, 0, 0, 28),
        LayoutOrder = order,
        BackgroundColor3 = Theme.Panel,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Font = Theme.Font,
        Text = L(TAB_LABEL_KEYS[name] or "Common_Status"),
        TextColor3 = Theme.SubText,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = Sidebar,
    })
    addCorner(button, 7)
    addPadding(button, 8)

    local page = create("ScrollingFrame", {
        Name = "Page_" .. name,
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = Theme.Accent,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        Visible = false,
        Parent = PageArea,
    })
    addPadding(page, 8)
    create("UIListLayout", {
        Padding = UDim.new(0, 8),
        SortOrder = Enum.SortOrder.LayoutOrder,
        Parent = page,
    })

    attachButtonFeedback(button, Theme.Panel, Theme.PanelHover, Theme.PanelPressed)
    bind(button.MouseButton1Click, function()
        setActiveTab(name)
    end)

    Tabs[name] = { Button = button, Page = page }
    return page
end

-- Alle 15 Tabs anlegen
for index, name in ipairs(TAB_NAMES) do
    createTab(name, index)
end

-- Standardtab ist das Dashboard
setActiveTab("Dashboard")

-- Hinweis: Abschnitt 3 liefert die UI-Bausteine (Toggle, Slider, Button, Anzeige, Eingabefeld).
-- Abschnitt 3 füllt die Seiten über: getTabPage("Name") und die Tab-Namen aus TAB_NAMES.
local function getTabPage(name)
    local tab = Tabs[name]
    return tab and tab.Page or nil
end

--[[ ENDE ABSCHNITT 2/9 ]]

--[[ ===================================================================
    ABSCHNITT 3/9: UI-BAUSTEINE
    Enthält: Sektion, Button, Toggle, Slider, Anzeige, Eingabefeld,
             Live-Aktualisierung, Benachrichtigungen
    =================================================================== ]]

-- ===== SEKTION: Überschrift + Container für Zeilen =====
local function makeSection(page, titleText, order)
    local section = create("Frame", {
        Name = "Section_" .. titleText,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundColor3 = Theme.Panel,
        BorderSizePixel = 0,
        LayoutOrder = order or 0,
        Parent = page,
    })
    addCorner(section, 8)
    addPadding(section, 8)
    create("UIListLayout", {
        Padding = UDim.new(0, 6),
        SortOrder = Enum.SortOrder.LayoutOrder,
        Parent = section,
    })
    create("TextLabel", {
        Name = "Header",
        Size = UDim2.new(1, 0, 0, 16),
        LayoutOrder = 0,
        BackgroundTransparency = 1,
        Font = Theme.FontBold,
        Text = string.upper(titleText),
        TextColor3 = Theme.Accent,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = section,
    })
    return section
end

-- ===== BUTTON =====
-- onClick wird geschützt mit safeCall ausgeführt, damit Fehler das Menü nicht abbrechen
local function makeButton(parent, text, onClick, order, color)
    local button = create("TextButton", {
        Name = "Button_" .. text,
        Size = UDim2.new(1, 0, 0, 30),
        LayoutOrder = order or 1,
        BackgroundColor3 = color or Theme.Background,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Font = Theme.Font,
        Text = text,
        TextColor3 = Theme.Text,
        TextSize = 13,
        Parent = parent,
    })
    addCorner(button, 7)
    attachButtonFeedback(button, color or Theme.Background, Theme.PanelHover, Theme.PanelPressed)
    bind(button.MouseButton1Click, function()
        if onClick then
            safeCall("Button " .. text, onClick)
        end
    end)
    return button
end

-- ===== TOGGLE (An/Aus-Schalter) =====
-- Gibt ein Objekt mit Get() und Set(value) zurück
local function makeToggle(parent, text, initial, onChange, order)
    local value = initial == true

    local row = create("Frame", {
        Name = "Toggle_" .. text,
        Size = UDim2.new(1, 0, 0, 30),
        LayoutOrder = order or 1,
        BackgroundColor3 = Theme.Background,
        BorderSizePixel = 0,
        Parent = parent,
    })
    addCorner(row, 7)

    local label = create("TextLabel", {
        Size = UDim2.new(1, -60, 1, 0),
        Position = UDim2.fromOffset(10, 0),
        BackgroundTransparency = 1,
        Font = Theme.Font,
        Text = text,
        TextColor3 = Theme.Text,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Parent = row,
    })

    local track = create("TextButton", {
        Name = "Track",
        Size = UDim2.fromOffset(40, 20),
        Position = UDim2.new(1, -50, 0.5, -10),
        BackgroundColor3 = value and Theme.Accent or Theme.Stroke,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Text = "",
        Parent = row,
    })
    addCorner(track, 10)

    local knob = create("Frame", {
        Name = "Knob",
        Size = UDim2.fromOffset(16, 16),
        Position = value and UDim2.fromOffset(22, 2) or UDim2.fromOffset(2, 2),
        BackgroundColor3 = Theme.Text,
        BorderSizePixel = 0,
        Parent = track,
    })
    addCorner(knob, 8)

    local function render(animated)
        local trackColor = value and Theme.Accent or Theme.Stroke
        local knobPos = value and UDim2.fromOffset(22, 2) or UDim2.fromOffset(2, 2)
        if animated then
            tween(track, { BackgroundColor3 = trackColor }, CONFIG.HOVER_TIME)
            tween(knob, { Position = knobPos }, CONFIG.HOVER_TIME)
        else
            track.BackgroundColor3 = trackColor
            knob.Position = knobPos
        end
    end

    local function set(newValue, silent)
        value = newValue == true
        render(true)
        if not silent and onChange then
            safeCall("Toggle " .. text, onChange, value)
        end
    end

    bind(track.MouseButton1Click, function()
        set(not value)
    end)

    return {
        Get = function() return value end,
        Set = function(newValue) set(newValue, true) end,
        Frame = row,
    }
end

-- ===== SLIDER (Zahlenbereich per Maus oder Touch) =====
-- Gibt ein Objekt mit Get() und Set(number) zurück
local function makeSlider(parent, text, minValue, maxValue, initial, step, onChange, order)
    local value = math.clamp(initial or minValue, minValue, maxValue)
    local dragging = false

    local row = create("Frame", {
        Name = "Slider_" .. text,
        Size = UDim2.new(1, 0, 0, 44),
        LayoutOrder = order or 1,
        BackgroundColor3 = Theme.Background,
        BorderSizePixel = 0,
        Parent = parent,
    })
    addCorner(row, 7)

    local label = create("TextLabel", {
        Size = UDim2.new(1, -20, 0, 18),
        Position = UDim2.fromOffset(10, 4),
        BackgroundTransparency = 1,
        Font = Theme.Font,
        Text = text,
        TextColor3 = Theme.Text,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = row,
    })

    local valueLabel = create("TextLabel", {
        Size = UDim2.new(0, 80, 0, 18),
        Position = UDim2.new(1, -90, 0, 4),
        BackgroundTransparency = 1,
        Font = Theme.FontBold,
        Text = "",
        TextColor3 = Theme.Accent,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Right,
        Parent = row,
    })

    local track = create("Frame", {
        Name = "Track",
        Size = UDim2.new(1, -20, 0, 6),
        Position = UDim2.new(0, 10, 1, -14),
        BackgroundColor3 = Theme.Stroke,
        BorderSizePixel = 0,
        Active = true,
        Parent = row,
    })
    addCorner(track, 3)

    local fill = create("Frame", {
        Name = "Fill",
        Size = UDim2.new(0, 0, 1, 0),
        BackgroundColor3 = Theme.Accent,
        BorderSizePixel = 0,
        Parent = track,
    })
    addCorner(fill, 3)

    local knob = create("Frame", {
        Name = "Knob",
        Size = UDim2.fromOffset(14, 14),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0, 0, 0.5, 0),
        BackgroundColor3 = Theme.Text,
        BorderSizePixel = 0,
        Parent = track,
    })
    addCorner(knob, 7)

    -- Wert runden und auf Schrittweite bringen
    local function snap(raw)
        local s = step or 1
        local snapped = math.floor((raw - minValue) / s + 0.5) * s + minValue
        return math.clamp(snapped, minValue, maxValue)
    end

    local function decimals()
        if step and step < 1 then
            return 2
        end
        return 0
    end

    local function render()
        local ratio = 0
        if maxValue > minValue then
            ratio = (value - minValue) / (maxValue - minValue)
        end
        fill.Size = UDim2.new(ratio, 0, 1, 0)
        knob.Position = UDim2.new(ratio, 0, 0.5, 0)
        valueLabel.Text = string.format("%." .. decimals() .. "f", value)
    end

    local function setValue(newValue, silent)
        local snapped = snap(newValue)
        if snapped == value then
            render()
            return
        end
        value = snapped
        render()
        if not silent and onChange then
            safeCall("Slider " .. text, onChange, value)
        end
    end

    -- Position der Maus/des Fingers auf der Leiste in einen Wert umrechnen
    local function valueFromX(screenX)
        local absX = track.AbsolutePosition.X
        local width = track.AbsoluteSize.X
        if width <= 0 then
            return value
        end
        local ratio = math.clamp((screenX - absX) / width, 0, 1)
        return minValue + ratio * (maxValue - minValue)
    end

    bind(track.InputBegan, function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            setValue(valueFromX(input.Position.X))
        end
    end)

    bind(UserInputService.InputChanged, function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch) then
            setValue(valueFromX(input.Position.X))
        end
    end)

    bind(UserInputService.InputEnded, function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)

    render()

    return {
        Get = function() return value end,
        Set = function(newValue) setValue(newValue, true) end,
        Frame = row,
    }
end

-- ===== ANZEIGE (Zeile mit Beschriftung und Wert) =====
-- Gibt ein Objekt zurück, dessen Wert per Set(text) geändert wird
local function makeInfoRow(parent, labelText, initialValue, order)
    local row = create("Frame", {
        Name = "Info_" .. labelText,
        Size = UDim2.new(1, 0, 0, 24),
        LayoutOrder = order or 1,
        BackgroundColor3 = Theme.Background,
        BorderSizePixel = 0,
        Parent = parent,
    })
    addCorner(row, 6)

    create("TextLabel", {
        Size = UDim2.new(0.5, -8, 1, 0),
        Position = UDim2.fromOffset(10, 0),
        BackgroundTransparency = 1,
        Font = Theme.Font,
        Text = labelText,
        TextColor3 = Theme.SubText,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Parent = row,
    })

    local valueLabel = create("TextLabel", {
        Size = UDim2.new(0.5, -10, 1, 0),
        Position = UDim2.new(0.5, 0, 0, 0),
        BackgroundTransparency = 1,
        Font = Theme.FontBold,
        Text = tostring(initialValue or "-"),
        TextColor3 = Theme.Text,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Right,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Parent = row,
    })

    return {
        Frame = row,
        Set = function(text)
            valueLabel.Text = tostring(text)
        end,
        SetColor = function(color)
            valueLabel.TextColor3 = color
        end,
    }
end

-- ===== TEXTEINGABE =====
-- onSubmit bekommt den eingegebenen Text, wenn Enter gedrückt oder das Feld verlassen wird
local function makeTextInput(parent, placeholder, onSubmit, order)
    local box = create("TextBox", {
        Name = "Input_" .. placeholder,
        Size = UDim2.new(1, 0, 0, 30),
        LayoutOrder = order or 1,
        BackgroundColor3 = Theme.Background,
        BorderSizePixel = 0,
        ClearTextOnFocus = false,
        Font = Theme.Font,
        PlaceholderText = placeholder,
        PlaceholderColor3 = Theme.SubText,
        Text = "",
        TextColor3 = Theme.Text,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = parent,
    })
    addCorner(box, 7)
    addPadding(box, 8)

    bind(box.FocusLost, function(enterPressed)
        local text = box.Text
        if onSubmit and text ~= "" then
            safeCall("Eingabe " .. placeholder, onSubmit, text, enterPressed)
        end
    end)

    return box
end

-- ===== LIVE-AKTUALISIERUNG =====
-- Zeilen registrieren sich mit einer Funktion, die ihren Wert liefert.
-- Der Updater läuft gedrosselt, damit das Menü die Performance nicht belastet.
local LiveRows = {}
local LIVE_INTERVAL = 0.25
local liveAccumulator = 0

local function registerLive(infoRow, getter)
    table.insert(LiveRows, { Row = infoRow, Getter = getter })
end

local function updateLiveRows()
    for index = #LiveRows, 1, -1 do
        local entry = LiveRows[index]
        if entry.Row.Frame.Parent == nil then
            table.remove(LiveRows, index)
        else
            local ok, value = pcall(entry.Getter)
            if ok then
                entry.Row.Set(value)
            else
                entry.Row.Set(L("Fehler"))
                entry.Row.SetColor(Theme.Danger)
            end
        end
    end
end

bind(RunService.Heartbeat, function(dt)
    liveAccumulator = liveAccumulator + dt
    if liveAccumulator >= LIVE_INTERVAL then
        liveAccumulator = 0
        if State.WindowVisible and not State.Minimized then
            updateLiveRows()
        end
    end
end)

-- ===== BENACHRICHTIGUNGEN (Toasts) =====
local ToastHolder = create("Frame", {
    Name = "Toasts",
    Size = UDim2.new(0, 280, 0, 200),
    Position = UDim2.new(0.5, -140, 0, CONFIG.SCREEN_MARGIN + 6),
    BackgroundTransparency = 1,
    Parent = ScreenGui,
})
create("UIListLayout", {
    Padding = UDim.new(0, 6),
    HorizontalAlignment = Enum.HorizontalAlignment.Center,
    SortOrder = Enum.SortOrder.LayoutOrder,
    Parent = ToastHolder,
})

local toastCounter = 0

-- Zeigt eine kurze Meldung oben in der Mitte an
local function notify(message, level)
    toastCounter = toastCounter + 1
    local color = Theme.Accent
    if level == "ERROR" then
        color = Theme.Danger
    elseif level == "OK" then
        color = Theme.Success
    elseif level == "WARN" then
        color = Theme.Warning
    end

    local toast = create("TextLabel", {
        Name = "Toast",
        Size = UDim2.new(1, 0, 0, 28),
        LayoutOrder = toastCounter,
        BackgroundColor3 = Theme.Window,
        BorderSizePixel = 0,
        Font = Theme.FontBold,
        Text = tostring(message),
        TextColor3 = Theme.Text,
        TextSize = 12,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Parent = ToastHolder,
    })
    addCorner(toast, 7)
    addStroke(toast, color, 1)

    -- Farbiger Balken links
    create("Frame", {
        Size = UDim2.new(0, 3, 1, -8),
        Position = UDim2.fromOffset(4, 4),
        BackgroundColor3 = color,
        BorderSizePixel = 0,
        Parent = toast,
    })

    task.delay(2.5, function()
        if toast.Parent then
            local fade = tween(toast, { BackgroundTransparency = 1, TextTransparency = 1 }, 0.4)
            bind(fade.Completed, function()
                if toast.Parent then
                    toast:Destroy()
                end
            end)
        end
    end)
end

-- ===== KOMFORT: Zeile mit zwei Buttons nebeneinander =====
local function makeButtonRow(parent, leftText, leftFn, rightText, rightFn, order)
    local row = create("Frame", {
        Name = "ButtonRow",
        Size = UDim2.new(1, 0, 0, 30),
        LayoutOrder = order or 1,
        BackgroundTransparency = 1,
        Parent = parent,
    })
    create("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal,
        Padding = UDim.new(0, 6),
        SortOrder = Enum.SortOrder.LayoutOrder,
        Parent = row,
    })
    local left = makeButton(row, leftText, leftFn, 1)
    left.Size = UDim2.new(0.5, -3, 1, 0)
    local right = makeButton(row, rightText, rightFn, 2)
    right.Size = UDim2.new(0.5, -3, 1, 0)
    return left, right
end

--[[ ENDE ABSCHNITT 3/9 ]]

--[[ ===================================================================
    ABSCHNITT 4/9: CHARAKTER-ZUSTAND, RESPAWN, SERVER-ANBINDUNG
    Server-Gegenstück: Script "ControlXServer" in ServerScriptService
    (wird in Abschnitt 9 als eigene TXT-Datei geliefert)
    =================================================================== ]]

-- Zusätzliche Einstellungen für Sprung und Sprint
Settings.UseJumpHeight = false
Settings.JumpHeightValue = 7.2
Settings.SprintEnabled = false

-- ===== REMOTE-ANBINDUNG =====
-- Ein einziger RemoteFunction-Kanal. Der Server prüft jede Anfrage selbst.
local RemoteFolder = nil
local AdminRequest = nil

local function connectRemotes()
    local ok, folder = pcall(function()
        return ReplicatedStorage:WaitForChild(CONFIG.REMOTE_FOLDER_NAME, CONFIG.REMOTE_TIMEOUT)
    end)
    if not ok or not folder then
        logMessage("WARN", "Remote-Ordner nicht gefunden. Server-Aktionen sind deaktiviert.")
        return false
    end
    RemoteFolder = folder
    local requestOk, request = pcall(function()
        return folder:WaitForChild("AdminRequest", CONFIG.REMOTE_TIMEOUT)
    end)
    if not requestOk or not request then
        logMessage("WARN", "AdminRequest-Remote fehlt. Server-Aktionen sind deaktiviert.")
        return false
    end
    AdminRequest = request
    State.Connected = true
    return true
end

-- Sendet eine Anfrage an den Server und wartet begrenzt auf die Antwort
-- Rückgabe: ok (boolean), message (string)
local function invokeServer(action, payload)
    if not AdminRequest then
        return false, "Keine Verbindung zum Server"
    end

    local finished = false
    local success, response = false, "Zeitüberschreitung"

    task.spawn(function()
        local callOk, result = pcall(function()
            return AdminRequest:InvokeServer(action, payload)
        end)
        if callOk then
            success = result and result.ok == true
            response = result and result.message or "Keine Antwort"
        else
            success = false
            response = tostring(result)
        end
        finished = true
    end)

    local waited = 0
    while not finished and waited < CONFIG.REMOTE_TIMEOUT do
        task.wait(0.05)
        waited = waited + 0.05
    end

    if not finished then
        return false, "Zeitüberschreitung beim Server"
    end
    return success, response
end

-- Komfortfunktion: Anfrage senden und Ergebnis als Toast anzeigen
local function requestAction(action, payload, successText)
    local ok, message = invokeServer(action, payload)
    if ok then
        notify(successText or message, "OK")
    else
        notify(L("Fehler") .. ": " .. tostring(message), "ERROR")
        logMessage("ERROR", "Aktion " .. tostring(action) .. ": " .. tostring(message))
    end
    return ok, message
end

-- ===== CHARAKTER-ZUSTAND =====
-- Wendet die gespeicherten Bewegungswerte auf den aktuellen Humanoid an
local function applyMovementSettings()
    local humanoid = State.Humanoid
    if not humanoid or not humanoid.Parent then
        return
    end

    local ok, err = pcall(function()
        humanoid.WalkSpeed = Settings.Sprint and Settings.SprintSpeed or Settings.WalkSpeed

        if Settings.UseJumpHeight then
            humanoid.UseJumpPower = false
            humanoid.JumpHeight = Settings.JumpHeightValue
        else
            humanoid.UseJumpPower = true
            humanoid.JumpPower = Settings.JumpPower
        end
    end)

    if not ok then
        logMessage("ERROR", "Bewegung konnte nicht angewendet werden: " .. tostring(err))
    end
end

-- Wird bei jedem Spawn ausgeführt: alte Verbindungen trennen, neue aufbauen
local function onCharacterAdded(character)
    disconnectBucket("Character")

    State.Character = character
    State.Humanoid = nil
    State.RootPart = nil

    local humanoid = character:WaitForChild("Humanoid", CONFIG.REMOTE_TIMEOUT)
    local root = character:WaitForChild("HumanoidRootPart", CONFIG.REMOTE_TIMEOUT)

    if not humanoid or not root then
        logMessage("ERROR", "Charakter unvollständig (Humanoid oder HumanoidRootPart fehlt)")
        return
    end

    State.Humanoid = humanoid
    State.RootPart = root

    -- Einstellungen nach dem Spawn erneut anwenden
    applyMovementSettings()

    -- Sicherheit: Wenn der Server die Werte überschreibt, werden sie wieder gesetzt
    bind(humanoid:GetPropertyChangedSignal(L("WalkSpeed")), function()
        if Settings.Sprint then
            if humanoid.WalkSpeed ~= Settings.SprintSpeed then
                humanoid.WalkSpeed = Settings.SprintSpeed
            end
        end
    end, "Character")

    bind(humanoid.Died, function()
        State.Humanoid = nil
        State.RootPart = nil
        logMessage("INFO", "Charakter gestorben")
    end, "Character")

    logMessage("INFO", "Charakter bereit")
end

-- Erster Spawn plus jeder weitere Respawn
local function setupCharacterTracking()
    local function onPlayerCharacter(character)
        if character then
            safeCall("Charakter-Setup", onCharacterAdded, character)
        end
    end

    if LocalPlayer.Character then
        onPlayerCharacter(LocalPlayer.Character)
    end
    bind(LocalPlayer.CharacterAdded, onPlayerCharacter)
end

-- ===== SPRINT =====
-- Gedrückt halten von LeftShift oder Umschalten über das Movement-Menü
local function setSprint(enabled)
    Settings.Sprint = enabled == true
    applyMovementSettings()
end

bind(UserInputService.InputBegan, function(input, gameProcessed)
    if gameProcessed then
        return
    end
    if input.KeyCode == Enum.KeyCode.LeftShift and Settings.SprintEnabled then
        setSprint(true)
    end
end)

bind(UserInputService.InputEnded, function(input)
    if input.KeyCode == Enum.KeyCode.LeftShift and Settings.SprintEnabled then
        setSprint(false)
    end
end)

-- ===== LESEN DER CHARAKTERWERTE (für Anzeigen) =====
local function currentHealth()
    if State.Humanoid then
        return string.format("%d / %d", math.floor(State.Humanoid.Health), math.floor(State.Humanoid.MaxHealth))
    end
    return "kein Charakter"
end

local function currentWalkSpeed()
    if State.Humanoid then
        return string.format("%.1f", State.Humanoid.WalkSpeed)
    end
    return "-"
end

local function currentJump()
    if State.Humanoid then
        if State.Humanoid.UseJumpPower then
            return string.format("Power %.1f", State.Humanoid.JumpPower)
        end
        return string.format("Höhe %.1f", State.Humanoid.JumpHeight)
    end
    return "-"
end

local function currentHumanoidState()
    if State.Humanoid then
        return tostring(State.Humanoid:GetState().Name)
    end
    return "-"
end

-- ===== START DER VERBINDUNGEN =====
task.spawn(function()
    connectRemotes()
end)

setupCharacterTracking()

-- Hinweis: Abschnitt 5 baut die Tabs Dashboard, Information, Movement und Jump.
-- Alle Inhalte nutzen die Funktionen aus den Abschnitten 3 und 4.

--[[ ENDE ABSCHNITT 4/9 ]]

--[[ ===================================================================
    ABSCHNITT 5/9: DASHBOARD, INFORMATION, MOVEMENT, JUMP
    =================================================================== ]]

-- Reset-Hooks: Jeder Tab registriert hier seine Rücksetz-Funktion.
-- Das Dashboard ruft alle Hooks auf, ohne spätere lokale Funktionen zu brauchen.
local ResetHooks = {}

-- Gemeinsame Ablage für Widgets, die von außen aktualisiert werden müssen
local Widgets = {}

-- Bildwiederholrate (FPS) über ein Zeitfenster von einer Sekunde messen
local fpsFrames = 0
local fpsTimer = 0
local currentFps = 0

bind(RunService.Heartbeat, function(dt)
    fpsFrames = fpsFrames + 1
    fpsTimer = fpsTimer + dt
    if fpsTimer >= 1 then
        currentFps = math.floor(fpsFrames / fpsTimer + 0.5)
        fpsFrames = 0
        fpsTimer = 0
    end
end)

-- ===== TAB: DASHBOARD =====
local function buildDashboard(page)
    local status = makeSection(page, L("Status"), 1)
    Widgets.DashPlayer = makeInfoRow(status, L("Spieler"), LocalPlayer.Name, 1)
    Widgets.DashChar = makeInfoRow(status, L("Charakter"), "-", 2)
    Widgets.DashHealth = makeInfoRow(status, L("Leben"), "-", 3)
    Widgets.DashFps = makeInfoRow(status, L("FPS"), "-", 4)
    Widgets.DashServer = makeInfoRow(status, L("Server"), "-", 5)

    registerLive(Widgets.DashChar, currentHumanoidState)
    registerLive(Widgets.DashHealth, currentHealth)
    registerLive(Widgets.DashFps, function() return currentFps end)
    registerLive(Widgets.DashServer, function()
        if State.Connected then
            return "verbunden"
        end
        return "nicht verbunden"
    end)

    local quick = makeSection(page, L("Schnellaktionen"), 2)
    makeToggle(quick, L("Sprint erlauben (LeftShift)"), Settings.SprintEnabled, function(value)
        Settings.SprintEnabled = value
        if not value then
            setSprint(false)
        end
    end, 1)

    makeButtonRow(quick, L("Alles zurücksetzen"), function()
        for _, hook in pairs(ResetHooks) do
            safeCall("Reset-Hook", hook)
        end
        notify(L("Alle Werte zurückgesetzt"), "OK")
    end, L("Fehler leeren"), function()
        table.clear(LogEntries)
        notify(L("Protokoll geleert"), "OK")
    end, 2)
end

-- ===== TAB: INFORMATION =====
local function buildInformation(page)
    local player = makeSection(page, L("Spieler"), 1)
    makeInfoRow(player, L("Anzeigename"), LocalPlayer.DisplayName, 1)
    makeInfoRow(player, L("Benutzername"), LocalPlayer.Name, 2)
    makeInfoRow(player, L("User-ID"), LocalPlayer.UserId, 3)
    makeInfoRow(player, L("Account-Alter (Tage)"), LocalPlayer.AccountAge, 4)

    local game_ = makeSection(page, L("Spiel"), 2)
    makeInfoRow(game_, L("Spielname"), game.Name, 1)
    makeInfoRow(game_, L("Place-ID"), game.PlaceId, 2)
    makeInfoRow(game_, L("Job-ID"), string.sub(game.JobId, 1, 8) .. "...", 3)

    local tool = makeSection(page, L("Über CONTROL X"), 3)
    makeInfoRow(tool, L("Version"), "4.0", 1)
    makeInfoRow(tool, L("Typ"), "LocalScript", 2)
    local logRow = makeInfoRow(tool, L("Protokolleinträge"), "0", 3)
    registerLive(logRow, function() return #LogEntries end)
end

-- ===== TAB: MOVEMENT =====
local function buildMovement(page)
    local speed = makeSection(page, L("Geschwindigkeit"), 1)

    makeSlider(speed, L("WalkSpeed"), 0, 200, Settings.WalkSpeed, 1, function(value)
        Settings.WalkSpeed = value
        applyMovementSettings()
    end, 1)

    makeSlider(speed, L("SprintSpeed"), 16, 200, Settings.SprintSpeed, 1, function(value)
        Settings.SprintSpeed = value
        applyMovementSettings()
    end, 2)

    local sprint = makeSection(page, L("Sprint"), 2)
    makeToggle(sprint, L("Sprint aktivieren"), Settings.SprintEnabled, function(value)
        Settings.SprintEnabled = value
        if not value then
            setSprint(false)
        end
    end, 1)
    makeToggle(sprint, L("Sprint dauerhaft an"), false, function(value)
        setSprint(value)
    end, 2)

    local live = makeSection(page, L("Aktuell"), 3)
    local speedRow = makeInfoRow(live, L("WalkSpeed am Humanoid"), "-", 1)
    registerLive(speedRow, currentWalkSpeed)

    local resetWalk = function()
        Settings.WalkSpeed = Defaults.WalkSpeed
        Settings.SprintSpeed = 32
        Settings.Sprint = false
        Settings.SprintEnabled = false
        applyMovementSettings()
    end
    ResetHooks.Movement = resetWalk

    makeButton(page, L("Movement zurücksetzen"), function()
        resetWalk()
        notify(L("Movement zurückgesetzt"), "OK")
    end, 4, Theme.Panel)
end

-- ===== TAB: JUMP =====
local function buildJump(page)
    local jump = makeSection(page, L("Sprungkraft"), 1)

    makeToggle(jump, L("Sprunghöhe statt Sprungkraft verwenden"), Settings.UseJumpHeight, function(value)
        Settings.UseJumpHeight = value
        applyMovementSettings()
    end, 1)

    makeSlider(jump, L("JumpPower"), 0, 300, Settings.JumpPower, 1, function(value)
        Settings.JumpPower = value
        applyMovementSettings()
    end, 2)

    makeSlider(jump, L("JumpHeight"), 0, 50, Settings.JumpHeightValue, 0.5, function(value)
        Settings.JumpHeightValue = value
        applyMovementSettings()
    end, 3)

    local live = makeSection(page, L("Aktuell"), 2)
    local jumpRow = makeInfoRow(live, L("Sprung am Humanoid"), "-", 1)
    registerLive(jumpRow, currentJump)

    local resetJump = function()
        Settings.JumpPower = Defaults.JumpPower
        Settings.JumpHeightValue = Defaults.JumpHeight
        Settings.UseJumpHeight = false
        applyMovementSettings()
    end
    ResetHooks.Jump = resetJump

    makeButton(page, L("Jump zurücksetzen"), function()
        resetJump()
        notify(L("Jump zurückgesetzt"), "OK")
    end, 3, Theme.Panel)
end

-- Builder-Tabelle: Abschnitt 9 ruft jeden Builder für seinen Tab auf
local TabBuilders = {
    ["Dashboard"] = buildDashboard,
    ["Information"] = buildInformation,
    ["Movement"] = buildMovement,
    ["Jump"] = buildJump,
}

--[[ ENDE ABSCHNITT 5/9 ]]

--[[ ===================================================================
    ABSCHNITT 6/9: PLAYER BROWSER, CHARACTER, HITBOX DEBUGGER
    =================================================================== ]]

-- Zustand für den Player Browser
local Browser = {
    Selected = nil,       -- ausgewählter Player
    Spectating = false,
    ListHolder = nil,     -- Container für die Spielerzeilen
    InfoRows = {},
}

-- ===== HILFSFUNKTION: Körperteile eines Charakters =====
local function getBodyParts(character)
    local parts = {}
    if not character then
        return parts
    end
    for _, child in ipairs(character:GetChildren()) do
        if child:IsA("BasePart") then
            table.insert(parts, child)
        end
    end
    table.sort(parts, function(a, b)
        return a.Name < b.Name
    end)
    return parts
end

-- Gesamtgröße (Bounding Box) eines Charakters
local function characterBounds(character)
    if not character then
        return nil, nil
    end
    local ok, cf, size = pcall(function()
        return character:GetBoundingBox()
    end)
    if ok then
        return cf, size
    end
    return nil, nil
end

-- ===== TAB: PLAYER BROWSER =====
local function clearChildrenOf(container)
    for _, child in ipairs(container:GetChildren()) do
        if child:IsA("GuiObject") then
            child:Destroy()
        end
    end
end

local function describePlayer(target)
    local character = target.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    local distance = "-"
    local myRoot = State.RootPart
    local theirRoot = character and character:FindFirstChild("HumanoidRootPart")
    if myRoot and theirRoot then
        distance = string.format("%.0f Studs", (myRoot.Position - theirRoot.Position).Magnitude)
    end
    return {
        Name = target.Name,
        Display = target.DisplayName,
        Team = target.Team and target.Team.Name or "keines",
        Health = humanoid and string.format("%d / %d", math.floor(humanoid.Health), math.floor(humanoid.MaxHealth)) or "-",
        WalkSpeed = humanoid and string.format("%.1f", humanoid.WalkSpeed) or "-",
        Distance = distance,
    }
end

local function setSpectate(target)
    local camera = Workspace.CurrentCamera
    if not camera then
        notify(L("Keine Kamera verfügbar"), "ERROR")
        return
    end

    if target == nil then
        -- Zurück zum eigenen Charakter
        Browser.Spectating = false
        camera.CameraSubject = State.Humanoid
        notify(L("Spectate beendet"), "OK")
        return
    end

    local character = target.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if not humanoid then
        notify(L("Spieler hat keinen Charakter"), "WARN")
        return
    end

    Browser.Spectating = true
    camera.CameraSubject = humanoid
    notify(L("Spectate: ") .. target.Name, "OK")
end

local refreshPlayerList

local function refreshInfoPanel(infoSection)
    clearChildrenOf(infoSection)
    if not Browser.Selected or not Browser.Selected.Parent then
        makeInfoRow(infoSection, L("Auswahl"), "kein Spieler", 1)
        return
    end
    local data = describePlayer(Browser.Selected)
    makeInfoRow(infoSection, L("Name"), data.Name, 1)
    makeInfoRow(infoSection, L("Anzeigename"), data.Display, 2)
    makeInfoRow(infoSection, L("Team"), data.Team, 3)
    makeInfoRow(infoSection, L("Leben"), data.Health, 4)
    makeInfoRow(infoSection, L("WalkSpeed"), data.WalkSpeed, 5)
    makeInfoRow(infoSection, L("Entfernung"), data.Distance, 6)
end

refreshPlayerList = function()
    local holder = Browser.ListHolder
    if not holder then
        return
    end
    clearChildrenOf(holder)

    for index, target in ipairs(Players:GetPlayers()) do
        local isSelected = Browser.Selected == target
        local row = makeButton(holder, target.Name, function()
            Browser.Selected = target
            refreshPlayerList()
        end, index, isSelected and Theme.Accent or Theme.Background)
        row.Size = UDim2.new(1, 0, 0, 26)
    end
end

local function buildPlayerBrowser(page)
    local list = makeSection(page, L("Spieler"), 1)
    Browser.ListHolder = list

    makeButton(list, L("Liste aktualisieren"), function()
        refreshPlayerList()
    end, 999, Theme.Panel)

    local info = makeSection(page, L("Ausgewählter Spieler"), 2)
    local infoPanel = info

    makeButtonRow(page, L("Spectate starten"), function()
        if not Browser.Selected then
            notify(L("Bitte zuerst einen Spieler wählen"), "WARN")
            return
        end
        setSpectate(Browser.Selected)
    end, "Spectate beenden", function()
        setSpectate(nil)
    end, 3)

    -- Detailansicht regelmäßig aktualisieren
    registerLive(
        makeInfoRow(page, L("Status"), "-", 4),
        function()
            if Browser.Spectating and Browser.Selected then
                return "Beobachte " .. Browser.Selected.Name
            end
            return "frei"
        end
    )

    refreshInfoPanel(infoPanel)
    refreshPlayerList()

    bind(Players.PlayerAdded, function()
        refreshPlayerList()
    end)
    bind(Players.PlayerRemoving, function(leaving)
        if Browser.Selected == leaving then
            Browser.Selected = nil
            if Browser.Spectating then
                setSpectate(nil)
            end
        end
        refreshPlayerList()
    end)
end

-- ===== TAB: CHARACTER =====
local function buildCharacter(page)
    local vitals = makeSection(page, L("Werte"), 1)
    local hpRow = makeInfoRow(vitals, L("Leben"), "-", 1)
    local wsRow = makeInfoRow(vitals, L("WalkSpeed"), "-", 2)
    local jpRow = makeInfoRow(vitals, L("Sprung"), "-", 3)
    local stateRow = makeInfoRow(vitals, L("Humanoid-Status"), "-", 4)
    local maxRow = makeInfoRow(vitals, L("Max. Leben"), "-", 5)

    registerLive(hpRow, currentHealth)
    registerLive(wsRow, currentWalkSpeed)
    registerLive(jpRow, currentJump)
    registerLive(stateRow, currentHumanoidState)
    registerLive(maxRow, function()
        if State.Humanoid then
            return string.format("%.0f", State.Humanoid.MaxHealth)
        end
        return "-"
    end)

    local parts = makeSection(page, L("Körperteile"), 2)
    local partInfo = makeSection(page, L("Details"), 3)

    local function showPart(part)
        clearChildrenOf(partInfo)
        makeInfoRow(partInfo, L("Name"), part.Name, 1)
        makeInfoRow(partInfo, L("Größe"), string.format("%.2f x %.2f x %.2f", part.Size.X, part.Size.Y, part.Size.Z), 2)
        makeInfoRow(partInfo, L("Masse"), string.format("%.2f", part.Mass), 3)
        makeInfoRow(partInfo, L("Material"), part.Material.Name, 4)
        makeInfoRow(partInfo, L("Transparenz"), string.format("%.2f", part.Transparency), 5)
        makeInfoRow(partInfo, L("Kollision"), tostring(part.CanCollide), 6)
    end

    local function rebuildParts()
        clearChildrenOf(parts)
        local list = getBodyParts(State.Character)
        if #list == 0 then
            makeInfoRow(parts, L("Keine Teile"), "kein Charakter", 1)
            return
        end
        for index, part in ipairs(list) do
            makeButton(parts, part.Name, function()
                showPart(part)
            end, index, Theme.Background).Size = UDim2.new(1, 0, 0, 26)
        end
    end

    rebuildParts()

    -- Teile beim nächsten Respawn neu aufbauen
    bind(LocalPlayer.CharacterAdded, function()
        task.wait(0.2)
        rebuildParts()
    end)

    makeButton(page, L("Körperteile neu laden"), rebuildParts, 4, Theme.Panel)
end

-- ===== TAB: HITBOX DEBUGGER =====
local HitboxFolder = create("Folder", {
    Name = "ControlXHitboxes",
    Parent = Workspace,
})

local Hitbox = {
    Enabled = false,
    Transparency = Settings.HitboxTransparency,
    InfoRows = {},
    PartRows = nil,
}

local function clearHitboxes()
    for _, child in ipairs(HitboxFolder:GetChildren()) do
        child:Destroy()
    end
end

-- Zeichnet für jeden Körperteil eine SelectionBox
local function drawHitboxes()
    clearHitboxes()
    if not Hitbox.Enabled or not State.Character then
        return
    end
    for _, part in ipairs(getBodyParts(State.Character)) do
        local box = create("SelectionBox", {
            Name = part.Name,
            Adornee = part,
            Color3 = Theme.Accent,
            LineThickness = 0.03,
            SurfaceTransparency = Hitbox.Transparency,
            SurfaceColor3 = Theme.Accent,
            Transparency = Hitbox.Transparency,
            Parent = HitboxFolder,
        })
        if not box then
            logMessage("ERROR", "SelectionBox konnte nicht erstellt werden")
        end
    end
end

local function setHitboxTransparency(value)
    Hitbox.Transparency = value
    Settings.HitboxTransparency = value
    for _, box in ipairs(HitboxFolder:GetChildren()) do
        if box:IsA("SelectionBox") then
            box.SurfaceTransparency = value
            box.Transparency = value
        end
    end
end

local function buildHitboxDebugger(page)
    local controls = makeSection(page, L("Anzeige"), 1)

    makeToggle(controls, L("Charakter-Bounds zeigen"), false, function(value)
        Hitbox.Enabled = value
        drawHitboxes()
    end, 1)

    makeSlider(controls, L("Transparenz"), 0, 1, Hitbox.Transparency, 0.05, function(value)
        setHitboxTransparency(value)
    end, 2)

    local debug = makeSection(page, L("Debug-Informationen"), 2)
    local countRow = makeInfoRow(debug, L("Körperteile"), "-", 1)
    local sizeRow = makeInfoRow(debug, L("Gesamtgröße"), "-", 2)
    local centerRow = makeInfoRow(debug, L("Mittelpunkt"), "-", 3)

    registerLive(countRow, function()
        return #getBodyParts(State.Character)
    end)
    registerLive(sizeRow, function()
        local _, size = characterBounds(State.Character)
        if size then
            return string.format("%.1f x %.1f x %.1f", size.X, size.Y, size.Z)
        end
        return "-"
    end)
    registerLive(centerRow, function()
        local cf = characterBounds(State.Character)
        if cf then
            local p = cf.Position
            return string.format("%.1f, %.1f, %.1f", p.X, p.Y, p.Z)
        end
        return "-"
    end)

    local parts = makeSection(page, L("Körperteile untersuchen"), 3)
    local detail = makeSection(page, L("Details"), 4)

    local function inspect(part)
        clearChildrenOf(detail)
        makeInfoRow(detail, L("Name"), part.Name, 1)
        makeInfoRow(detail, L("Größe"), string.format("%.2f x %.2f x %.2f", part.Size.X, part.Size.Y, part.Size.Z), 2)
        makeInfoRow(detail, L("Position Y"), string.format("%.2f", part.Position.Y), 3)
        makeInfoRow(detail, L("Anker verankert"), tostring(part.Anchored), 4)
    end

    local function rebuildPartButtons()
        clearChildrenOf(parts)
        for index, part in ipairs(getBodyParts(State.Character)) do
            makeButton(parts, part.Name, function()
                inspect(part)
            end, index, Theme.Background).Size = UDim2.new(1, 0, 0, 26)
        end
    end

    rebuildPartButtons()

    -- Nach jedem Respawn: Boxen neu zeichnen und Buttons aktualisieren
    bind(LocalPlayer.CharacterAdded, function()
        task.wait(0.3)
        drawHitboxes()
        rebuildPartButtons()
    end)
end

-- Builder registrieren
TabBuilders["Player Browser"] = buildPlayerBrowser
TabBuilders["Character"] = buildCharacter
TabBuilders["Hitbox Debugger"] = buildHitboxDebugger

--[[ ENDE ABSCHNITT 6/9 ]]

--[[ ===================================================================
    ABSCHNITT 7/9: CAMERA, VISUALS, ACCESSORIES
    =================================================================== ]]

-- ===== TAB: CAMERA =====
local function applyCameraSettings()
    local camera = Workspace.CurrentCamera
    if camera then
        camera.FieldOfView = Settings.FieldOfView
    end
    local ok, err = pcall(function()
        LocalPlayer.CameraMaxZoomDistance = Settings.ZoomDistance
        LocalPlayer.CameraMinZoomDistance = math.min(0.5, Settings.ZoomDistance)
    end)
    if not ok then
        logMessage("ERROR", "Zoom konnte nicht gesetzt werden: " .. tostring(err))
    end
end

local function resetCamera()
    Settings.FieldOfView = Defaults.FieldOfView
    Settings.ZoomDistance = Defaults.ZoomDistance
    local camera = Workspace.CurrentCamera
    if camera then
        camera.CameraType = Enum.CameraType.Custom
        if State.Humanoid and not Browser.Spectating then
            camera.CameraSubject = State.Humanoid
        end
    end
    applyCameraSettings()
end

local function buildCamera(page)
    local lens = makeSection(page, L("Objektiv"), 1)

    makeSlider(lens, L("Field of View"), 30, 120, Settings.FieldOfView, 1, function(value)
        Settings.FieldOfView = value
        applyCameraSettings()
    end, 1)

    makeSlider(lens, L("Zoom-Distanz"), 1, 400, Settings.ZoomDistance, 1, function(value)
        Settings.ZoomDistance = value
        applyCameraSettings()
    end, 2)

    local live = makeSection(page, L("Aktuell"), 2)
    local fovRow = makeInfoRow(live, L("FOV (live)"), "-", 1)
    local zoomRow = makeInfoRow(live, L("Zoom (live)"), "-", 2)
    registerLive(fovRow, function()
        local camera = Workspace.CurrentCamera
        return camera and string.format("%.0f", camera.FieldOfView) or "-"
    end)
    registerLive(zoomRow, function()
        return string.format("%.1f", LocalPlayer.CameraMaxZoomDistance)
    end)

    makeButton(page, L("Kamera zurücksetzen"), function()
        resetCamera()
        notify(L("Kamera zurückgesetzt"), "OK")
    end, 3, Theme.Panel)

    ResetHooks.Camera = resetCamera
end

-- ===== TAB: VISUALS =====
-- Fadenkreuz: zwei dünne Linien in der Bildschirmmitte
local CrosshairGui = create("Frame", {
    Name = "Crosshair",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(20, 20),
    BackgroundTransparency = 1,
    Visible = false,
    Parent = ScreenGui,
})
create("Frame", {
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(2, 14),
    BackgroundColor3 = Theme.Text,
    BorderSizePixel = 0,
    Parent = CrosshairGui,
})
create("Frame", {
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(14, 2),
    BackgroundColor3 = Theme.Text,
    BorderSizePixel = 0,
    Parent = CrosshairGui,
})

-- Debug-Overlay oben links: FPS, Position, Ping
local OverlayLabel = create("TextLabel", {
    Name = "DebugOverlay",
    Position = UDim2.fromOffset(8, 8),
    Size = UDim2.fromOffset(220, 60),
    BackgroundTransparency = 0.4,
    BackgroundColor3 = Theme.Background,
    BorderSizePixel = 0,
    Font = Enum.Font.Code,
    Text = "",
    TextColor3 = Theme.Text,
    TextSize = 12,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Top,
    Visible = false,
    Parent = ScreenGui,
})
addPadding(OverlayLabel, 6)

-- Namensanzeige über dem eigenen Kopf (nur lokal sichtbar)
local NameTagState = { Gui = nil }

local function removeNameTag()
    if NameTagState.Gui then
        NameTagState.Gui:Destroy()
        NameTagState.Gui = nil
    end
end

local function applyNameTag(character)
    removeNameTag()
    if not Settings.ShowNameTag or not character then
        return
    end
    local head = character:WaitForChild("Head", CONFIG.REMOTE_TIMEOUT)
    if not head then
        return
    end
    local gui = create("BillboardGui", {
        Name = "ControlXNameTag",
        Adornee = head,
        Size = UDim2.fromOffset(160, 30),
        StudsOffset = Vector3.new(0, 1.8, 0),
        AlwaysOnTop = true,
        Parent = head,
    })
    create("TextLabel", {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Font = Theme.FontBold,
        Text = LocalPlayer.DisplayName,
        TextColor3 = Theme.Accent,
        TextStrokeTransparency = 0.5,
        TextSize = 14,
        Parent = gui,
    })
    NameTagState.Gui = gui
end

local function setNameTag(enabled)
    Settings.ShowNameTag = enabled
    applyNameTag(State.Character)
end

-- Overlay-Text, wird gedrosselt über die Live-Aktualisierung gesetzt
local function refreshOverlay()
    if not Settings.ShowOverlay then
        OverlayLabel.Visible = false
        return
    end
    OverlayLabel.Visible = true
    local pos = State.RootPart and State.RootPart.Position
    local posText = pos and string.format("%.0f, %.0f, %.0f", pos.X, pos.Y, pos.Z) or "-"
    OverlayLabel.Text = string.format(
        "FPS: %d\nPos: %s\nPing: %d ms",
        currentFps,
        posText,
        math.floor(LocalPlayer:GetNetworkPing() * 1000)
    )
end

Settings.ShowOverlay = false

local function buildVisuals(page)
    local display = makeSection(page, L("Anzeige"), 1)

    makeToggle(display, L("Fadenkreuz"), Settings.ShowCrosshair, function(value)
        Settings.ShowCrosshair = value
        CrosshairGui.Visible = value
    end, 1)

    makeToggle(display, L("Lokale Namensanzeige"), Settings.ShowNameTag, function(value)
        setNameTag(value)
    end, 2)

    makeToggle(display, L("Debug-Overlay (FPS, Position, Ping)"), Settings.ShowOverlay, function(value)
        Settings.ShowOverlay = value
        refreshOverlay()
    end, 3)

    local hint = makeSection(page, L("Hinweis"), 2)
    makeInfoRow(hint, L("Sichtbar"), "nur für dich", 1)

    -- Overlay regelmäßig aktualisieren
    registerLive(makeInfoRow(page, L("Overlay-Status"), "-", 3), function()
        refreshOverlay()
        return Settings.ShowOverlay and "aktiv" or "aus"
    end)

    -- Namensanzeige beim Respawn neu aufbauen
    bind(LocalPlayer.CharacterAdded, function(character)
        task.wait(0.2)
        applyNameTag(character)
    end)
end

-- ===== TAB: ACCESSORIES =====
-- Zubehör am eigenen Charakter ein- und ausblenden (nur lokal)
local AccessoryState = { Hidden = false }

local function setAccessoriesHidden(hidden)
    AccessoryState.Hidden = hidden
    local character = State.Character
    if not character then
        return
    end
    for _, accessory in ipairs(character:GetChildren()) do
        if accessory:IsA("Accessory") then
            local handle = accessory:FindFirstChild("Handle")
            if handle and handle:IsA("BasePart") then
                handle.LocalTransparencyModifier = hidden and 1 or 0
            end
        end
    end
end

local function countAccessories()
    local count = 0
    if State.Character then
        for _, child in ipairs(State.Character:GetChildren()) do
            if child:IsA("Accessory") then
                count = count + 1
            end
        end
    end
    return count
end

local function buildAccessories(page)
    local info = makeSection(page, L("Zubehör"), 1)
    local countRow = makeInfoRow(info, L("Anzahl am Charakter"), "-", 1)
    registerLive(countRow, countAccessories)

    makeToggle(info, L("Zubehör ausblenden"), AccessoryState.Hidden, function(value)
        setAccessoriesHidden(value)
    end, 2)

    makeButton(page, L("Zubehör neu anwenden"), function()
        setAccessoriesHidden(AccessoryState.Hidden)
        notify(L("Zubehör aktualisiert"), "OK")
    end, 2, Theme.Panel)

    bind(LocalPlayer.CharacterAdded, function()
        task.wait(0.3)
        setAccessoriesHidden(AccessoryState.Hidden)
    end)

    ResetHooks.Accessories = function()
        setAccessoriesHidden(false)
    end
end

TabBuilders["Camera"] = buildCamera
TabBuilders["Visuals"] = buildVisuals
TabBuilders["Accessories"] = buildAccessories

--[[ ENDE ABSCHNITT 7/9 ]]

--[[ ===================================================================
    ABSCHNITT 8/9: WORLD, LIGHTING, PERFORMANCE
    =================================================================== ]]

-- ===== TAB: WORLD =====
local function applyWorldSettings()
    local ok, err = pcall(function()
        Workspace.Gravity = Settings.Gravity
    end)
    if not ok then
        logMessage("ERROR", "Gravitation nicht gesetzt: " .. tostring(err))
    end
end

local function resetWorld()
    Settings.Gravity = Defaults.Gravity
    applyWorldSettings()
end

local function buildWorld(page)
    local physics = makeSection(page, L("Physik"), 1)

    makeSlider(physics, L("Gravitation"), 0, 500, Settings.Gravity, 1, function(value)
        Settings.Gravity = value
        applyWorldSettings()
    end, 1)

    local time = makeSection(page, L("Uhrzeit"), 2)
    makeSlider(time, L("Uhrzeit (Stunden)"), 0, 24, Settings.ClockTime, 0.5, function(value)
        Settings.ClockTime = value
        Lighting.ClockTime = value
    end, 1)

    makeButton(time, L("Uhrzeit für alle Spieler senden"), function()
        requestAction("SetTime", { ClockTime = Settings.ClockTime }, "Uhrzeit auf dem Server gesetzt")
    end, 2, Theme.Panel)

    local live = makeSection(page, L("Aktuell"), 3)
    local gRow = makeInfoRow(live, L("Gravitation (live)"), "-", 1)
    registerLive(gRow, function()
        return string.format("%.1f", Workspace.Gravity)
    end)

    makeButton(page, L("Welt zurücksetzen"), function()
        resetWorld()
        notify(L("Welt zurückgesetzt"), "OK")
    end, 4, Theme.Panel)

    ResetHooks.World = resetWorld
end

-- ===== TAB: LIGHTING =====
local function applyLightingSettings()
    local ok, err = pcall(function()
        Lighting.Brightness = Settings.Brightness
        Lighting.GlobalShadows = Settings.Shadows
    end)
    if not ok then
        logMessage("ERROR", "Lighting nicht gesetzt: " .. tostring(err))
    end
end

local function resetLighting()
    Settings.Brightness = Defaults.Brightness
    Settings.Shadows = Defaults.Shadows
    applyLightingSettings()
end

local function buildLighting(page)
    local light = makeSection(page, L("Licht"), 1)

    makeSlider(light, L("Brightness"), 0, 10, Settings.Brightness, 0.1, function(value)
        Settings.Brightness = value
        applyLightingSettings()
    end, 1)

    makeToggle(light, L("Schatten"), Settings.Shadows, function(value)
        Settings.Shadows = value
        applyLightingSettings()
    end, 2)

    local live = makeSection(page, L("Aktuell"), 2)
    local bRow = makeInfoRow(live, L("Brightness (live)"), "-", 1)
    local sRow = makeInfoRow(live, L("Schatten (live)"), "-", 2)
    registerLive(bRow, function() return string.format("%.1f", Lighting.Brightness) end)
    registerLive(sRow, function() return tostring(Lighting.GlobalShadows) end)

    makeButton(page, L("Lighting zurücksetzen"), function()
        resetLighting()
        notify(L("Lighting zurückgesetzt"), "OK")
    end, 3, Theme.Panel)

    ResetHooks.Lighting = resetLighting
end

-- ===== TAB: PERFORMANCE =====
-- Anzahl der Objekte im Workspace wird über Ereignisse mitgezählt,
-- damit nicht jeder Frame den ganzen Workspace durchsuchen muss.
local WorkspaceCount = 0

local function initWorkspaceCount()
    WorkspaceCount = #Workspace:GetDescendants()
end

initWorkspaceCount()

bind(Workspace.DescendantAdded, function()
    WorkspaceCount = WorkspaceCount + 1
end)
bind(Workspace.DescendantRemoving, function()
    WorkspaceCount = math.max(0, WorkspaceCount - 1)
end)

local function memoryText()
    local ok, mb = pcall(function()
        return Stats:GetTotalMemoryUsageMb()
    end)
    if ok then
        return string.format("%.1f MB", mb)
    end
    return "nicht verfügbar"
end

local function buildPerformance(page)
    local system = makeSection(page, L("System"), 1)
    local memRow = makeInfoRow(system, L("Speicherverbrauch"), "-", 1)
    local fpsRow = makeInfoRow(system, L("FPS"), "-", 2)
    local pingRow = makeInfoRow(system, L("Ping"), "-", 3)

    registerLive(memRow, memoryText)
    registerLive(fpsRow, function() return currentFps end)
    registerLive(pingRow, function()
        return string.format("%d ms", math.floor(LocalPlayer:GetNetworkPing() * 1000))
    end)

    local world = makeSection(page, L("Workspace"), 2)
    local playersRow = makeInfoRow(world, L("Spieler im Server"), "-", 1)
    local objectsRow = makeInfoRow(world, L("Objekte im Workspace"), "-", 2)

    registerLive(playersRow, function()
        return #Players:GetPlayers()
    end)
    registerLive(objectsRow, function()
        return WorkspaceCount
    end)

    local diag = makeSection(page, L("Diagnostik"), 3)
    local frameRow = makeInfoRow(diag, L("Frame-Zeit"), "-", 1)
    registerLive(frameRow, function()
        if currentFps > 0 then
            return string.format("%.1f ms", 1000 / currentFps)
        end
        return "-"
    end)
end

TabBuilders["Lighting"] = buildLighting
TabBuilders["World"] = buildWorld
TabBuilders["Performance"] = buildPerformance

--[[ ENDE ABSCHNITT 8/9 ]]

--[[ ===================================================================
    ABSCHNITT 9/9: DIAGNOSTICS, SETTINGS, ABSCHLUSS
    =================================================================== ]]

-- ===== TAB: DIAGNOSTICS =====
-- Testfunktionen prüfen Kernfunktionen und geben das Ergebnis im Protokoll aus
local function runSelfTests()
    local results = {}

    local function check(name, condition)
        table.insert(results, { Name = name, Passed = condition == true })
    end

    check("Services geladen", Players ~= nil and TweenService ~= nil)
    check("ScreenGui vorhanden", ScreenGui ~= nil and ScreenGui.Parent ~= nil)
    check("Tabs angelegt", #TAB_NAMES == 15)
    check("Alle Tabs haben Builder", (function()
        for _, name in ipairs(TAB_NAMES) do
            if not TabBuilders[name] then
                return false
            end
        end
        return true
    end)())
    check("Remote verbunden", State.Connected)
    check("Charakter bereit", State.Humanoid ~= nil)

    return results
end

local DiagnosticsState = { ResultRows = nil }

local function buildDiagnostics(page)
    local status = makeSection(page, L("Status"), 1)
    local remoteRow = makeInfoRow(status, L("Server-Verbindung"), "-", 1)
    local charRow = makeInfoRow(status, L("Charakter"), "-", 2)
    local errRow = makeInfoRow(status, L("Fehler im Protokoll"), "-", 3)

    registerLive(remoteRow, function()
        return State.Connected and "verbunden" or "getrennt"
    end)
    registerLive(charRow, function()
        return State.Humanoid and "bereit" or "fehlt"
    end)
    registerLive(errRow, function()
        local count = 0
        for _, entry in ipairs(LogEntries) do
            if entry.Level == "ERROR" then
                count = count + 1
            end
        end
        return count
    end)

    local tests = makeSection(page, L("Funktionstests"), 2)
    local testResults = makeSection(page, L("Testergebnisse"), 3)
    DiagnosticsState.ResultRows = testResults

    makeButton(tests, L("Tests ausführen"), function()
        clearChildrenOf(testResults)
        local results = runSelfTests()
        local passed = 0
        for index, result in ipairs(results) do
            if result.Passed then
                passed = passed + 1
            end
            makeInfoRow(testResults, result.Name, result.Passed and "OK" or "FEHLER", index)
        end
        makeInfoRow(testResults, L("Ergebnis"), passed .. " / " .. #results, #results + 1)
        notify(passed .. " von " .. #results .. " Tests bestanden", passed == #results and "OK" or "WARN")
    end, 1, Theme.Panel)

    local log = makeSection(page, L("Protokoll (letzte 15)"), 3)
    local function renderLog()
        clearChildrenOf(log)
        local start = math.max(1, #LogEntries - 14)
        if #LogEntries == 0 then
            makeInfoRow(log, L("Einträge"), "keine", 1)
            return
        end
        for index = start, #LogEntries do
            local entry = LogEntries[index]
            local row = makeInfoRow(log, entry.Level, entry.Message, index - start + 1)
            if entry.Level == "ERROR" then
                row.SetColor(Theme.Danger)
            elseif entry.Level == "WARN" then
                row.SetColor(Theme.Warning)
            end
        end
    end
    renderLog()

    makeButtonRow(page, L("Protokoll aktualisieren"), renderLog, "Ausgabe in Konsole", function()
        for _, entry in ipairs(LogEntries) do
            print(string.format("[CONTROL X][%s] %s", entry.Level, entry.Message))
        end
        notify(L("Protokoll in die Konsole geschrieben"), "OK")
    end, 4)
end

-- ===== TAB: SETTINGS =====
local function buildSettings(page)
    local interface = makeSection(page, L("Oberfläche"), 1)

    makeToggle(interface, L("Benachrichtigungen anzeigen"), true, function(value)
        ToastHolder.Visible = value
    end, 1)

    makeToggle(interface, L("Schwebenden Button anzeigen"), true, function(value)
        if not value then
            ToggleButton.Visible = false
        else
            refreshToggleButton()
        end
    end, 2)

    local window = makeSection(page, L("Fenster"), 2)
    makeButton(window, L("Fenster zentrieren und normal setzen"), function()
        State.Maximized = false
        State.Minimized = false
        State.NormalSize = normalWindowSize()
        State.NormalPosition = centeredWindowPosition(State.NormalSize)
        setWindowVisible(true)
        refreshToggleButton()
        applyWindowState(true)
    end, 1, Theme.Panel)

    local reset = makeSection(page, L("Zurücksetzen"), 3)
    makeButton(reset, L("Alle Einstellungen zurücksetzen"), function()
        for _, hook in pairs(ResetHooks) do
            safeCall("Reset-Hook", hook)
        end
        notify(L("Alle Einstellungen zurückgesetzt"), "OK")
    end, 1, Theme.Danger)

    local about = makeSection(page, L("Info"), 4)
    makeInfoRow(about, L("Programm"), "CONTROL X 4.0", 1)
    makeInfoRow(about, L("Öffnen/Schließen"), "RightShift oder CX-Button", 2)
    makeInfoRow(about, L("Sprint"), "LeftShift (wenn aktiviert)", 3)
end

TabBuilders["Diagnostics"] = buildDiagnostics
TabBuilders["Settings"] = buildSettings

-- ===== ABSCHLUSS: ALLE TABS AUFBAUEN =====
local function buildAllTabs()
    for _, name in ipairs(TAB_NAMES) do
        local page = getTabPage(name)
        local builder = TabBuilders[name]
        if page and builder then
            local ok, err = pcall(builder, page)
            if not ok then
                logMessage("ERROR", "Tab '" .. name .. "' konnte nicht aufgebaut werden: " .. tostring(err))
            end
        else
            logMessage("ERROR", "Kein Builder für Tab '" .. tostring(name) .. "'")
        end
    end
end

showLanguageSelect(ScreenGui, function()
    for name, tab in pairs(Tabs) do
        tab.Button.Text = L(TAB_LABEL_KEYS[name])
    end
    buildAllTabs()
    applyMovementSettings()
    applyCameraSettings()
    notify(L("Common_Loaded"), "OK")
end)
logMessage("INFO", "CONTROL X 4.0 gestartet")

--[[ ===================================================================
    ENDE DES LOCALSCRIPTS CONTROL X 4.0
    =================================================================== ]]
