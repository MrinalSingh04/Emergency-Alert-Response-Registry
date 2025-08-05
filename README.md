# 🆘 Emergency Alert & Response Registry (EARR)

A smart contract system to report, track, and respond to **public safety emergencies** like fire, floods, and crimes — in a transparent, tamper-proof, and decentralized way.

---

## 💡 What Is It?

EARR is a decentralized platform for:

- Citizens to **report emergencies** (e.g., fire, flood, violence).
- Verified responders (e.g., police, firefighters, NGOs) to **acknowledge and update** the status of incidents.
- All interactions are stored immutably on-chain with **timestamps** and **reporter/responder addresses**.

---

## 🎯 Why Build This?

✅ **Transparency**  
Traditional emergency logs can be lost or manipulated. On-chain records can't be tampered with.

✅ **Public Accountability**  
Citizens can verify if/when their report was acknowledged and resolved.

✅ **No Central Authority**  
Anyone can report, and responders are community-verified by the admin (DAO/gov body in future versions).

✅ **Proof of Action**  
Rescue teams can build trust by showing response logs on-chain.

---

## 🔧 Features

- `reportAlert()` — Citizens report new emergencies.
- `verifyResponder()` — Admin can whitelist verified responders.
- `updateStatus()` — Responders update status to: Reported → Acknowledged → Responding → Resolved.
- `getAlert()` — Fetch alert details.

---

## 🔐 Roles

- **Admin**: Only admin can verify responders.
- **Citizens**: Anyone with a wallet can report incidents.
- **Responders**: Whitelisted addresses allowed to update status.

---

## 📦 Sample Alert Data

```json
{
  "alertType": "Flood",
  "description": "Water overflowing near Sector 22 bridge",
  "location": "Geo:28.6129,77.2295"
}
```

## 📄 License

MIT License — open for public good contributions
