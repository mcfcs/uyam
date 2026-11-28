# UYAM_LATEST — data-side status for the thesis

What has changed in **uyam** (data collection and annotation) that the thesis
(**tsis**) needs to know about. The source of truth is this file in the uyam
repo; an identical copy sits at the root of tsis. Newest information first.

- **Last updated:** 2026-11-29, uyam `6c2c768`+ (plus this file's commit)
- **Dataset the manuscript and all leische results use:** `dataset-v1`
  (`prompt_version = sarc-v2`, exported 2026-09-15). **Still current.**
- **`dataset-v2` is exported** (2026-11-22 00:34 PHT, `uyam_commit`
  `39b1500`, card `dataset_card-v2.json`). leische has received it and
  verified the bundle checksums (LEISCHE_LATEST, 2026-11-22). Its v2 runs are
  paused at 1 of 11, so there are no v2 results yet. Checked against v1: the
  same 15,000 ids with 0 label changes (sarcastic, language, both
  sentiments, cues). Card numbers: 1,601 shipped / 2,747 majority positives,
  1,712 rows differ, κ shipped vs majority 0.545. Coverage: 48 h 46.5%,
  7 d 64.9%, 30 d 82.1%, unbounded 89.4%. 120 rows are `phatic`-flagged.
  The corpus dump holds 281,275 records (labeled authors). Gold: 31 labeled
  (κ −0.148). A re-export will carry the rest of the gold labels with the
  training labels unchanged. **tsis: the v2 dataset figures below are final
  for v2, but keep them out of the manuscript until leische has v2
  results, so the chapters don't mix datasets.**
- **`dataset-v3` is exported (2026-11-23, card `dataset_card-v3.json`,
  bundle `uyam-dataset-v3.zip`).** It is the adviser's equal-size
  re-annotation (§10 row 5): 21,000 items labeled by qwen3:8b,
  Gemma-SEA-LION-v3-9B and Llama-SEA-LION-v3-8B, majority vote on sarcasm,
  no adjudicator. Card numbers:
  - **4,011 sarcastic (19.1%)**: 17.9% on the 15,000 v2 items (v2 shipped
    10.7% under the unanimous rule) and 22.0% on the 6,000 new items.
  - Resolved: 4,785 unanimous, 16,215 by majority, 0 unresolved.
    Annotator agreement on sarcasm: Fleiss κ 0.40.
  - Language: English 3,621, Tagalog 3,971, Taglish 13,408. The smallest
    language × label cell is English-sarcastic, 545.
  - Gold κ vs the v3 labels: 0.24 on 111 items, 0.18 on the 32 blind first
    passes.
  - Author history coverage: 48 h 50.5%, 7 d 67.4%, 30 d 82.9%.
  - Media: 9,810 text-only rows (1,227 sarcastic). Image-post replies are
    24.0% sarcastic and video-post replies 36.4%, against 12.6% for
    text-post replies.
  - The corpus dump holds 352,176 records.
  - **leische doesn't have v3 yet** (Gio sends the bundle). Like v2, keep
    v3 figures out of the manuscript until leische has results on it.
- **`dataset-v5` is EXPORTED (2026-11-27 03:25; card `dataset_card-v5.json`,
  bundle `uyam-dataset-v5.zip`, sha256 86c9f052…; sent to leische by
  Taildrop). It is the planned final dataset, with v3 as the fallback.**
  - **Setup:** the guideline prompt (`guide-v1.1`), the same three equal-size
    local models (qwen3 8B, Gemma-SEA-LION-v3 9B, Llama-SEA-LION-v3 8B),
    majority vote, no adjudicator. The same 21,000 posts as v3 (15,000 v1/v2
    + 6,000 Jun/Jul/Oct/Nov), so v3 and v5 differ only in the prompt.
    Annotation took 34.3 h (stage 1) + ~13.6 h (stage 2) on the laptop.
  - **Labels:** **4,635 sarcastic (22.1%)**. 3,592 unanimous / 17,408 by
    majority; 1,216 posts are 3-of-3 sarcastic (for leische's unanimous
    sensitivity check). Against v3 on the same posts: κ 0.59 (1,738 flip to
    sarcastic, 1,114 flip away).
  - **Agreement:** among the three annotators, Fleiss κ 0.26 (sarcasm). Against
    Gio's gold (297 usable): Cohen's κ 0.31 (blind 0.57), F1 0.40, precision
    0.27, recall 0.81. That's the same as v4, since the gold posts were in the
    pilot.
  - **Language (rule-based `aux.lid.language_rule`, κ 0.80 vs the 297-item
    gold; 0.84 was on the first 111; Tagalog is the weak class, 21/43):** English
    6,537 (923 sarcastic), Tagalog 1,217 (373), Taglish 13,246 (3,339).
  - **Media:** replies to text posts are 16.2% sarcastic, image 26.9%, video
    35.0%; 9,810 text-only rows (1,582 sarcastic). Author history ≤ 48 h:
    50.5% of rows.
  - **Not quotable as a model result** until leische retrains (§5f of
    LEISCHE_LATEST: ~14.4 GPU-h for the majority plan).
- **Gold set COMPLETE (2026-11-25): 300/300 labeled by Gio**; 297 usable (3 were
  saved with model votes showing), **26 sarcastic (8.8%)**, 33 blind first
  passes (6 sarcastic). Synced into the v3/v4/v5 databases. Final agreement of
  each training-label set with the gold (Cohen's κ, bootstrap 95% CI):
  | label set | κ vs gold | called sarcastic (of 297) | precision / recall |
  |---|---|---|---|
  | v1/v2 (27B + 32B judge, unanimous) | 0.27 [0.14, 0.40] | 62 | 0.26 / 0.62 |
  | v3 (equal-size, majority, old prompt) | 0.20 [0.09, 0.32] | 78 | 0.21 / 0.62 |
  | v4/v5 (equal-size, majority, guideline) | **0.31 [0.19, 0.43]** | 78 | 0.27 / 0.81 |
  | guideline votes, unanimous rule | 0.38 [0.18, 0.56] | 21 | 0.48 / 0.38 |
  Paired differences: guideline − v3 **+0.11 [+0.01, +0.21]** (the only one
  whose interval clears zero: the guideline prompt helps with the same
  models); guideline − v1 +0.04 [−0.07, +0.16] (equal-size + guideline is as
  good as the big-model setup); unanimous − majority +0.06 [−0.12, +0.24].
  Every LLM label set over-calls sarcasm (2–3× Gio's rate). **22 of the 26
  sarcastic gold posts (85%) reply to image/video posts**, against 52% of all
  gold posts. At 111 items the guideline lead looked like a doubling (0.24 →
  0.48); it shrank as the set grew, so quote only these final numbers.
- **Gold-label decision (Gio, 2026-11-24):** first passes made with the
  Claude suggestion showing count as his gold labels (the primary κ, "all").
  The flag is still recorded, and the blind-only κ stays a reported
  sensitivity check.
- **`dataset-v4` pilot is done and exported (2026-11-24, card
  `dataset_card-v4.json`; a pilot, not a training set to send).** 5,000
  items (all 300 gold + 4,700 v3 items stratified by month × v3 label × v3
  language) re-labeled by the same three models with the guideline prompt
  (`guide-v1.1`); 13.8 h on the laptop, 0 failures.

| Same 5,000 items | v3 (sarc-v2 prompt) | v4 (guideline prompt) |
|---|---|---|
| Sarcastic | 972 (19.4%) | 1,104 (22.1%) |
| Sarcasm κ vs Gio, all 111 gold | 0.24 | **0.48** |
| Sarcasm κ vs Gio, 32 blind gold | 0.18 | **0.64** |
| Per-model positive rate (Llama / qwen3 / SEA-LION) | 20% / 21% / 25% | 9% / 26% / 41% |
| Agreement among the 3 models on sarcasm (Fleiss κ) | 0.40 (all 21,000) | 0.26 |
| Language κ vs Gio | 0.28 | **0.08** |
| English-sarcastic cell | (v3: 545 of 21,000) | 24 of 5,000 |

- **Sarcasm agrees with Gio about twice as well.** This repeats the
  definition test, and it isn't independent evidence: the gold votes are the
  imported definition-test votes.
- **The labels change a lot.** v3 and v4 agree at κ 0.59 on sarcasm: 407
  items flip to sarcastic and 275 flip away.
- **The models disagree more with each other.** SEA-LION calls 41%
  sarcastic and Llama-SEA-LION 9%. The majority vote absorbs it, but a
  re-annotation should reconsider SEA-LION.
- **Language gets worse.** The guideline prompt makes the models call most
  English items Taglish: 39 of Gio's 49 English gold items, and qwen3 says
  English for only 76 of 5,000. The prompt's L-rules over-apply the
  one-Filipino-word rule (L4). A full guideline re-annotation would need a
  fixed language section (`guide-v1.2`), or the language label taken from
  v3 or the fastText LID.
- **Definition test (2026-11-23):** with the guideline as their prompt, the
  same models agree with Gio's gold labels about twice as well (majority κ
  0.24 → 0.48; on his 32 unassisted labels 0.18 → 0.64), so much of the
  human–LLM gap is the definition. Full table in §6.1.
- **`dataset-v3` was prepared as follows** (equal-size re-annotation, the adviser's
  item 5; see §10). It is a separate database
  (`data/db/annotation-v3.sqlite3`), so v1/v2 are untouched. Its 21,000
  targets are the 15,000 v2 items plus 6,000 new items: 1,600 each from
  June, July and October, and 1,200 from Nov 1–10. The lineup is three
  ~8–9B models: qwen3:8b, Gemma-SEA-LION-v3-9B and Llama-SEA-LION-v3-8B, all
  q4 on the laptop GPU. Labels are by majority vote, with no adjudicator.
  The 100-item pilot passed. The full run took 30.4 h of laptop GPU
  (2026-11-22 02:50 → 11-23 09:16).

> **For tsis editors:** don't put any *provisional* number into the
> manuscript. Chapter 4 is computed on v1, and mixing v1 results with v2
> corpus figures would make the chapters disagree. Update the manuscript once
> this file announces `dataset-v2` as exported, together with leische's
> re-run on it.

---

## 1. Dataset versions

| | `dataset-v1` (in the manuscript) | `dataset-v2` (exported 2026-11-22) | `dataset-v3` (exported 2026-11-23) |
|---|---|---|---|
| Collection window | 2026-08-01 → 2026-09-04 (~5 weeks) | 2026-06-01 → 2026-11-10 (~5 months). The card's `collection_window` reads 2025-07-30 → 2026-11-13: one stray 2025 post (as in v1) and a few Nov 11–13 records from the live walks. Labeled rows still span 2026-08-01 → 09-03 | Same corpus as v2. Labeled rows span 2026-06-01 → 11-11 |
| Corpus records | 20,573 (1,954 submissions, 18,619 comments) | 588,507 collected (40,125 / 548,382); `corpus-v2.jsonl` ships the 281,275 by labeled authors | Same as v2; `corpus-v3.jsonl` ships 352,176 |
| Distinct authors | 8,920 | 63,754 | 63,754 |
| Eligible after filters | 17,424 | 512,471 (of 588,507; 1,417 unlabeled phatic items excluded) | Same as v2 |
| Annotated items | 15,000 | **15,000, the same items with identical labels** (verified against v1); 120 flagged `phatic` | **21,000**: the 15,000 v2 items + 1,600 each from Jun, Jul and Oct + 1,200 from Nov 1–10 |
| Sarcastic | 1,601 (10.7%) | unchanged unless re-annotated | **4,011 (19.1%)**; 17.9% on the v2 items |
| Preprocessing filters | 6 reasons (manuscript Table 3.1) | 7 reasons: adds `phatic` for unlabeled items; labeled ones are flagged, not dropped (§4) | Same as v2 |
| Keyword oversampling | not executed | search step redundant; optional at annotation (§5) | none; every row `natural` |
| Prompt / labels | `sarc-v2` | `sarc-v2` (no prompt change so far) | `sarc-v2`, re-labeled by 3 equal-size models (qwen3 8B, SEA-LION 9B, Llama-SEA-LION 8B); majority vote, no adjudicator |

## 2. Corpus right now (2026-11-19, *provisional*)

The **natural pass is complete** for all three subreddits, Jun 1 → Nov 10.
The keyword-oversampling searches are running (§5) and will add a little
more.

| Subreddit | Submissions | Comments |
|---|---|---|
| r/Philippines | 23,938 | 424,022 |
| r/OffMyChestPH | 12,210 | 95,417 |
| r/CasualPH | 3,977 | 28,943 |
| **Total** | **40,125** | **548,382** |

Raw size: ~770 MB of JSONL, about 30× v1's 20 MB corpus dump.

### 2.1 Temporal-context coverage (measured on the 15,000 v1 labeled items)

Share of labeled items with ≥1 earlier post by the same author inside the
history window, on the v1 corpus vs the current corpus:

| History window | v1 corpus | current corpus | records the model would read (≤5 per item) |
|---|---|---|---|
| 48 h (current thesis rule) | 36.8% | **46.5%** | 9,637 |
| 7 days | 45.2% | **64.9%** | 17,098 |
| 30 days | 53.5% | **82.1%** | 27,819 |
| unbounded (before the item) | 53.5% | **89.3%** | 34,990 |

At 48 h: ≥3 prior posts for 18.9%, the full 5 for 10.1%.

**Why this matters for the method:** all 15,000 labels are from Aug–Sep, so
under the 48-hour rule almost none of the Jun–Jul and Oct–Nov data can reach
the model. Only 9,637 of 588,507 records (1.6%) are ever read. Widening the
window (the model already decays older posts with λ) is what turns the
backfill into coverage: 7 days clears leische's U5 target of ≥60%. This is a
**leische / methodology decision**, not a uyam one. Most of the corpus is
context, not annotation targets: nobody annotates 588k items.

### 2.2 Length profile of the labeled items (v1, for the analysis chapter)

Sentences counted by a punctuation/line-break splitter (approximate for
informal Taglish). F1 is leische's seed-13 out-of-fold predictions at the
tuned threshold.

| Sentences | Items | Share | Sarcastic | 2-1 split votes | F1 baseline | F1 full model | > 192 tokens |
|---|---|---|---|---|---|---|---|
| 1 | 4,941 | 32.9% | 14.7% | 41.2% | 0.318 | 0.337 | 0.0% |
| 2 | 3,967 | 26.4% | 12.3% | 32.8% | 0.364 | 0.375 | 0.0% |
| 3 | 2,102 | 14.0% | 9.4% | 24.9% | 0.404 | 0.392 | 0.0% |
| 4–5 | 2,015 | 13.4% | 6.2% | 20.5% | 0.344 | 0.326 | 0.5% |
| 6–10 | 1,351 | 9.0% | 4.1% | 15.2% | 0.192 | 0.245 | 12.7% |
| 11+ | 624 | 4.2% | 1.6% | 10.7% | 0.000 | 0.000 | 77.1% |

≤3 sentences is 73.4% of items and 88.1% of the sarcastic ones (1,411 of
1,601). ≤5 sentences is 86.8% of items and 95.9% of positives. Long items are
mostly r/OffMyChestPH and submissions.

## 3. How the data is collected now

The v1 corpus was scraped live from Reddit pages. Two things changed:

1. **Reddit closed its unauthenticated `.json` listings** (HTTP 403, observed
   2026-11-10). The live scraper ("Shreddit") now reads the rendered page.
   Logged-out `/new` only reaches back ~1,000 posts (about 8–10 days on
   r/Philippines), so live scraping can't recover older months.
2. **Historical posts come from the Arctic Shift archive**
   (arctic-shift.photon-reddit.com), a third-party Reddit archive queried by
   subreddit and date. This is what extends the window to 2026-06-01.

Facts the methodology / ethics text will need (once v2 is final):

- Two sources: live page scrape (Aug–Sep core; Nov 8–10) and Arctic Shift
  (Jun 1 → Nov 10). Each record's source is recorded in its collection-run
  manifest.
- Usernames are still replaced by the same keyed HMAC-SHA256 hash, applied
  on ingest for both sources. The same author gets the same hash across
  sources, which is what lets temporal context link them.
- Archive `score` and `num_comments` are snapshots from when the archive
  ingested the item, not current values. Don't compare scores across sources.
- Archive comments are collected for **at least 3 days after each post**.
  Later replies to archive-sourced posts may be missing.
- Posts are all posts per day (cap 300/day; r/Philippines has ~250–270).
- Collection used rotating residential proxies for the live scraper. The
  archive needs none.

### 3.1 Ethics facts the thesis must state accurately (checked 2026-11-19)

- **No data came through Reddit's official API.** The v1 core was collected
  by an automated scraper reading Reddit's logged-out JSON listings and pages
  through rotating proxies. v2 history comes from the Arctic Shift archive.
  The scope paragraph's reason for choosing Reddit ("its public Application
  Programming Interface (API)") does not describe how the data was actually
  collected.
- **Reddit User Agreement** (effective 1 July 2026): users may not "Access,
  search, or collect data from the Services by any means (automated or
  otherwise) except as permitted in these Terms or in a separate agreement
  with Reddit (we conditionally grant permission to crawl the Services in
  accordance with the parameters set forth in our robots.txt file, but
  scraping the Services without Reddit's prior written consent is
  prohibited)". No research exception appears in the Agreement itself.
- The live scraper switched proxies when Reddit rate-limited or blocked an
  IP ("blocked by network security"). That is working around an access
  control, and it should be disclosed or avoided. Since the archive now
  covers the whole window, no further live scraping is needed.
- The archive keeps copies of content that may since have been deleted on
  Reddit. A deletion policy is still to be decided (the tsis v2 draft has a
  `{{v2.deletion_policy}}` placeholder).
- These are for Gio and the adviser / ethics reviewer to weigh. uyam
  doesn't decide them.

## 4. Preprocessing change: `phatic` (applied 2026-11-19)

A filter for short social-ritual items with nothing else in them: happy
birthday, thanks, congrats, greetings, "commenting to follow". It applies
only when a phatic phrase matches, the item is ≤ 10 tokens, and ≤ 2 content
tokens remain. Irony markers veto it ("edi congrats", "thanks for nothing",
"ikaw na").

Applied to the full corpus on 2026-11-19 (after a database backup):
- **1,417 unlabeled** items excluded (reason `phatic`).
- **120 already-labeled** items are **kept with their labels and flagged**
  (`flags.phatic` in the export). This follows leische's U9 and Gio's choice
  of frozen labels. None of the 120 is labeled sarcastic.
- Every one of the 15,000 labeled items stays eligible, and their labels,
  context snapshots and Gio's 31 gold labels were compared against the backup:
  0 changes.

Manuscript Table 3.1 stays correct for v1. For v2 it gains a `phatic` row
(1,417) and the v2 counts.

## 5. Keyword oversampling

The manuscript comment in §3.1 says oversampling "was implemented but not
executed". Status for v2 (2026-11-19):

- **Searching Reddit by keyword adds nothing any more.** The natural pass
  collected *every* post from Jun 1 to Nov 10, so the archive keyword searches
  only re-find posts already in the corpus (first 5 searches: 107 hits, all
  duplicates). They were stopped. Archive search also covers only post
  titles and bodies, and the markers live mostly in comments.
- **The markers are rare.** 1,196 of 588,507 items contain any of the 8
  ("edi wow", "sana all", "wow naman", "ang galing naman", "talaga lang",
  "ikaw na", "buti naman", "yan tayo eh"). 48 are already labeled, leaving
  1,148 unlabeled.

| Marker | Posts | Comments | Labeled | Labeled sarcastic |
|---|---|---|---|---|
| sana all | 43 | 264 | 15 | 8 (53%) |
| ikaw na | 93 | 565 | 31 | 3 (10%) |
| buti naman | 10 | 142 | 2 | 0 |
| others (5 markers) | 5 | 80 | 0 | — |

  Only "sana all" shows a sarcasm rate above the 10.7% base, on a small
  sample. "ikaw na" is mostly literal ("ikaw na bahala").
- **What oversampling can still mean:** choose extra *annotation targets* by
  marker from the collected corpus, tagged `keyword_oversampled`, and keep
  them out of natural-distribution metrics. That's an optional extra
  annotation of ~1,148 items, and it's Gio's decision. leische asked that the
  15,000 v1 labels stay unchanged, which this wouldn't affect.
- If nothing is added, the honest wording is that oversampling was **not
  needed for collection** (every post in the window was collected) and was
  not applied at annotation.

The 57 posts (and 543 comments) from the 2026-11-10 Shreddit trial that
were wrongly tagged `keyword_oversampled` were **re-tagged `natural`** on
2026-11-19 (`uyam retag-calendar-walk`, with Gio's OK). The rewritten files
were backed up first, the change is noted in the three run manifests, and
the corpus now has **no** `keyword_oversampled` records.

## 6. What hasn't changed

- Annotation prompt (`sarc-v2`), the three annotator LLMs, the adjudicator,
  and the 15,000 labels.
- Gold subset: **31 of 300** labeled by Gio. The 269 unlabeled gold items
  were **redrawn** (Gio's OK): eligible, non-phatic items only, stratified
  sarcasm × language × split vote × length band. On 2026-11-19 the redraw was
  proportional with split votes ×2. The old strata had forced ≥1 item from
  ~100 tiny cells, which over-drew long submissions (20 → 4) and pulled in
  greeting posts (3 → 0). On **2026-11-22** the strata the ensemble shipped as
  sarcastic were also weighted ×2 (Gio), so **62 of the 300 are
  ensemble-sarcastic** (about 33 under the earlier draw). That gives a usable
  κ on the sarcastic class. **The gold sample is not at natural prevalence**:
  weight back when estimating it. Gold κ on sarcasm over the first 31 is
  −0.148, as leische measured.
- Conversational context per labeled item is still the snapshot the
  annotators saw. New data adds **temporal** context (other posts by the same
  author), not new conversational context for existing items.

### 6.1 Label definition gap and the new guideline (leische U3)

The `sarc-v2` prompt defines `sarcastic` for "the TARGET" (intended meaning
differs from literal, plus a cue). It never says whether a long post counts
as sarcastic when only part of it is. Each annotator LLM chose for itself,
which adds noise on long items. That gap is a limitation of the v1 labels.

**`docs/GUIDELINE.md` (draft v1.1, 2026-11-22)** now governs the human gold
labels. A target is sarcastic if any author-voice sentence is, and that
sentence is marked as the span. It has a Says/Means test, 13 hard-case
rulings, and §1.1 lists every difference from `sarc-v2`. **D1 is decided:
the broad reading** (Gio, 2026-11-22). Wry *hugot*, self-pity and playful
mock-elevation count as sarcasm when the author clearly doesn't hold the
literal evaluation. This is looser than `sarc-v2`, so the human labels
will have more positives than the ensemble by design. Such items are tagged
`D1` in the review notes, so the gold κ can be reported twice: as labeled,
and with the D1 items treated as not sarcastic (the `sarc-v2` construct).
D2, D3 and D5 are still open. This bears on leische's U2 (the
adjudicator's definition), which stays deferred until ~150 gold items are
labeled.

Two notes for the thesis text (found while writing the guideline):
- `03_methodology.tex` says the researcher labeled "using the same
  definitions given to the models". Once the guideline is adopted, it should
  say the definitions were made operational in a written guideline, and that
  the first 31 items predate it.
- "When all three annotators agreed on the sarcasm label, that label was
  accepted" isn't exact. 341 rows with a unanimous sarcasm vote were still
  adjudicated because another label split, and the adjudicator flipped the
  sarcasm label on 52 of them.

**Update 2026-11-23.** The guideline gained H14 (situational irony is not
sarcasm) and an extended H10 (hate speech and slurs are literal, so not
sarcasm). The labeling page shows a definition card with these rules.
Gio treats Claude-assisted first passes (labeled with the suggestion
visible) as **human-assisted gold labels**. 80 of the first 113 were labeled
that way, and 77 of those match Claude's take exactly. The card therefore
reports the gold κ on all items and, separately, on blind first passes only
(`sarcastic_blind_only`). At 111 usable items: κ 0.24 vs shipped overall,
−0.14 blind-only (32 items, mostly pre-guideline). Gio labels 9.9% sarcastic.
The LLMs over-call relative to him (14 model-yes/human-no disagreements
against 6 the other way). Per-model κ vs Gio is 0.04 (Llama-SEA-LION) to
0.32 (SEA-LION). **The dataset annotators use the pre-guideline sarc-v2
prompt**, so part of this gap is definitional. A guideline-prompt test on
the 300 gold items runs on the laptop after v3 (evaluation only,
`guide-v1.1`; report in `data/eval-report-guideline.md`).

**Definition test result (2026-11-23, `data/eval-report-guideline.md`):**

| Labels from (κ vs Gio, sarcasm) | sarc-v2 prompt, all 111 | sarc-v2, blind 32 | **guideline prompt, all 111** | **guideline, blind 32** |
|---|---|---|---|---|
| qwen3:8b | 0.22 | 0.39 | 0.37 | 0.46 |
| Llama-SEA-LION 8B | 0.04 | −0.18 | 0.48 | 0.67 |
| SEA-LION 9B | 0.32 | 0.46 | 0.21 | 0.32 |
| Majority of the three | 0.24 (v3 labels) | 0.18 | **0.48** | **0.64** |

SEA-LION over-applies the guideline (49% positive on the gold sample).
Caveats: the blind set has only 32 items, and the "all" column includes
first passes made with a guideline-based Claude suggestion visible. This
bears on leische's U2: the adjudicator's narrow definition is part of the
gap.

### 6.2 New review and evaluation tooling

- **Blind-first assist (Claude Code):** suggestions for the gold items are
  computed by Claude Code agents from the guideline only (no ensemble votes,
  no human labels). The Review tab reveals them only **after** Gio saves his
  own label. The first-pass label is kept (`first_pass_json`) and is what
  every gold score uses: the card's gold κ, the LID-vs-gold accuracy and
  `eval-report`. Gold items whose model votes were shown before the first
  save are recorded (`votes_seen`) and left out of those scores. The export
  ships `human_gold.first_pass` (same shape as the other human labels),
  `sarcastic_span`, `unsure`, `assist_seen`, `votes_seen` and (from
  2026-11-22) `assist_before_first_pass`: Gio can opt to see Claude's
  suggestion before labeling, as a second judgement. Those first passes are
  Claude-informed, still counted in κ, and their number is reported. 300
  full-label suggestions under `guideline-v1.1` are loaded for the redrawn
  queue (2026-11-22: sarcasm, span, language, both sentiments and cues; 25
  sarcastic). With the opt-in toggle, the review form starts from them. On Gio's 31 labeled items they agree with him on 29 (26 under
  the strict v1 draft). The ethics text should mention
  that item text is processed by a third-party model (§3.1).
- **Evaluation-only annotators:** the adviser's suggested `nimble:9b` can be
  run on the gold items (`uyam annotate evaluate --model nimble`, then
  `eval-report`). Its votes live in a separate table and can never change the
  dataset. Not run yet: the model must be pulled on the remote box first.

## 7. Manuscript passages affected (tsis, `CS 197A CS Thesis Template (LaTeX)-…/`)

Do not edit these until `dataset-v2` is announced here. Listed so the update
is quick when it comes:

| Where | Currently says (v1) | Will need |
|---|---|---|
| `03_methodology.tex` §Data Collection, ¶2 | 20,573 records, 8,920 authors, 1 Aug – 4 Sep 2026, per-subreddit counts | v2 counts and window, two sources |
| `03_methodology.tex` §Data Collection, ¶1 | "a Python pipeline" | mention the archive source and the 3-day reply horizon |
| `03_methodology.tex` commented oversampling note | "implemented but not executed" | not needed at collection (every post collected); applied at annotation only if Gio adds marker items (§5) |
| `03_methodology.tex` §Preprocessing + Table `tab:exclusions` | 6 reasons, 3,149 excluded, 17,424 eligible | add `phatic`; v2 counts |
| `03_methodology.tex` commented "Departures" list | "about five weeks instead of three months" | ~5 months: no longer a departure |
| `01_introduction_05scopeandlimitations.tex` ¶3 | temporal context bounded by the window | still true, window wider; add archive caveats |
| `04_results.tex` temporal-channel discussion | coverage measured on v1 (~35–37% within 48 h) | re-measured on v2 by leische |
| `03_methodology.tex` §Annotation (human subset) | "same definitions given to the models"; stratified sample | written guideline (`docs/GUIDELINE.md`), redrawn sample, blind-first assist step (§6.1–6.2) |

## 8. leische's requests to uyam (`leische/suggestions/UYAM_CHANGE_BRIEF.md`, 2026-09-17)

| Item | Request | Status in uyam |
|---|---|---|
| U1 | ship `sarcastic_majority` + `sarcasm_vote_share` | **done** (export + card `label_sets`; trial: 2,747 majority positives, 1,712 rows differ, κ 0.545, matching leische) |
| U2 | adjudicator remit (`sarc-v3`, adjudicator only) | not started; needs Gio's choice of option |
| U3 | written guideline + gold subset to ~300 | guideline draft v1 written (decisions D1–D5 open); gold queue redrawn, 31/300 labeled |
| U4 | export `context.rendered` verbatim | not started |
| U5 | more author history for temporal context | **done** (backfill complete; card `temporal_context_coverage.by_window`: 48 h 46.5%, 7 d 64.9%, 30 d 82.1%) |
| U6 | make `needs_human` fire | not started |
| U7 | deterministic `labels.language_lid` | not started |
| U9 | keep the 15,000 labeled rows; flag `phatic` instead of dropping | **done** (120 flagged, 0 labels changed) |
| U8 | run or drop keyword oversampling | 57 trial posts re-tagged `natural` (**done**); search step redundant; marker target-selection is Gio's call (§5) |

## 9. Requests to the tsis and leische sessions

Both sessions read this file at session start (their tsis-first rules), so
these requests reach them without uyam editing their repos.

- **To tsis and leische, from Gio (2026-11-22): end every chat with ALL of
  Gio's open action items.** Every open step on his end, not just this
  chat's: your repo's to-dos, the adviser's items in §10 that you own, and
  anything another repo is waiting on. Group them by urgency, and say which
  ones an agent can do once he says go. Please add this to your RULES.md.
  It is uyam RULES §1.3.
- **To tsis and leische: ask Gio before any LLM run on `100.102.10.69`**
  (the 24 GB box is his gaming PC). It is uyam RULES §6.
- **To tsis:** put the adviser's action items (§10) into tsis's own HANDOFF
  / next steps. They drive the manuscript revisions: the terminology change
  (Filipino, code-switching), the second annotator, ethics and API status,
  and the guideline as an appendix.
- **To leische:** the model-side adviser items in §10 (rows 3, 4, 6 and 7)
  are yours. Their data is already in `dataset-v2`. Record them in
  LEISCHE_LATEST.md with a status.
- **To leische (2026-11-27): stricter rules over the existing v5 votes, and
  the false-positive tagging** (your reply of 2026-11-27; no LLM run; uyam
  `5b783f4` `annotate compare-rules`, `f7bb1de`).
  **(1) Re-aggregation**, scored on Gio's gold (297 usable, 26 sarcastic; blind
  33 / 6). Bootstrap 95% CIs over gold posts (2,000 resamples, seed 13);
  paired Δκ vs majority on the same resamples:

  | rule | flagged / Gio | κ | precision | recall | Δκ vs majority | κ blind | positives on 21,000 |
  |---|---|---|---|---|---|---|---|
  | majority (shipped) | 78 / 26 | 0.31 [0.20, 0.44] | 0.27 [0.17, 0.38] | 0.81 [0.65, 0.95] | reference | 0.57 [0.20, 0.87] | 4,635 (22.1%) |
  | **unanimous (pre-named)** | 21 / 26 | 0.38 [0.18, 0.56] | 0.48 [0.26, 0.70] | 0.38 [0.19, 0.59] | **+0.06 [−0.12, +0.25]** | 0.67 [0.22, 1.00] | 1,216 (5.8%) |
  | qwen3 AND Llama-SEA-LION (exploratory) | 23 / 26 | 0.36 [0.16, 0.54] | 0.43 [0.24, 0.64] | 0.38 [0.19, 0.59] | +0.04 [−0.14, +0.22] | 0.67 [0.22, 1.00] | 1,357 (6.5%) |
  | confidence floor 0.85, ≥ 2 counted yes (exploratory; floor fixed before scoring) | 70 / 26 | 0.36 [0.23, 0.49] | 0.30 [0.20, 0.42] | 0.81 [0.65, 0.95] | +0.04 [+0.01, +0.07] | 0.57 [0.20, 0.87] | 3,829 (18.2%) |
  | Dawid–Skene (exploratory; weights learned from all 21,000 posts' votes, no gold) | 78 / 26 | 0.31 [0.20, 0.44] | 0.27 [0.17, 0.38] | 0.81 [0.65, 0.95] | +0.00 | 0.57 [0.20, 0.87] | 4,635 (22.1%) |

  - **Decision-rule (i) is not met.** The pre-named unanimous rule's paired
    Δκ interval includes zero, so **no `labels.sarcastic_strict` is
    proposed**. Majority stays primary (Gio's plan), and unanimous stays a
    sensitivity check. Stage U is still informative as that check, but it
    can't lead to adoption under rule (i).
  - **The confidence floor** is the only rule whose paired interval clears
    zero (+0.04 [+0.01, +0.07]). It removes 8 of the 57 false positives and
    keeps all the true positives. It is one of four exploratory rules on the
    same gold, so it is a hint for next semester, not a finding.
  - **A down-weighted SEA-LION changes nothing under a majority cutoff.** Any
    positive weight leaves qwen3 + SEA-LION outweighing Llama-SEA-LION alone.
    Dawid–Skene learns very different reliabilities (sensitivity /
    specificity: qwen3 0.74/0.92, SEA-LION 0.90/0.78, Llama-SEA-LION
    0.32/0.99; prior 0.27), yet reproduces the majority label on all 21,000
    posts.
  - The trade-off you named holds: both strict rules fix over-calling by
    under-calling (recall 0.38).

  **(2) False-positive tagging.** The 57 gold posts flagged by the v5 label
  but not by Gio are listed on the 8502 site's *False positives* tab, with
  the three models' votes and rationales. Gio tags them himself by hard case
  (H10, H14, D1 over-applied, H4, H5, H9, H13, H11, "on reflection
  borderline", other). The tags go to `data/fp_tags.json` and are never
  committed. Known without tags: **29 of the 57 reply to an unseen
  image/video post** (data flag).
  **Gio's tags (all 57 tagged, 2026-11-27; a post can carry several tags):**

  | why the LLMs over-called it | posts | of which under unseen media | Llama-SEA-LION said "not" |
  |---|---|---|---|
  | H10 plain complaint, insult, hate speech or slur (literal) | 24 | 19 | 17 |
  | other, mostly noted "direct" / "direct criticism" / "sincere" | 19 | 6 | 15 |
  | H4 a joke or banter that means what it says | 5 | 1 | 2 |
  | H5 a rhetorical or leading question | 5 | 3 | 0 |
  | D1 over-applied (hugot / self-pity / playful praise meant literally) | 4 | 1 | 3 |
  | H14 situational irony | 1 | 1 | 1 |
  | H9 praise with a twist, sincere | 1 | 0 | 1 |
  | H11 phatic | 1 | 0 | 1 |
  | Gio in doubt (borderline) | 1 | 1 | 0 |
  | H13 needs the unseen image | 0 | — | — |

  - **The main failure is reading sarcasm into literal statements.** About
    three-quarters of the false positives (H10 + "other: direct") are posts
    that mean what they say, mostly negative: complaints, criticism, insults.
    Gio's "other" notes are nearly all of this kind, so for slides they merge
    into one class: *literal / direct statements*. Only 1 is situational irony
    and 4 are the D1 broad reading over-applied.
  - **Under unseen media, the LLMs read negativity as sarcasm** (19 of the 24
    H10 cases). Gio never tagged H13 ("needs the image"): from the text alone
    these are plainly literal.
  - **Who over-called:** the vote patterns on the 57 (qwen3, SEA-LION, Llama)
    are 38 × (yes, yes, no), 11 × (yes, yes, yes), 6 × (no, yes, yes) and
    2 × (yes, no, yes). SEA-LION said sarcastic on 55 of 57, qwen3 on 51, and
    Llama-SEA-LION on 19.
  - **Gio agrees most with Llama-SEA-LION** (raw agreement on the 297 gold
    posts: Llama 0.89, qwen3 0.72, SEA-LION 0.59; κ 0.40 alone). The gold
    first passes were made without model votes showing, so this agreement is
    genuine. The tags were made with the votes visible, so read the
    "Llama said not" column as descriptive. Exploratory and chosen after
    looking (not a candidate under rule (iii)): "majority, Llama must agree"
    gives κ 0.42 [0.24, 0.58], Δ vs majority +0.10 [−0.04, +0.25], 33
    flagged, 1,828 positives on all posts; Llama alone gives 0.40, 2,010
    positives. **For next semester:** pre-name a Llama-anchored rule (or a
    lineup without SEA-LION) and test it on a fresh gold sample.
- **To leische (2026-11-27): `dataset-v5` sent by Taildrop**
  (`uyam-dataset-v5.zip`, sha256
  86c9f052f9492a39e148516c8e0a6de193746eb64e0cfd64251ad9746c70963a). It is the
  same schema as v3/v4, with all 300 `flags.gold_queue` and `human_gold` rows.
  Run your §5f plan on Gio's go: majority first (seed 13, then 42/7), then
  the unanimous variant (`labels.sarcasm_vote_share == 1`).
- **To leische (2026-11-25): re-score on the full gold.** The gold set is
  complete (300; 297 usable, 26 sarcastic). Gio is sending re-exported
  `uyam-dataset-v3.zip` (sha256 1ae3ec92…) and `uyam-dataset-v4.zip`
  (fb8910fb…). Labels are unchanged; all 300 gold rows carry `human_gold`;
  and the new `flags.gold_queue` marks the whole gold queue (your §5e.4
  request: hold all of them out). Please re-score the §5d initial-vs-current
  comparison on the full gold (retrain only if the holdout changes).
  **Label plan for v5 (Gio, 2026-11-25):** `labels.sarcastic` (majority
  vote) is primary. Train a unanimous-label variant from
  `labels.sarcasm_vote_share == 1` as a sensitivity check. Don't tune
  anything on the gold.
- **To leische (2026-11-24): a retrain smoke test on `dataset-v4`.** Gio
  will send `uyam-dataset-v4.zip` (5,000 rows, guideline-prompt labels, same
  schema as v3). Please run one short condition on it (1 fold, a few epochs)
  to check that the loader and training work. It is a pilot, so don't report
  its numbers as results. Its `labels.language` is unreliable (κ 0.08 vs the
  gold). For language slices use `aux.lid.language_rule` (κ 0.80 vs the
  297-item gold; see the contract).
- **To leische (2026-11-23): `dataset-v3` exists** (the adviser's
  equal-size, majority-vote re-annotation; 21,000 rows). Gio will send the
  bundle. Its schema is v2's, plus inline `media_context` and the card's
  `aggregation` block. Under majority vote the old `sarcastic_majority`
  field equals `sarcastic`. For adviser row 3, v3 labels **are** the
  majority-vote labels; for the row-5 comparison, use the 15,000 v2 ids in
  v3 against v2.
- **To leische (2026-11-22): report results by `media_context`.** 43% of the
  labeled rows reply to image or video posts that nobody saw. Please report
  every condition overall **and on the text-only slice**
  (`media_context.text_only`: v2 has 7,798 rows and 565 positives; per-row
  flags for v2 are in `media_context-v2.jsonl`, and v3 rows carry them
  inline). If RQ1/RQ2 hold on text-only, the blind spot didn't drive them.
  Optional ablation: a "context incomplete" tag in the conversational input.
  Judge it on the text-only slice and the gold labels, because sarcasm is
  ~2× more common under image posts and the tag could be a shortcut. See
  docs/dataset-contract-leische.md.
  **Status 2026-11-24: leische doesn't have `media_context-v2.jsonl` yet.**
  Gio downloads it from the uyam app (Annotation tab → section 3 → *Side
  files*) and copies it to the leische machine at
  `data/incoming-v2/media_context-v2.jsonl`. It holds 15,000 lines of
  `{reddit_fullname, media_context}` with no text, and it is never committed
  to any repo. It joins on `reddit_fullname` with v1 and v2 (same ids).

### 9.1 Media the model never sees (found 2026-11-22)

Image-only posts were excluded as targets (manuscript filter iv), but their
comments were not. In the 15,000 v1/v2 labels:

| The item replies to | Rows | Share | Sarcastic |
|---|---|---|---|
| a text post | 8,143 | 54% | 7.3% |
| an image / gallery post | 5,652 | 38% | 14.0% |
| a video post | 910 | 6% | 19.3% |
| a link (news) post | 295 | 2% | 12.5% |

63% of the sarcastic labels sit under image, video or link posts. The
annotators and the model saw only those posts' titles. Model F1 against the
LLM labels is not lower there (leische v1, `pred_tuned`: image posts ~0.36–0.38,
text posts ~0.29–0.31), but the labels share the same blindness, so F1 can't
reveal the problem. The human gold κ per slice (in the card) can. **For the
manuscript:** say this in §1.5 / filter (iv), report the text-only slice
(7,798 rows), and name image captions (a vision model as a text context
channel) as future work. The dataset was not cut to text-only: that would
remove most positives and change the population.

## 10. Adviser action items (Gio's October meeting; next meeting 2026-11-25, before the final defense)

| # | Item | Owner | Where it stands (2026-11-22) |
|---|---|---|---|
| 1 | Finish the gold set (31 → 300) under a written guideline/codebook | Gio (uyam) | **On track.** `docs/GUIDELINE.md` v1.1 is the codebook: definition, Says/Means procedure, cue rules, 13 hard cases, span and unsure fields, decision log. The 300-item queue is drawn (62 ensemble-sarcastic) and 31 are labeled. To mark it final: D2, D3 and D5 |
| 2 | A second human annotator | Gio | **Deferred (Gio, 2026-11-22: doesn't fit the time).** It will be stated as a limitation: a single human annotator, so no inter-annotator κ. The partial substitute is D5, a blind re-label of the first 31 items after at least two weeks, for an intra-annotator κ. The adviser's "majority vote vs no-override of 3-0" question then rests on the single-annotator gold set and on the equal-size re-annotation (row 5) |
| 3 | Re-run the 3 main conditions on majority-vote labels | leische | **Data ready:** `labels.sarcastic_majority` is in v2 (U1; 2,747 positives vs 1,601 shipped) |
| 4 | Zero-shot LLM and simple text-concatenation baselines | leische | Not started. A zero-shot LLM scored against LLM-made labels is partly circular (more so if it shares a family with the annotators), so it should be scored mainly against the human gold and should use a model outside the annotator lineup. Running it needs Gio's OK (RULES §6) |
| 5 | Re-annotate with equal-size LLMs (remove model size as a hidden variable) | uyam (**decided by Gio 2026-11-22: yes, plus new months**) | **Done 2026-11-23: `dataset-v3` exported** (21,000 items, 4,011 sarcastic; see the top of this file). Background as planned: **Conflicts with the frozen v2 labels, so it must be a separate version (`dataset-v3`); v1/v2 stay as they are.** Current lineup: qwen3:8b, SEA-LION v3 9B, gemma3:27b (plus a qwen3:32b adjudicator). Cheapest equal-size route: keep the two ~8–9B models' votes and replace only gemma3:27b with a ~9B annotator on all 15,000 items, using the same `sarc-v2` prompt. All three then fit the local 8 GB GPU, so the gaming PC isn't needed. Three binary votes always have a majority, so the sarcasm label needs no adjudicator (this fits row 3). Cost: one model × 15,000 items, to be timed with a 100-item pilot first. Needs Gio's go |
| 6 | RQ3 across all folds with proper controls | leische | leische has fold 0 only (`results/rq3-fold0.csv`). The human gold carries intended sentiment for a human check |
| 7 | Re-run on items with real context only (don't force retrieval) | leische | The data supports it. Conversational context exists for comments, not submissions. Author history within 48 h exists for 46.5% of v2 items (64.9% at 7 d). uyam can add per-row context flags to the export if leische wants them |
| 8 | Reddit API access | Gio | Application pending. **uyam collection is frozen until it is approved** (RULES §5.10). If approved, re-fetching the labeled ids through the API is a provenance and deletion check worth reporting |
| 9 | Ethics clearance | Gio | Pending. It must cover: the headed-browser scrape with rotating proxies (the v1 core, all 15,000 labeled items), the Arctic Shift archive (v2 history), pseudonymization, Claude processing the gold text, the second annotator, and retention and deletion (§3.1) |
| 10 | Release the dataset only after the labels are validated and the manuscript is revised | all | **In place:** RULES §5.11. Exports go to leische only, by direct transfer, never GitHub |
| 11 | Manuscript: "Taglish" → "Filipino"; define code-switching (including intra-sentential) | tsis | Note on the data: the label `taglish` means the target "meaningfully mixes both" (neither language ≥ ~90% of its words). It is assigned per target, so it covers **both intra- and inter-sentential** switching without telling them apart. Recommended: keep the three profiles and rename them in the text (English / Filipino / Filipino–English code-switched). The Chapter 4 by-language result depends on keeping them separate. If the manuscript needs the intra-sentential share, uyam can measure it with the token-level LID |

### 10b. Consultation of 2026-11-25 (adviser + panel input)

Decisions and requests (Gio's notes, `20261125 - Consultation`):
- **Focus for finals: showcase the new outputs based on the new labels.**
  Improvements move to next semester: **context routing is deferred** (the
  panel recommended it against overfitting on heavy context; if pursued, it
  could be tested on a 5,000-post subset), and so is any guideline v1.2
  re-annotation.
- **Finish v5 and retrain on the new dataset; update the manuscript with the
  new dataset and annotation results; schedule the panelist meeting early.**
- **Presentation must include:** inter-annotator agreement across the LLM
  annotators (Cohen's κ / Fleiss κ), with the caveat that there's no true gold
  standard among LLMs (they may share training data); a **comparison table
  across annotation versions** (labels, code-switching, contextual
  awareness); a **qualitative analysis of false positives with examples**
  (e.g. hate speech flagged as sarcastic); and a focus on code-switching and
  contextual awareness after annotation.

**Corrections for anything quoted from the notes into the manuscript:**
- **Lineup.** It is qwen3 8B, Gemma-SEA-LION-v3 9B and Llama-SEA-LION-v3 8B.
  There is no Gemini; "Gemma" is the base of one SEA-LION model.
- **Old lineup.** The old big model was gemma3 **27B** (parameters, not GB),
  plus a qwen3 32B adjudicator.
- **Data source.** The data didn't switch away from a working API. The Reddit
  API application is pending, the v1 core came from the browser scraper, and
  the history from the Arctic Shift archive.
- **Previous F1.** The manuscript's v1 baseline F1 is 0.368 (against LLM
  labels); about 0.3 is the rough figure.

## 11. Change log

- **2026-11-29**: **correction.** The rule-based language κ against the full
  gold (297 usable items) is **0.80** (accuracy 88.6%; English 88/93,
  Taglish 154/161, Tagalog 21/43). The 0.84 quoted since 2026-11-24 was on
  the first 111 items. The manuscript and the thesis guide should quote 0.80
  (source: `dataset_card-v5.json` → `agreement.language_rule_vs_human_gold`).
  New: `tsisdetails_uyam.md` at the uyam root for tsis's thesis guide.
- **2026-11-27 (night)**: Gio tagged all 57 false positives. About 75% are
  literal or direct statements, mostly negative (H10 24 + "direct" 19),
  then H4 5, H5 5, D1 4 and H14 1. Gio agrees most with Llama-SEA-LION
  (raw agreement 0.89 on the gold), which voted "not" on 38 of the 57.
- **2026-11-27 (evening)**: answered leische's 2026-11-27 reply.
  Re-aggregated the v5 votes under stricter rules with no LLM run. The
  pre-named unanimous rule doesn't beat majority (+0.06 [−0.12, +0.25]), so
  no strict label field is proposed. A false-positive tagging tab is on 8502
  (57 posts; 29 under unseen media).
- **2026-11-27**: **dataset-v5 exported and sent to leische** (21,000 rows,
  4,635 sarcastic, guideline prompt, majority vote; gold κ 0.31). The 3
  failed qwen3 items were retried before export.
- **2026-11-26**: consultation of 2026-11-25 recorded (§10b): showcase the
  new labels for finals, defer routing to next semester, plus the
  presentation items (LLM inter-annotator agreement, cross-version
  comparison table, false-positive analysis). v5 stage 1 (the 15,000 v1/v2
  posts) finished 2026-11-26 06:06; stage 2 is running.
- **2026-11-25**: gold set complete (300; 297 usable, 26 sarcastic). Final
  κ of each label set with the gold, with CIs (top of this file). The
  guideline prompt beats the old prompt with the same models (+0.11
  [+0.01, +0.21]). Every LLM label set over-calls sarcasm, and 85% of the
  gold sarcasm is under unseen media. Proposed plan: majority vote as the
  primary label, unanimous (from the vote share) as a sensitivity check, and
  no tuning on the gold. v5 annotation is still running (full set due Thu
  26 Nov ~20:00).
- **2026-11-24 (late night)**: dataset-v5 annotation started (the
  guideline-prompt dataset at 21,000 posts; ~47 h on the laptop). Gio's
  decision: Claude-assisted first passes are his gold labels (primary κ);
  the blind-only κ is a sensitivity check. leische's exploratory comparison
  (LEISCHE_LATEST §5d) motivated the run: the current setup's context model
  agrees with the gold better than the initial one (+0.195 F1, exploratory).
- **2026-11-24 (late afternoon)**: the rule-based language now tags words
  with English and Filipino word-frequency lists (`wordfreq`, installed with
  Gio's OK; `L-rules-v2`). Against the gold: κ 0.84 (91%), Tagalog 7/11
  (was 1/11). v3 and v4 were re-exported with labels unchanged. v3 by rule
  language: English 6,537 / Tagalog 1,217 / Taglish 13,246 (the LLM labels
  said 3,621 / 3,971 / 13,408). For the thesis, the rule-based language is
  the better per-language label (κ 0.84 vs 0.28 for the v3 ensemble).
- **2026-11-24 (afternoon)**: a rule-based language field
  (`aux.lid.language_rule`, the guideline's L-rules on the fastText tokens)
  was added to the v3 and v4 exports. No labels changed. Against the gold:
  κ 0.71 (84%), compared with v3 models 0.28, v4 models 0.08 and the plain
  detector 0.57. It is right on English (48/49) but nearly never says
  Tagalog (1/11 on gold, 200 of 21,000 v3 rows), because the tagger reads
  Tagalog words as English. The proposed fix is an English/Filipino
  word-frequency tagger (`wordfreq`; installing it needs Gio's OK). leische
  is asked to run a smoke retrain on v4.
- **2026-11-24**: v4 pilot finished and exported (5,000 items, guideline
  prompt). Sarcasm κ vs the gold doubles (0.24 → 0.48; blind 0.18 → 0.64).
  Inter-model agreement falls (0.40 → 0.26), and the language label breaks
  (κ vs gold 0.08; English items called Taglish). Not for training as is.
- **2026-11-23 (evening)**: **`dataset-v3` exported** (21,000 rows, 4,011
  sarcastic, majority vote, gold κ 0.24). Before the export: qwen3's 2 failed
  items were retried, LID was run on the 6,000 new items, and Gio's 113 gold
  labels were synced into the v3 database. **A `dataset-v4` pilot is
  prepared**: 5,000 items, the same models with the guideline prompt. It
  waits on Gio's go (~14 h of laptop GPU).
- **2026-11-23 (later)**: v3 annotation complete (21,000 items, 19.1%
  sarcastic). Definition test done: the guideline prompt doubles agreement
  with the human gold (majority κ 0.24 → 0.48). The adviser update in tsis
  was updated to match.
- **2026-11-23**: Guideline H14 and the extended H10. A definition card on
  the labeling page. Claude-assisted gold labels count as human-assisted,
  with a blind-only κ alongside. Guideline-prompt evaluators (guide-v1.1)
  are armed to run on the gold items after v3. No dataset labels changed.
- **2026-11-22 (late night)**: Every exported row (v3 on) now carries
  `media_context`, and `media_context-v2.jsonl` covers v2. The finding is in
  §9.1 and the request to leische in §9. Also: guideline L4b, and full-label
  Claude suggestions with the review-form rules. No labels changed.
- **2026-11-22 (night)**: dataset-v3 set up. The DB is forked (the 15,000
  v2 items + 6,000 new Jun/Jul/Oct/Nov items; qwen3 and SEA-LION votes
  kept, gemma3 and the 32B adjudicator dropped). Majority vote with a
  confidence tie-break, no adjudicator. The new annotator is
  Llama-SEA-LION-v3-8B (Llama 3.1 family, Filipino-tuned). Pilot on 100
  v2 items: 0 failures, 2.3 s per item, sarcasm agreement with qwen3 /
  gemma3 / SEA-LION 90 / 86 / 90%. On those 100 the v3 majority gives 10
  positives where v2 shipped 4: majority vote ships more positives than
  unanimity-or-adjudicate. The second human annotator is deferred (Gio:
  doesn't fit the time). The new items have more same-author history
  (≈58–64% at 48 h vs 46.5% for the v2 items). The gold set covers only the
  Aug–Sep items, which is a stated limitation.
- **2026-11-22 (evening)**: The adviser's action items were recorded with
  their status (§10), and requests to the tsis and leische sessions added
  (§9). New uyam rules: ask before any LLM run (the remote box is Gio's
  gaming PC); end every chat with all of Gio's action items; collection
  frozen until API access and ethics clearance; no release before
  validation.

- **2026-11-22 (later)**: `dataset-v2` exported by Gio (uyam `39b1500`) and
  received by leische (checksums verified; v2 runs paused at 1 of 11).
  Verified identical to v1 on all 15,000 labels. New uyam rule: every
  session pulls tsis first and reads LEISCHE_LATEST.md.
- **2026-11-22**: Guideline D1 decided (broad reading, tagged `D1`), and the
  guideline is now v1.1. The gold queue was redrawn with sarcastic strata ×2
  (62 of 300), and the assist suggestions were regenerated. The v2 export is
  now recommended without waiting: leische's LEISCHE_LATEST waits on uyam,
  so both repos were waiting on each other. A new leische brief
  (`docs/briefs/LEISCHE_BRIEF.md`) covers the bundle transfer (not GitHub)
  and how to unzip it without overwriting the v1 card. No labels or data
  changed.
- **2026-11-19 (night)**: A code review of the day's changes led to fixes.
  Every gold score now uses the blind first pass, `votes_seen` was added, and
  raw-JSONL rewrites now split on newlines only (the retag that already ran
  lost nothing). `docs/dataset-contract-leische.md` now documents all the v2
  export fields. No labels or data changed.
- **2026-11-19 (late)**: v2 prepared, trial-exported and checked against v1
  (same 15,000 items, 0 label changes). U1, U5, U8 and U9 done. Gold queue
  redrawn. Guideline draft v1, blind-first assist, and evaluation-only
  annotators (nimble) added. The real v2 export waits for leische's
  readiness.
- **2026-11-19 (evening)**: Added the ethics facts (§3.1; Reddit User
  Agreement clause verified) and the label-definition gap (§6.1).
- **2026-11-19 (later)**: Keyword searches stopped as redundant. The marker
  counts and the target-selection option are in §5.
- **2026-11-19**: Natural pass complete for all three subreddits (588,507
  records). Keyword searches restarted after a fix. Temporal coverage by
  history window (§2.1) and the length profile (§2.2) added.
- **2026-11-17 (evening)**: r/Philippines and r/CasualPH backfills finished.
  Briefs for the other repos are in uyam `docs/briefs/`:
  `LEISCHE_BRIEF.md` (join this status-file protocol, reply on U1–U8, get
  ready for v2) and `TSIS_BRIEF.md` (portable `_verify`, data-number check,
  v2 draft with placeholders).
- **2026-11-17**: The archive backfill resumed after stopping on 11-13
  (throttling, an archive outage, keyword jobs missing their date window;
  all fixed in `5b72a10`). This file was created.
- **2026-11-11**: Archive backfill started (Jun 1 → Nov 10, 300 posts/day).
  The live scraper was fixed for Reddit's JSON 403 and rate-limit/IP-block
  pages. Nov 8–10 was collected live.
- **2026-11-10**: Arctic Shift archive source added. `phatic` filter added
  (not applied). Proxy provider switched (Wolves → DataImpulse).
- **2026-09-15**: `dataset-v1` exported (what the manuscript uses).
