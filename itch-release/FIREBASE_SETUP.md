# Turning on online play (Firebase)

`DeepDive-TheAbyssII.html` and the itch zip can run online with live divers, servers, chat, a shared leaderboard, cloud saves and owner/admin powers. They need a free Firebase project to connect players. Until you paste your project's settings into the file, the game runs offline as a single-player game.

Setup takes about 10 minutes and needs a Google account.

## 1. Create the Firebase project

1. Go to https://console.firebase.google.com and click **Create a project** (or **Add project**).
2. Name it, for example `deep-dive-online`. You can turn Google Analytics off.

## 2. Turn on anonymous sign-in

Each browser gets its own player automatically. Players can also make an email account to keep the same player on every device.

1. In the left menu, open **Build > Authentication** and click **Get started**.
2. On the **Sign-in method** tab, click **Anonymous**, switch it on, and click **Save**.
3. Still on **Sign-in method**, click **Add new provider**, pick **Email/Password**, switch on the first toggle, and click **Save**. This lets players make an account so their player ID stays the same on every device.

## 3. Create the Realtime Database

1. Open **Build > Realtime Database** and click **Create Database**.
2. Pick the location closest to your players.
3. Choose **Start in locked mode**. Step 6 replaces those rules.

## 4. Copy your web settings into the game

1. Click the gear next to **Project Overview**, then **Project settings**.
2. Under **Your apps**, click the web icon `</>`. Give it any nickname, leave Hosting unticked, and click **Register app**.
3. Firebase shows a `firebaseConfig` block. Open `DeepDive-TheAbyssII.html` in a plain text editor (Notepad, TextEdit in plain-text mode, or VS Code). The **ONLINE SETUP** block is near the top. Copy the five values across:

```js
window.DD_FB = {
  apiKey: "AIza...",
  authDomain: "deep-dive-online.firebaseapp.com",
  databaseURL: "https://deep-dive-online-default-rtdb.firebaseio.com",
  projectId: "deep-dive-online",
  appId: "1:1234567890:web:abc123",
  ownerUid: ""
};
```

If `databaseURL` isn't in Firebase's block, copy the link shown at the top of the **Realtime Database** page (it ends in `firebaseio.com` or `firebasedatabase.app`).

These values are safe to publish: Firebase web settings are meant to be public. The rules in step 6 are what protect the data.

## 5. Find your player ID (to become the owner)

1. Save the file and open it in your browser.
2. Press **PLAY**, create your diver, and pick a server.
3. Press **O** to open the Online panel, then **COPY ID**.
4. Paste that ID into the file between the quotes of `ownerUid: ""`, and save.

To keep that ID for good, make an account: in the Online panel, type an email and a password next to **ACCOUNT** and press **CREATE ACCOUNT**. Your ID doesn't change when you do this. On any other device, or after your browser forgets you, press **LOG IN** with the same email and password and you are the same player again, owner powers included.

Without an account, the ID belongs to this browser only: clearing its site data or switching device gives you a new ID.

## 6. Publish the security rules

1. Open `database.rules.json` (it's in this folder) in a text editor.
2. Replace **both** `PASTE_YOUR_PLAYER_ID` with your player ID.
3. In Firebase, open **Realtime Database > Rules**, delete everything there, paste the whole file, and click **Publish**.

The rules make sure that:
- each player can only change their own score, chat and save;
- only you, the owner, can make or remove admins, and remove leaderboard entries or chat;
- nobody can read anyone else's cloud save.

## 7. Put the online version on itch.io

1. Make a copy of `DeepDive-TheAbyssII.html` and rename the copy to `index.html`.
2. Zip it. On Windows: right-click it, then **Send to > Compressed (zipped) folder**. On a Mac: right-click it, then **Compress**.
3. On your itch project, upload that zip in place of `deep-dive-abyss-ii-html5.zip`, tick **This file will be played in the browser**, and save.

## What players see

- **PLAY** asks for a diver name, then shows the server list (Sunlit Shallows, Coral Reef and the rest, up to 20 divers each), plus an option to play offline.
- Press **C** to chat and **O** for the Online panel: divers on your server, the leaderboard, chat, and your player ID.
- Other divers appear as ghost divers with name tags, on the dock and underwater.
- **TRADE** next to a diver in the Online panel sends them a trade request. Both players pick money, fish, rods (with their enchant) and relics, and the swap happens when both press **ACCEPT**.
- **ACCOUNT** in the Online panel: create an account, log in, log out.
- Saves go to the cloud and also stay in the browser.
- As owner, you get **ADMIN +/−** buttons next to players and leaderboard entries, an **X** to remove leaderboard entries, and **CLEAR ALL CHAT**. Admins get the Admin Panel and the Admin Rod.

## Free plan limits

Firebase's free Spark plan allows **100 players connected at once**, 1 GB of stored data and 10 GB of downloads a month. That's plenty for a small game. Each moving diver sends at most 4 updates a second. If a lot of people play at once, check **Realtime Database > Usage**. If you hit the limit, the game keeps working offline for new players until the next month or until you upgrade.

## If it doesn't connect

- **Online panel says "Not connected to the game server"**: check that Anonymous sign-in is turned on (step 2) and that `apiKey` and `databaseURL` are copied exactly, with the quotes kept.
- **Scores or chat don't save ("the game server turned them down")**: the rules weren't published, or they have a typo. Paste them again (step 6).
- **A diver stays on screen after they left**: the game hides divers who haven't checked in for 45 seconds. With the current rules it also deletes their leftover entry after 90 seconds. If old divers pile up, publish the rules again (step 6).
- **No ADMIN buttons for you**: `ownerUid` in the file and the ID in the rules must both be the ID shown in your Online panel.
- Press F12 and open **Console** to see Firebase's error message.
