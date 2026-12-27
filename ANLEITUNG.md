# TubeHaus in Home Assistant – Anleitung

Stand: 27. Dezember 2026

## Was ist TubeHaus und was macht diese App

Mit dieser App läuft [TubeHaus](https://github.com/biolend83/tubehaus) direkt in Home Assistant: werbefreies YouTube für den ganzen Haushalt, ohne Google-Konto. Abos, Verlauf, Playlists und Fortsetzungspunkte teilen sich alle Geräte, im Browser oder in den TubeHaus-Apps für Android, Android TV, Windows, macOS und Linux.

Die App packt die offiziellen TubeHaus-Images (Server und Weboberfläche) in eine einzige Home-Assistant-App. Sie stammt nicht vom TubeHaus-Projekt selbst. Fragen zur App gehören ins [App-Repository](https://github.com/v-knalltuete/tubehaus-ha/issues), Fragen zu TubeHaus selbst ins [TubeHaus-Projekt](https://github.com/biolend83/tubehaus/issues).

## Voraussetzungen

Du brauchst Home Assistant OS oder eine Supervised-Installation, denn nur dort gibt es Apps. Mit Home Assistant Container oder Core geht es nicht.

- **Prozessor:** amd64 (normaler PC, NUC, Mini-PC) oder aarch64 (zum Beispiel Raspberry Pi 4 oder 5)
- **Speicher:** ein paar Gigabyte frei für die App. Videos, die du auf dem Server speicherst, brauchen zusätzlich Platz.
- **Internet:** ein normaler Heimanschluss. Für den Zugriff von unterwegs zählt der Upload, weil jedes Video über deinen Anschluss zu Hause läuft.

## Installation

Die Installation dauert etwa zehn Minuten. Den größten Teil davon baut Home Assistant die App aus den TubeHaus-Images.

1. In Home Assistant **Einstellungen → Apps → App Store** öffnen.
2. Oben rechts auf **⋮ → Repositorys** tippen und diese Adresse hinzufügen: `https://github.com/v-knalltuete/tubehaus-ha`
3. Die Seite neu laden. Unter „TubeHaus for Home Assistant (unofficial)“ erscheint **TubeHaus**.
4. **TubeHaus** öffnen und auf **Installieren** tippen.
5. Nach der Installation **Starten** antippen. Im Reiter **Info** kannst du „Beim Booten starten“ und „Watchdog“ eingeschaltet lassen.

Die Weboberfläche liegt auf Port **8796**. Ist der bei dir schon belegt, änderst du ihn im Reiter **Konfiguration** unter **Netzwerk**.

## Ersteinrichtung

Beim ersten Start erzeugt TubeHaus einen 6-stelligen Einrichtungscode. Nur mit diesem Code kann jemand den Server einrichten.

1. In der App den Reiter **Protokoll** öffnen und auf die Zeile `TubeHaus setup code: 123456` warten.
2. Auf **Weboberfläche öffnen** tippen oder `http://<deine-HA-Adresse>:8796` im Browser aufrufen.
3. Den Code eingeben und wählen, wie TubeHaus genutzt wird:
   - **Nur ich** oder **Familie** (ein Konto pro Person): richtig, sobald TubeHaus von außen erreichbar sein soll
   - **Ohne Anmeldung**: nur, wenn TubeHaus ausschließlich im Heimnetz läuft
4. Ein Konto anlegen. Der Kontoname hat 3 bis 24 Zeichen und besteht nur aus Kleinbuchstaben, Ziffern und Unterstrich, zum Beispiel `anna`.
5. In TubeHaus unter **Einstellungen → Server-Einstellungen** den Haken bei **Registrierung nur mit Einladung** setzen und ganz unten speichern. Dann kann sich niemand selbst ein Konto anlegen, und weitere Personen lädst du per Link oder QR-Code ein.

Für die Einladungslinks trägst du in der App-Konfiguration unter **public\_url** die Adresse ein, unter der TubeHaus erreichbar ist, etwa `http://192.168.178.10:8796` oder deine eigene Domain.

### Umzug von einer bestehenden TubeHaus-Installation

Läuft TubeHaus schon woanders, etwa per Docker oder als selbst gebaute lokale App, nimmst du deine Mediathek per Export mit. Konten, Server-Einstellungen und auf dem Server gespeicherte Videos ziehen nicht mit um.

1. In der alten Installation **Einstellungen → Deine Daten → Exportieren → TubeHaus-Sicherung** wählen. Die Datei enthält Abos, Verlauf, Fortsetzungspunkte, Playlists, Likes und Gruppen. Jede Person exportiert ihr eigenes Konto.
2. Die alte Installation stoppen, damit Port 8796 frei wird.
3. Die neue App starten und wie oben einrichten.
4. In der neuen App **Einstellungen → Deine Daten → Aus Datei importieren** wählen und die Sicherung hochladen.
5. Auf allen Geräten in der TubeHaus-App neu anmelden.

Die alte Installation erst löschen, wenn in der neuen alles angekommen ist.

## Apps verbinden

Alle Geräte mit demselben Konto teilen sich Abos, Abo-Gruppen, Verlauf, Playlists und Likes. Einstellungen wie Qualität oder Startseite gelten dagegen nur auf dem jeweiligen Gerät.

- **Browser:** `http://<deine-HA-Adresse>:8796` öffnen und anmelden.
- **Handy, Tablet, Android TV:** Die TubeHaus-App von den [TubeHaus-Releases](https://github.com/biolend83/tubehaus/releases) installieren, dann unter **Einstellungen → TubeHaus-Server** die Adresse eintragen, Kontoname und Passwort angeben und auf **Verbinden** tippen.
- **App-Updates:** Die Android-App lädt neue Versionen selbst herunter. Fragt Android, womit die Datei geöffnet werden soll, wählst du **Paketinstallation** und erlaubst die Installation aus dieser Quelle.

Auf einem Chromebook installierst du die Android-App über die Linux-Umgebung mit aktiviertem ADB-Debugging und `adb install`.

## Zugriff von unterwegs

Am einfachsten ist Tailscale, am bequemsten eine eigene Domain mit Portfreigabe. Einen Cloudflare-Tunnel solltest du für TubeHaus nicht nehmen. In jedem Fall läuft jedes Video über den Upload deines Anschlusses zu Hause.

| Weg | Aufwand | Offen im Internet | Auf jedem Gerät nötig | Geeignet für |
| --- | --- | --- | --- | --- |
| Tailscale | etwa 15 Minuten | nein | Tailscale-App | die meisten, auch Android TV auf Reisen |
| Eigene Domain mit Portfreigabe | etwa 45 Minuten | ja, nur TubeHaus | nichts | Haushalte, die ohne VPN-App schauen wollen |
| Cloudflare-Tunnel | gering | ja | nichts | nicht für TubeHaus |

### Tailscale

1. In Home Assistant die App **Tailscale** aus dem Community-Katalog installieren und starten.
2. Über **Weboberfläche öffnen** bei Tailscale anmelden, zum Beispiel mit einem Google-Konto.
3. Auf login.tailscale.com unter **Machines** beim Eintrag „homeassistant“ über **⋯ → Disable key expiry** das Ablaufen abschalten. Dort steht auch die Adresse `100.x.y.z`.
4. Auf Handy oder Android TV die Tailscale-App installieren und mit demselben Konto anmelden.
5. In der TubeHaus-App `http://100.x.y.z:8796` eintragen. Diese Adresse funktioniert zu Hause und unterwegs.

Android erlaubt immer nur ein VPN gleichzeitig. Ist ein anderes VPN aktiv, etwa ein kommerzieller Anbieter, erreicht die App TubeHaus nicht.

### Eigene Domain mit Portfreigabe

So erreichen Handy und Fernseher TubeHaus unter einer eigenen Adresse wie `https://tube.example.de`, ohne VPN-App. Cloudflare dient dabei nur als Telefonbuch, die Videos kommen direkt von deinem Anschluss.

So hängt alles zusammen:

1. Das Handy fragt Cloudflare nach `tube.example.de` und bekommt deine öffentliche IPv4-Adresse zurück. Danach ist Cloudflare nicht mehr beteiligt.
2. Das Handy verbindet sich verschlüsselt mit deiner FRITZ!Box auf Port 443.
3. Die FRITZ!Box leitet weiter an einen HTTPS-Eingang auf dem Home-Assistant-Rechner, zum Beispiel Port 8443. Dort sitzt ein Reverse Proxy mit gültigem Zertifikat.
4. Der Proxy reicht die Anfrage an TubeHaus auf Port 8796 weiter.
5. Ändert sich deine Internetadresse, meist nachts, trägt die Home-Assistant-Integration **Cloudflare** die neue Adresse von selbst ein.

Voraussetzung ist eine eigene öffentliche IPv4-Adresse. Bei DS-Lite-Anschlüssen geht das so nicht. Deine Adresse zeigt die FRITZ!Box unter **Internet → Online-Monitor**.

**Schritt 1: HTTPS-Eingang einrichten**

Bewährt hat sich die App **Caddy 2**. Sie holt das Zertifikat von Let’s Encrypt selbst und kommt dabei mit der einen Freigabe auf Port 443 aus, Port 80 bleibt zu.

1. In Home Assistant **Einstellungen → Apps → App Store → ⋮ → Repositorys** öffnen und `https://github.com/einschmidt/hassio-addons` hinzufügen.
2. Die App **Caddy 2** installieren, aber noch nicht starten.
3. Im Konfigurationsordner der App eine Datei `Caddyfile` anlegen. Du erreichst ihn über die Samba-Freigabe **addon\_configs** oder mit dem Studio Code Server, im Unterordner, der auf `_caddy-2` endet. Inhalt:

```
{
	admin off
	https_port 8443
	auto_https disable_redirects
}

tube.example.de {
	reverse_proxy 127.0.0.1:8796
}
```

4. Die App starten und im **Protokoll** auf `certificate obtained successfully` warten. Das klappt erst, wenn die Freigabe aus Schritt 2 und der Eintrag aus Schritt 3 stehen. Caddy versucht es danach von selbst erneut.

Caddy lauscht so auf Port 8443 und lässt die Ports 80 und 443 des Rechners frei, falls sie schon belegt sind. Wer lieber den **Nginx Proxy Manager** nimmt, richtet dort einen Proxy Host auf `<deine-HA-Adresse>:8796` mit Websockets und einem Let’s-Encrypt-Zertifikat per DNS Challenge ein.

**Schritt 2: Freigabe in der FRITZ!Box**

1. **Internet → Freigaben → Portfreigaben → Gerät für Freigaben hinzufügen** öffnen.
2. Den Home-Assistant-Rechner wählen und darunter die IPv4-Adresse prüfen. Gerätenamen trügen manchmal: Stimmt die Adresse nicht, ganz unten **IP-Adresse manuell eingeben** wählen.
3. Den Haken bei **Selbstständige Portfreigaben** auslassen.
4. **Neue Freigabe → Portfreigabe → Andere Anwendung** wählen und eintragen: Bezeichnung `TubeHaus`, Protokoll **TCP**, Port an Gerät **8443 bis 8443** (der Port aus Schritt 1), Port extern gewünscht **443**, **Freigabe nur für IPv4**.
5. Mit **OK** bestätigen und unten auf der Seite noch einmal speichern.

**Schritt 3: Eintrag bei Cloudflare**

1. Auf dash.cloudflare.com deine Domain öffnen, dann **DNS → Records**.
2. Gibt es schon einen Eintrag `tube`, etwa von einem Cloudflare-Tunnel, ihn löschen. Die anderen Einträge nicht anfassen. Den Hostnamen auch aus der Cloudflared-App entfernen.
3. **Add record**: Typ **A**, Name `tube`, IPv4-Adresse = deine öffentliche Adresse, **Proxy status aus**. Die Wolke muss grau sein („DNS only“), sonst laufen die Videos doch wieder über Cloudflare.

**Schritt 4: Adresse automatisch aktuell halten**

1. Bei Cloudflare unter **My Profile → API Tokens → Create Token** die Vorlage **Edit zone DNS** wählen.
2. Die Berechtigung **Zone · Zone · Read** ergänzen, sodass zwei Rechte gesetzt sind: DNS bearbeiten und Zone lesen.
3. Unter **Zone Resources** nur deine Domain wählen und kein Ablaufdatum setzen. Dann **Create Token** und den Schlüssel kopieren. Er wird nur einmal angezeigt und gehört in niemandes Hände.
4. In Home Assistant **Einstellungen → Geräte & Dienste → Integration hinzufügen → Cloudflare** wählen, den Schlüssel einfügen, die Domain wählen und **nur** `tube.example.de` ankreuzen. Andere angekreuzte Einträge würden ebenfalls überschrieben, etwa die eines Cloudflare-Tunnels.

Die Integration prüft die Adresse von sich aus nur in größeren Abständen. Wechselt deine Internetadresse jede Nacht, hilft eine kleine Automation: Mit der **FRITZ!Box Tools**-Integration gibt es einen Sensor für die externe IP-Adresse. Ändert sich sein Wert, ruft die Automation nach 15 Sekunden die Aktion `cloudflare.update_records` auf und zur Sicherheit fünf Minuten später noch einmal.

**Schritt 5: TubeHaus anpassen**

1. In der TubeHaus-App-Konfiguration **public\_url** auf `https://tube.example.de` setzen.
2. Unter **trusted\_proxies** die Adresse des Proxys eintragen. Läuft er selbst als App in Home Assistant, ist das meist `172.30.32.0/23`.
3. Die App neu starten.
4. In TubeHaus prüfen, dass **Registrierung nur mit Einladung** eingeschaltet ist.

**Test:** Am Handy WLAN und VPN ausschalten, in der TubeHaus-App `https://tube.example.de` eintragen, anmelden und ein Video abspielen.

Zwei Dinge solltest du wissen. Ohne den Eintrag unter **trusted\_proxies** sehen alle Besucher für TubeHaus aus wie der Proxy und teilen sich eine einzige Sperre für falsche Passwörter. Und mit „DNS only“ ist deine Internetadresse zu Hause öffentlich sichtbar, deshalb gehört hinter diese Freigabe nur TubeHaus.

### Warum kein Cloudflare-Tunnel

Cloudflare zählt Verkehr über öffentliche Tunnel-Adressen in den Free-, Pro- und Business-Tarifen zu seinen Video-Beschränkungen und kann bei Verstößen Inhalte umleiten oder andere Maßnahmen ergreifen ([Cloudflare: Delivering videos](https://developers.cloudflare.com/fundamentals/reference/policies-compliances/delivering-videos-with-cloudflare/)). Das kann auch andere Dienste auf derselben Domain treffen, zum Beispiel deinen Home-Assistant-Zugang.

## Sicherheit

Sobald TubeHaus über eine eigene Domain erreichbar ist, schützt allein dein Passwort dein Konto. Die Anmeldeseite sieht jeder, der die Adresse kennt.

- **Passwort:** mindestens 16 Zeichen, nirgendwo sonst benutzt, am besten aus einem Passwort-Manager. Kontonamen wie Vornamen sind leicht zu erraten.
- **Nur mit Einladung:** verhindert, dass Fremde ein neues Konto anlegen. Ein bestehendes Konto schützt es nicht.
- **Anmeldesperre:** TubeHaus bremst wiederholte falsche Passwörter. Hinter einem Reverse Proxy wirkt das nur mit dem richtigen Eintrag unter **trusted\_proxies**.
- **Nur TubeHaus freigeben:** Die Portfreigabe führt nur zu TubeHaus, nicht zu Home Assistant.
- **Aktuell bleiben:** Updates der App bald installieren, sobald Home Assistant sie anzeigt.

TubeHaus selbst kennt keine Zwei-Faktor-Anmeldung. Ein vorgeschalteter Dienst wie Authelia könnte einen Code abfragen, die TubeHaus-Apps kommen an so einer Abfrage aber meist nicht vorbei. Mit Tailscale steht TubeHaus gar nicht offen im Internet.

## Updates und Backups

Neue TubeHaus-Versionen erscheinen in Home Assistant wie bei jeder anderen App als Update, meist innerhalb eines Tages nach dem Release. Dahinter steckt eine tägliche Prüfung im App-Repository: Sobald eine neue Server-Version und ihre Images veröffentlicht sind, wird die Version der App erhöht.

- **Update installieren:** unter **Einstellungen → Apps → TubeHaus → Aktualisieren**. Home Assistant baut die App dann neu, das dauert ein paar Minuten.
- **Automatisch:** In der App kannst du **Automatische Updates** einschalten.
- **Backups:** Abos, Verlauf, Konten und Einstellungen liegen im Speicher der App und sind Teil deiner Home-Assistant-Backups. Videos, die du auf dem Server speicherst, bleiben draußen, weil sie sehr groß werden können.

Die Versionsnummer der App entspricht der TubeHaus-Server-Version, auf der sie aufbaut. Die Änderungen jeder Version stehen in den [TubeHaus-Releases](https://github.com/biolend83/tubehaus/releases).

## Tipps für die TubeHaus-App

Die Startseite der App ist ein Empfehlungs-Feed, der auf dem Gerät aus dem lernt, was du schaust. Wer vor allem seine Abos sehen will, stellt die App so ein:

- **Abo-Feed:** Der Tab **Abos** unten in der Leiste zeigt nur neue Videos deiner Kanäle, die neuesten oben. Filter wie **Heute**, **Nicht angesehen** oder **Weiterschauen** grenzen ihn ein.
- **Ohne Empfehlungen starten:** **Einstellungen → Feeds & Fokus → Startseiten-Feed ausschalten**. Die App öffnet dann direkt mit den Abos.
- **Gruppen:** Im Tab Abos über **Verwalten** Gruppen anlegen. Ein Gruppen-Tab zeigt pro Kanal das neueste, noch nicht angesehene Video der letzten 7 Tage, wahlweise der letzten 30 Tage.
- **Angesehenes ausblenden:** **Feeds & Fokus → Angesehene Videos ausblenden**.
- **Qualität:** Unter **Einstellungen → Qualität** getrennt für WLAN und mobile Daten wählen, etwa 1080p und 720p. Das schont Datenvolumen und den Upload zu Hause.
- **Originaltitel:** YouTube übersetzt Titel automatisch in die Sprache der App. Wer Originaltitel will, stellt unter **Sprache & Region** die Sprache auf Englisch und lässt die Region auf Deutschland.
- **KI-Assistent:** Unter **Einstellungen → Integrationen** lässt sich ein Dienst mit OpenAI-kompatibler Schnittstelle eintragen, etwa [OpenRouter](https://openrouter.ai) mit der Adresse `https://openrouter.ai/api/v1`. Im Transkript eines Videos erscheint dann **KI fragen**.

Die Bezeichnungen stammen aus der Android-App und können sich mit neuen Versionen leicht ändern.

## Fehlerbehebung

| Problem | Ursache | Lösung |
| --- | --- | --- |
| Kein Einrichtungscode im Protokoll | TubeHaus wurde schon einmal eingerichtet | Mit dem bestehenden Konto anmelden. Für einen Neuanfang die App deinstallieren, dabei die Daten löschen, und neu installieren. |
| Installation bricht ab | Die Images der neuen Version sind noch nicht da, oder das Internet war kurz weg | Nach einer Stunde erneut **Installieren** oder **Neu bauen** |
| App startet und stoppt gleich wieder | Ein Teil von TubeHaus ist beendet | Im Reiter **Protokoll** nach der ersten Fehlermeldung suchen |
| Weboberfläche lädt nicht | Port 8796 belegt oder falsche Adresse | Unter **Konfiguration → Netzwerk** einen anderen Port wählen |
| Unterwegs lädt nichts | Tailscale aus, ein anderes VPN aktiv, oder in der App steht noch die Heimadresse | Tailscale einschalten und `http://100.x.y.z:8796` eintragen |
| Videos ruckeln unterwegs | Zu wenig Upload zu Hause | Qualität bei mobilen Daten auf 720p oder 480p stellen |
| Einstellungen speichern zeigt einen Fehler 502 | Die Adresse führt gerade nicht bis zu TubeHaus, etwa während eines Umbaus | Zu Hause über `http://<deine-HA-Adresse>:8796` speichern |

## Quellen

- [TubeHaus-Projekt auf GitHub](https://github.com/biolend83/tubehaus)
- [Home-Assistant-App für TubeHaus](https://github.com/v-knalltuete/tubehaus-ha)
- [Tailscale-App für Home Assistant](https://github.com/hassio-addons/app-tailscale)
- [Cloudflare: Delivering videos](https://developers.cloudflare.com/fundamentals/reference/policies-compliances/delivering-videos-with-cloudflare/)
