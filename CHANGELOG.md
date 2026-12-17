# Changelog

## 0.8.7 - 2026-12-18

### Fixed
- A site that sends back an error page no longer fills the player with its code: the message
  is one short line, and long messages no longer run off the top of the screen
- What extensions keep for a day or longer is no longer lost when Shu restarts, so a book
  you're listening to doesn't need its source site again after a restart

## 0.8.6 - 2026-12-03

### Changed
- When the audio can't be reached at all, the error says so and suggests another network or
  a VPN, instead of "Failed to open <link>"

## 0.8.5 - 2026-12-01

### Fixed
- Driving mode: once the screen goes dark, the volume buttons now play, pause and go back
  instead of only changing the volume

## 0.8.4 - 2026-11-28

### Fixed
- Linux and Windows: updating from Settings in the first seconds after starting Shu failed with
  a "No such file or directory" error and only worked on the second try
- Computers: the cover stays sharp while it flies from the player bar into the player and back,
  instead of going blurry on the way

## 0.8.3 - 2026-11-28

### Fixed
- Android 14 and older: no more black band under the gesture bar, and a phone on its side
  uses the whole screen beside the camera instead of being boxed away from it

### Changed
- The tab bar at the bottom of the phone layout is shorter, so the tabs sit closer to the
  gesture bar instead of high above it
- Driving mode on Android says what the volume buttons do once the screen goes dark (volume up
  plays or pauses, volume down goes back 15 seconds)

## 0.8.2 - 2026-11-27

### New
- A download for iPhone and iPad (`shu-ios.ipa`), installed with a sideloading app such as
  SideStore; torrent books don't play there

### Changed
- On tablets the player bar works like the phone's mini player: pull it up and the player
  follows your finger, drag the player down to fold it back, swipe the bar sideways to stop.
  With a mouse on a computer nothing changes
- Phones on their side have the tabs on a rail down the left side instead of the bottom bar,
  so pages keep their height; it scrolls when the screen is too short for all of them
- The player on a phone on its side: the cover as tall as the screen, its buttons (with speed,
  sleep timer and bookmark) in one row beside it, and the controls at full size underneath,
  instead of everything shrunk below a bar
- Driving mode on a phone on its side (a car mount) puts the big play button and "Back 15 s"
  side by side, both large
- On a phone on its side, page titles sit in a lower bar, so more of each page shows

### Fixed
- On tablets the side bar, Home and the player bar no longer run into the status bar at the top
  or the home indicator at the bottom
- Driving mode on tablets covers the whole screen, side bar included, so nothing stays lit next
  to it when it goes black
- Driving mode's black screen dims the backlight on iPhone and iPad too (your own brightness
  comes back when you leave it or switch apps)
- The cover stays sharp while you pull the player up or drag it down, instead of going blurry
  on the way
- About > View licenses on a computer: the list of packages was hidden under the side bar, and
  the side bar stayed dimmed until you went back

## 0.8.1 - 2026-11-26

### Changed
- Phones turned on their side keep the phone layout (bottom bar, mini player, the player you pull
  up) instead of switching to the desktop one, where the player bar took a quarter of the screen.
  The bottom bar shows only icons there, and Home drops its title, so more of the page fits
- On short screens, like a phone on its side, the player puts the cover beside the controls, so
  the play button is always on screen
- Where the player bar is narrow, like a tablet held upright, the speed stays in the bar and the
  sleep timer, bookmark and mini player move into a menu, so the bar stays on one line

### Fixed
- Less battery while streaming on Android: Shu now fetches several minutes of audio at once and
  then lets the phone's radio rest, instead of downloading small pieces the whole time, and it
  stops waking the system media controls twice a second
- The side bar's labels no longer spill over while it widens (the expand button, or a tablet
  turned on its side)

## 0.8.0 - 2026-11-21

### New
- Home has an "Up next in your series" row: when you finish a book you started from the catalog,
  the next one in its series shows up there until you start it
- Mini player on desktop: the button at the right of the player bar shrinks Shu to a small card
  with the cover and controls that stays above your other windows, like a video's
  picture-in-picture. Drag it anywhere; the arrows in its corner bring the full window back
- A Settings tab, next to Addons, for everything that isn't an addon: appearance, playback and
  download settings, checking for updates and About Shu. Addons now only lists your addons
- Appearance, in Settings: light, dark or follow the system, six accent colours, and a pure
  black option for phones with OLED screens. The mini player can keep the accent colour instead
  of taking the colours of the book's cover

### Changed
- Search starts by itself once you stop typing for a moment, no need to press Enter. Clearing the
  field (or the new × button) brings back the empty search instead of the last results
- On phones, Search is in the middle of the bottom bar
- Extension updates no longer install by themselves. Shu still looks for them once a day (now
  also when you come back to it after a while), and a dot on the Addons tab tells you when one is
  ready. Press Update on the extension, or Update all
- On Linux and Windows, Update now downloads the new version, puts it in place of the old one and
  restarts Shu. No more trips to the release page or deleting the old folder by hand. If Shu
  can't write to its own folder, it opens the release page as before
- Books in progress on Home are wider cards in their cover's colours with the time left and a
  progress bar, so they no longer look like the store rows under them
- Time left shows for books whose chapter lengths aren't known too, estimated from the book's
  length ("About 6 h left")
- Titles on cards leave out notes like "(Part 1 of 2)" and "(Dramatized Adaptation)"; they show as
  small "Part 1 of 2" and "Full cast" tags on the cover instead. "(Unabridged)" is dropped
- Less empty space between the rows on Home, so more of them fit on the screen
- The desktop player bar is laid out in three parts: the book on the left, the controls in the
  middle with the seek bar under them (always centred, whatever the window's width), and speed,
  sleep timer and bookmark on the right as small buttons. It takes the colours of the book's
  cover and floats as a rounded card above the bottom of the window, like the phone's player bar
- On desktop, the side navigation is a proper sidebar: larger rows with the whole row lit up for
  the page you're on, and under them your books in progress with their covers and time left.
  Click one to carry on with it (or, for the one playing, to open the player). Folded, it shows
  icons and covers only

### Fixed
- On Linux and Windows, closing Shu by force (or a crash) could wipe the whole library, progress
  and extensions. Settings were saved by emptying the file and writing it again, and a kill in
  between left it empty. Now the new copy is written beside the old one and swapped in at once.
  The same goes for extension files and the list of books from this device
- On a phone, going back from a book page (most of all with the back swipe) showed two mini
  players, one of them without its cover, moving with each page. Now there is one: it glides down
  as a book page opens and back onto the navigation bar on the way back, following your finger
- On desktop, when a stream stopped sending partway (a hiccup at the server or on the
  connection), Shu sat silent for minutes and then skipped to the next chapter, leaving the rest
  of the one it was playing unheard. Now it notices sooner, opens a fresh link and carries on from
  where it stopped
- On desktop, jumping far into a book or opening one where you left off hours in could leave Shu
  silent for minutes: for most MP3 audiobooks it downloaded everything up to that point first.
  It now goes straight there
- Shu's log no longer shows the links it streams from; they can hold a login token
- Messages at the bottom of the screen with a button (Undo, Open, Review, Add note) stayed until
  you closed them; they go away on their own again
- On desktop, the cover flying between the player bar and the player was stretched wide on the
  way and jumped to its size on landing, opening and closing. The side rail used to slide away
  while it flew, resizing everything under it; now the player opens over the rail, which fades
  out with nothing changing size, and the cover flies straight to its place

## 0.7.3 - 2026-11-19

### Fixed
- On desktop the player and its chapter list sit in the middle of the window, with as much room
  below as above, instead of low and off to one side
- The desktop player bar has more room around it; its buttons were almost on the window's edge

## 0.7.2 - 2026-11-13

### New
- On a phone, pull the player bar up with your finger to open the player, and let go wherever you
  like: it carries on from there

### Changed
- The player bar now unfolds into the player and folds back into it as one piece: its row fades
  out as it grows, the player's controls come in after, and the navigation bar slides away
  underneath. There's no second player bar showing through any more while it closes

## 0.7.1 - 2026-11-13

### Changed
- On a phone the player grows out of the player bar and shrinks back into it, the cover moving
  with it, and it closes the way it opened, whether by the button, Back or a drag down

### Fixed
- Dragging the player down follows your finger, and letting go finishes the move instead of
  jumping away
- The player's cover no longer leaves its shadow behind while it moves

## 0.7.0 - 2026-11-06

### New
- Downloads: keep a book on your device and listen without a connection. Download sits next to
  Play on a book's page and in the player's and library's menus; for a catalog book it picks the
  version Play would
- Downloads carry on where they stopped, also after closing Shu, and show their progress, size
  and speed. On Android they keep going with the screen off, with a notification to follow or
  cancel them, and wait for Wi-Fi unless you allow mobile data
- Library: a Downloaded filter, and a Downloads panel with the space they take, Delete all and an
  option to delete downloads of finished books
- The player shows the whole book: a bar split by chapter, how much you've heard and the time
  left at your speed
- Tap the player's cover to play or pause; on a phone, swipe it to change chapter
- Each chapter remembers where you left it, so going back to one carries on from there (it can be
  turned off in Playback settings)
- Driving mode on phones: one big play/pause and a big "Back 15 s", and the screen stays on.
  After 15 seconds untouched it goes black and dims; the first tap only wakes it, and while it's
  black volume up plays or pauses and volume down goes back 15 seconds
- Swipe the phone's player bar away to stop listening
- When a book from a catalog ends, Shu suggests the next one in its series (with Audiobook
  Catalog 1.2.0)
- Shu remembers the repositories you open, so there's no link to paste again; extensions with a
  newer version there say Update
- On a computer the side rail folds to icons only and back, and the Library can be a grid of
  covers

### Changed
- Book titles are set in Literata, a serif made for reading, and books without a cover picture
  get a cover with their title on it
- Home: "Continue listening" leaves out the book in the player bar. With no book loaded, the one
  you listened to last is a large card in its cover's colours, with a button to go on
- The library and Home show the time left in each book
- On a phone the player bar floats as a card in the colours of the book's cover. The cover sits
  back a little while paused, and the phone gives a light tick on skips and when you let go of
  the seek bar
- On a computer the player bar is one slim row, the full player takes the whole window, the side
  rail shows Shu's name, and the Library's filters sit in its top bar
- "Add audiobooks" and "Add" moved into the top bar of Library and Addons
- Lock screens, cars and desktop media widgets show the book's title first, then the chapter. On
  Android 13 and newer the lock screen's buttons are 15 seconds back, play and 30 seconds forward
  (headphone and car buttons still skip chapters)
- Books that were only downloaded stay out of "Continue listening" until you play them

### Fixed
- Android showed no playback controls at all: not in the notifications, on the lock screen or in
  quick settings
- Linux desktop media widgets showed Shu as "Audiobook playback" and lost track of the position at
  other speeds and after skips
- The player on a phone no longer scrolls or jumps while it gets the audio, and closing it no
  longer shows a second cover sliding away
- Playback settings and Downloads no longer cut off their last switches on a phone
- Covers of books from this device show on the lock screen and in media widgets
- Smaller things: the player's times no longer jiggle, "Plays from" lines up under Play, and books
  not started or finished don't show an empty progress line

## 0.6.2 - 2026-10-20

### New
- An extension update that comes with a new warning no longer gets skipped without a word:
  Shu tells you, and the extension on the Addons page gets a "Review update" button that shows
  the warning before installing

### Fixed
- After the torrent engine failed to start once, torrents didn't play again until Shu was
  restarted
- An extension can only keep torrents in a folder you picked in its settings
- Extension ids may only have letters, digits, ".", "_" and "-"
- Downloads of extensions and repositories stop at 8 MB, and a repository on the web can only
  point to https links
- An app update download that stops sending fails after a minute instead of waiting forever,
  and doesn't leave half a file behind
- Errors in the background checks at startup are caught, and links are left out of the log
  (they can hold an addon's API key)

## 0.6.1 - 2026-10-20

### New
- The keyboard scrolls pages: ↑ ↓, Page Up, Page Down, Home and End
- The keyboard's media keys play, pause and skip chapters while Shu's window is in front.
  On Windows they don't yet work from other windows
- Ctrl+1 to Ctrl+4 open Home, Search, Library and Addons

### Changed
- An outline shows which control the keyboard is on. A click hides it again
- In a wide window the side rail stays on every page, so you can switch tabs from a book
- On a wide window the player shows its chapters on a card next to the controls, not at the
  far edge
- On a wide window a book's Play button sits next to the cover, and the book's title shows in
  the top bar once you scroll down
- Search lists only the addons that found something, and names the others in one line
- Extension settings no longer stretch across a wide window
- An extension can't go online while Shu reads it before installing, so nothing it does
  happens before you accept it
- An addon's Settings button only opens web pages
- Android no longer backs up Shu's data or copies it to a new phone, because it holds your
  server passwords. A new phone starts with an empty library

### Fixed
- Ctrl+F opened Search without putting the cursor in the search field
- Magnet links that give the torrent's hash in the short (base32) form play now
- Addons whose catalogs or books have numbers as ids show them instead of failing
- Closing the add-extension or sign-in window while it was still working could also close
  the page behind it. The window now stays open until it is done
- A catalog page in a large window loads more books by itself when the first ones don't fill
  it, and no longer stops at a page of books it already showed
- After a catalog page fails to load, scrolling no longer retries over and over; "Try again"
  does
- A number setting of an extension that is half typed ("-") is marked instead of saved as
  empty
- A removed book could still open from a card that was on screen
- Small errors when closing the bookmark note and extension settings

## 0.6.0 - 2026-10-15

### New
- Shu can play torrents itself, for extensions that ask for it: no account or other app
  needed. It ships with TorrServer, which runs only while a book needs it and only answers
  on this device
- Extensions can carry a warning you have to accept before installing them. It is also shown
  at the top of their settings
- Extension settings can ask for a folder

### Changed
- The downloads are larger (by about 25 MB) because they include TorrServer
- On Linux and Windows, a stream that goes quiet for a moment (a torrent still finding people,
  a slow server) no longer stops playback after 5 seconds; it gets a minute

## 0.5.2 - 2026-10-15

### Changed
- Signing in to a server by its domain name now only uses https. Before, when https failed, Shu
  tried plain http, and anyone who could block https could then read the password. For a server
  without https, type its address with http:// and its port

### Fixed
- A book or addon Shu can't read (saved by a newer version, or an extension whose file is gone)
  is now kept as it is instead of disappearing at the next save, and a damaged list no longer
  stops the app from starting: it is set aside and Shu starts with an empty one
- Opening a book with chapters inside one file while another book was playing left the chapter
  stuck on the first one until you paused and played again
- A stable extension release now counts as newer than its beta, so it gets installed
- Book descriptions from Audiobookshelf and Jellyfin show quotes, dashes and other special
  characters properly
- A web page served instead of a cover (like a Wi-Fi sign-in page) is no longer saved as that
  cover

## 0.5.1 - 2026-10-15

### Changed
- Book pages with many chapters open at once and stay smooth while a book plays: chapters are
  built as they scroll into view, and only the parts showing where you are follow playback
- Home no longer redraws every row each time progress is saved
- Covers are drawn in one pass, and a cover wanted at two sizes is fetched once
- Saving progress does less work: each book's chapter list is turned into text once, not on
  every save
- Seek bars and progress lines stop ticking while the app is in the background, and hidden tabs
  stop their animations
- Dragging the speed slider saves the speed once, when you let go
- Jellyfin searches ask for matching folders all at once

### Fixed
- The player no longer leaves a timer running each time it is opened or a seek is made (it
  added up over a long session, also with the screen off)
- Opening the player on a computer no longer stutters: the page moves as one picture while it
  opens, the flying cover doesn't reload on the way, and the chapter list beside the player
  comes in once it has opened

## 0.5.0 - 2026-10-15

### New
- Bookmarks: mark a place with the button under the player, give it a note, and find it under
  the chapters (marks also show on the seek bar)
- History: the places you jumped away from (picking a chapter, dragging far) are kept, so a
  slip of the finger is easy to undo
- Progress syncs with Audiobookshelf and Jellyfin: the server's apps carry on where Shu
  stopped, and Shu picks up where you got to elsewhere (with an Undo)
- Android Auto: your books in progress and finished ones, and the player, in the car
- The sleep timer fades out over its last seconds, has a +5 minutes button (also in the
  notification), and on phones a shake near the end adds 5 minutes
- The sleep timer offers the time you chose last first
- Skip silence and voice boost on Android (Now Playing → ⋮ → Playback settings)
- Library: show all, in progress or finished books, and mark a book finished or not
- Linux: an AppImage, a single file that runs on most distributions without installing libmpv

### Changed
- After a pause Shu steps back a few seconds (more after a long break) so you find the thread
  again; it can be turned off in Playback settings
- The player takes on the main colour of the book's cover, over a blurred copy of it, and
  has those colours ready before it opens
- Opening the player is smooth: it slides up from the player bar with the cover flying into
  place; on a phone, drag it down to close
- On a computer, pages fade forward instead of zooming
- Extensions do their work in the background, so the app no longer stutters while a book page,
  its versions or a search load
- Speed goes from 0.5× to 3× in steps of 0.05, with a slider and − / + buttons
- Chapters, bookmarks and history are tabs, beside the player in wide windows

### Fixed
- Closing the window on a computer now saves where you are in the book: it used to come back
  up to 15 seconds earlier
- A position you moved to while paused is saved right away

## 0.4.2 - 2026-10-14

### New
- Addons → ⋮ → About Shu shows the version and what's new in it

### Changed
- On a computer Shu now works like a desktop app instead of a stretched phone app
- A player bar along the bottom has every control (skip, seek, speed, sleep timer), also on
  book pages, so the full-screen player is rarely needed
- Keys: Space plays or pauses, ← and → skip back 15 s and forward 30 s, Esc or Alt+← go back,
  Ctrl+F searches; the mouse's back button goes back too
- Rows of books have arrows to page through them, and can be dragged with the mouse
- Menus open as small dialogs instead of sliding up from the bottom of the window
- Menus, dropdowns, choice dialogs and lists (Library, Search, chapters, versions) are
  rounded: the row under the pointer lights up as a rounded shape instead of a hard rectangle
- The full player lists the chapters beside it in wide windows
- Lists keep a readable width, notices are small, and right-clicking a book in the Library
  opens its menu
- The window can no longer be made too small to use

## 0.4.1 - 2026-10-14

### New
- Catalog books show the other books of their series, when the catalog knows them

### Changed
- Extensions installed from a plain http:// address (other than this device) no longer update
  from there: someone on the same network could have swapped in other code. They update from
  the https address the extension names instead, when it names one; otherwise install them again
  from an https:// address. Installing again keeps an extension's settings, API keys included
- An extension you already have says "Reinstall" in a repository, wherever it came from
- Signing in to a server by its domain name (like books.example.org) tries https first, so the
  password isn't sent in the clear when the server has https
- Searching Audiobookshelf asks all its libraries at once

### Fixed
- When the connection dropped, error messages could show an addon's or extension's full web
  address, API keys included
- Progress bars move while you listen, not only from one chapter to the next (a book in one
  file showed 0% until it was finished)
- A cover cut off while downloading could stay broken; it's now fetched again
- One unreadable book in "On this device" no longer makes the books after it disappear
- At start, the player shows the last book that can still play, also when the most recent
  one came from an addon you removed

## 0.4.0 - 2026-10-14

### New
- Shu tells you when a new version is out, and on Android downloads and installs it (also under
  Addons → Check for updates)
- Play on a book with several versions starts one that is ready right away when it can
- If the version that starts doesn't play, the next good one is tried on its own
- When no version clearly matches the book, Play asks which one to play

### Changed
- Versions that clearly match the book are listed first

### Fixed
- With the screen off on Android, the next chapter sometimes didn't start; when the connection
  isn't back yet, Shu now tries again a few times before giving up
- Home couldn't always be scrolled back to the top
- Playback errors went unnoticed: a stream link that expires in the middle of a book now picks
  up again, and a file that can't be opened shows an error at once instead of after 30 seconds

## 0.3.1 - 2026-10-09

### Changed
- Clearer wording on the welcome screen and in the extension docs

## 0.3.0 - 2026-10-09

### New
- Play your own audiobooks: Library → Add audiobooks. On Android the files are copied into the
  app; on Linux and Windows you can add a whole folder and the files stay where they are
- Titles, authors, covers and chapters are read from the files' tags; fix them with Edit details
- Sign in to your Audiobookshelf or Jellyfin server (Addons → Add) to browse, search and stream
  its audiobook libraries
- M4B books show and skip between the chapters inside the file
- A welcome screen with the ways to get started

### Changed
- The Add button on Addons now asks what to add: a server or an extension
- Home rows with the same name say which server they come from
- Downloads on the releases page have the same names every version, so the buttons on the
  project page always get the newest one

### Fixed
- The player didn't always show the new chapter's title when a chapter ended
- When a stream link expires in the middle of a book, playback picks up again where it stopped
  instead of showing an error

## 0.2.2 - 2026-10-09

### New
- Shu has its own icon: 书 (shū, "book"), with its dot drawn as sound waves. On Android it
  follows themed icons, and the playback notification uses it too

## 0.2.1 - 2026-10-08

### Changed
- Shu is now open source, under the GPL-3.0
- The app is now called Shu

## 0.2.0 - 2026-10-08

### New
- Home is now built by catalog extensions: rows like "Trending now" and "New releases", and a
  row per genre
- "See all" on every row opens the whole list, loading more as you scroll
- Browse by genre
- Book pages show the narrator, length, rating, series and genres when the extension has them
- Books from a catalog list the versions your source extensions found. Play starts the best one,
  or picks up where you left off with the one you listened to before

### Changed
- Covers that aren't square (most book covers) are shown whole instead of cropped
- Search lists results from catalogs first
- The version you play keeps the catalog's title, cover and narrator in your library

### Fixed
- Extension settings were gone after restarting the app
- Extensions didn't load in a Linux build made from a clean checkout

## 0.1.0 - 2026-10-08

First release.

- Install extensions from a link to the `.js` file or to a repository `index.json`
- Search across all installed extensions
- Library that remembers where you stopped in every book
- Chapters, playback speed, sleep timer, 15/30 second skips
- Background playback with lock screen controls on Android, media keys on Linux
- Covers and the last known home screen are cached, so the app opens fast and works with a
  poor connection
