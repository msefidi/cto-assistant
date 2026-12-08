#!/usr/bin/env python3
"""Build the data block of comms/channel-ledger.html from the extracts in data/.

Reads (all without identifiers, extraction date in the file name):
  data/channel_visits_<date>.csv        sql/channel-visits-segment.sql
  data/new_members_touches_<date>.csv   sql/product-led-members.sql
  data/product_returns_<date>.csv       sql/product-returns.sql
  data/google_ads_cost_<date>.csv       sql/google-ads-cost.sql
  data/ads_meta_{de,at,ch}_<date>.csv   Meta Ads Manager exports (CH at ad level, in CHF)
and replaces the line starting with `const DATA = ` in comms/channel-ledger.html.

Usage: python3 tools/build_channel_ledger.py [yyyy-mm-dd]   (default 2026-11-26)
"""
import csv, json, re, sys, collections, pathlib

ROOT = pathlib.Path(__file__).resolve().parent.parent
DATE = sys.argv[1] if len(sys.argv) > 1 else "2026-11-26"
CHF = 1.05  # same fixed rate as the B2C income dashboard

def rows(name):
    return list(csv.DictReader(open(ROOT / "data" / name)))

CHANNELS = [  # ledger rows: key in the extracts -> label
    ("1 Google Ads: own campaign", "Google Ads: own campaign"),
    ("2 Google Ads: other campaigns", "Google Ads: other FOMF campaigns"),
    ("3 Meta paid", "Meta paid"),
    ("4 Print, mail, events", "Print, mail, events"),
    ("5 E-mail", "E-mail"),
    ("6 AI assistants", "AI assistants (ChatGPT etc.)"),
    ("7 Organic search", "Organic search"),
    ("8 Other tagged or referral", "Other tagged or referral"),
    ("9 Direct or unknown", "Direct or unknown"),
]
# chart series: fewer groups than the ledger so the stack stays readable
SERIES = [
    ("own", "Google Ads: own campaign", ["1 Google Ads: own campaign"]),
    ("gother", "Google Ads: other FOMF campaigns", ["2 Google Ads: other campaigns"]),
    ("meta", "Meta paid", ["3 Meta paid"]),
    ("print", "Print, mail, events", ["4 Print, mail, events"]),
    ("email", "E-mail", ["5 E-mail"]),
    ("organic", "Organic search and AI assistants", ["6 AI assistants", "7 Organic search"]),
    ("direct", "Direct, referral or unknown", ["8 Other tagged or referral", "9 Direct or unknown"]),
]
PRODUCTS = {"SYFAT": ("SYFAT-led", "g_syfat"), "On-Demand": ("On-demand accredited-led", "g_oda")}

visits = rows(f"channel_visits_{DATE}.csv")
members = rows(f"new_members_touches_{DATE}.csv")
returns = rows(f"product_returns_{DATE}.csv")
months = sorted({r["month"] for r in visits})
T = lambda r, k: r[k] == "true"

def member_channel(r, own):
    if not T(r, "seen"): return "x"
    if T(r, own): return "1 Google Ads: own campaign"
    if T(r, "g_any"): return "2 Google Ads: other campaigns"
    if T(r, "meta_paid"): return "3 Meta paid"
    if T(r, "print_events"): return "4 Print, mail, events"
    if T(r, "email"): return "5 E-mail"
    if T(r, "ai"): return "6 AI assistants"
    if T(r, "organic"): return "7 Organic search"
    return "9 Direct or unknown"

out = {"asOf": DATE, "months": months, "series": [[k, label] for k, label, _ in SERIES], "products": {}}
for prod, (intent, own) in PRODUCTS.items():
    v = collections.defaultdict(lambda: collections.defaultdict(int))
    for r in visits:
        if r["product"] == prod: v[r["channel"]][r["month"]] += int(r["visits"])
    led = [r for r in members if r["intent"] == intent]
    mc, mf = collections.Counter(), collections.Counter()
    for r in led:
        k = member_channel(r, own); mc[k] += 1; mf[k] += float(r["fee_eur"])
    touched = [r for r in members if T(r, own)]
    ret = {r["month"]: r for r in returns if r["product"] == prod}
    out["products"][prod] = {
        "visits": {k: [sum(v[c][m] for c in chans) for m in months] for k, _, chans in SERIES},
        "starts": [int(ret[m]["starts"]) if m in ret else 0 for m in months],
        "orders": [int(ret[m]["standalone_orders"]) if m in ret else 0 for m in months],
        "orderEur": [round(float(ret[m]["standalone_eur"])) if m in ret else 0 for m in months],
        "members": [sum(1 for r in led if r["cohort"] == m) for m in months],
        "fees": [round(sum(float(r["fee_eur"]) for r in led if r["cohort"] == m)) for m in months],
        "ledger": [{"channel": label, "byMonth": [v[k][m] for m in months], "visits": sum(v[k].values()),
                    "members": mc[k], "fees": round(mf[k])} for k, label in CHANNELS],
        "notSeen": {"members": mc["x"], "fees": round(mf["x"])},
        "touched": {"members": len(touched), "fees": round(sum(float(r["fee_eur"]) for r in touched)),
                    "led": sum(1 for r in touched if r["intent"] == intent),
                    "byIntent": dict(collections.Counter(r["intent"] for r in touched).most_common()),
                    "byMonth": [sum(1 for r in touched if r["cohort"] == m) for m in months]},
    }
out["allNewMembers"] = len(members)
out["seenShare"] = round(sum(T(r, "seen") for r in members) / len(members), 3)

# Meta: spend per account and month, and what carries a product name
meta = {}
for acct, cur in (("de", "EUR"), ("at", "EUR"), ("ch", "CHF")):
    rs = rows(f"ads_meta_{acct}_{DATE}.csv")
    name = "Campaign name" if "Campaign name" in rs[0] else "Ad name"
    spend = next(c for c in rs[0] if c.startswith("Amount spent"))
    by_month = collections.defaultdict(float); prod = collections.defaultdict(float)
    for r in rs:
        s = float(r[spend] or 0); m = r["Reporting starts"][:7]; low = r[name].lower()
        if m > "2026-10": continue  # the export ends on 1 Nov 2026; keep the 12 full months
        by_month[m] += s
        if re.search(r"syfat|facharzt", low): prod["SYFAT"] += s
        elif re.search(r"on-?\s?demand", low) and "webup" not in low: prod["On-Demand"] += s
    meta[acct.upper()] = {"currency": cur, "total": round(sum(by_month.values())),
                          "byMonth": {m: round(x) for m, x in sorted(by_month.items())},
                          "syfat": round(prod["SYFAT"], 2), "ondemand": round(prod["On-Demand"], 2)}
eur = lambda a, x: x * (CHF if meta[a]["currency"] == "CHF" else 1)
out["meta"] = {"accounts": meta, "totalEur": round(sum(eur(a, meta[a]["total"]) for a in meta)),
               "syfatEur": round(sum(eur(a, meta[a]["syfat"]) for a in meta)),
               "ondemandEur": round(sum(eur(a, meta[a]["ondemand"]) for a in meta))}

# Google Ads: average per loaded day, per account
g = rows(f"google_ads_cost_{DATE}.csv")
goog = {}
for acct in ("DE", "AT", "CH"):
    rs = [r for r in g if r["acct"] == acct]; days = sorted({r["d"] for r in rs}); n = len(days)
    def agg(pred):
        sel = [r for r in rs if pred(r["campaign"])]
        cost = sum(float(r["cost"]) for r in sel); clicks = sum(int(r["clicks"]) for r in sel)
        return {"costDay": round(cost / n, 2), "clicksDay": round(clicks / n, 1), "cpc": round(cost / clicks, 2) if clicks else None,
                "conv": round(sum(float(r["conversions"]) for r in sel), 1)}
    goog[acct] = {"days": days, "all": agg(lambda c: True), "syfat": agg(lambda c: c == "SYFAT_Search"),
                  "ondemand": agg(lambda c: c.startswith("OnDemand")), "brand": agg(lambda c: c.startswith("Brand"))}
out["google"] = goog

html = ROOT / "comms" / "channel-ledger.html"
src = html.read_text()
new, n = re.subn(r"(?m)^const DATA = .*$", lambda _: "const DATA = " + json.dumps(out, separators=(",", ":")) + ";", src)
assert n == 1, "DATA line not found in channel-ledger.html"
html.write_text(new)
print(json.dumps({k: out[k] for k in ("meta", "google", "seenShare", "allNewMembers")}, indent=1))
for p, d in out["products"].items():
    print(p, "visits", sum(sum(x) for x in d["visits"].values()), "members", sum(d["members"]), "fees", sum(d["fees"]),
          "orders", sum(d["orders"]), sum(d["orderEur"]), "touched", d["touched"])
