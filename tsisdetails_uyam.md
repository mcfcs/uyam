# tsisdetails_uyam — data-side details for tsis's thesis guide

Read by the tsis thesis guide (`site/`) from uyam `origin/main`. Same rules as
`UYAM_LATEST.md`: every number names its source, each section is dated, and
there are no usernames, ids or verbatim post text. Sources abbreviated below:
**card** = `data/annotated/dataset_card-v5.json` (exported 2026-11-27 03:25,
`uyam_commit` 7dd6332); **rules** = `uyam annotate compare-rules`
(`data/rule-compare-annotation-v5.md`); **gold** = Gio's gold labels, all 300
items, 26 sarcastic (every gold figure here was re-scored on all 300 on
2026-11-30; the exported dataset cards still carry earlier 297-item values).

---

## 1. dataset-v5 card figures tsis can't read (2026-11-29; gold figures 2026-11-30)

**Exclusions** (card → `counts.candidates`; corpus 588,507 → eligible 512,471):

| reason | records |
|---|---|
| too_short | 29,331 |
| bot_author | 20,664 |
| link_post | 11,104 |
| too_few_tokens | 10,220 |
| moderator_sticky | 2,415 |
| deleted_author | 885 |
| **six original filter reasons, total** | **74,619** |
| phatic (seventh reason, added 2026-11-19; unlabeled items only) | 1,417 |
| **all exclusions** | **76,036** |

120 already-labeled phatic posts are kept and flagged, not excluded (card →
`counts.phatic_flagged_rows`).

**Language rule vs gold** (query: gold language vs `lid_results.language_rule`):
**κ 0.786, accuracy 0.880 on all 300** items. That's English 88/93, Taglish
155/163, **Tagalog 21/44** (the rest are called Taglish). **The manuscript's
0.84 was on the first 111 items: quote 0.79.** The plain fastText LID
(90%-only rule, `lid_results.language`) scores **accuracy 0.760 (228/300), κ
0.536 on all 300**: English 70/93, Taglish 157/163, Tagalog 1/44 (43 called
Taglish). The card's `agreement.lid_vs_human_gold_language` says 0.761 because
it was computed on 297.

**Fleiss' κ among the three annotators** (card → `agreement.labels.*.fleiss_kappa`,
21,000 items each):

| label | Fleiss' κ |
|---|---|
| sarcastic | 0.260 |
| language | 0.235 |
| literal sentiment | 0.562 |
| intended sentiment | 0.515 |

The v5 ensemble labels vs gold (Cohen's κ, all 300; query on the v5
`aggregates`): sarcastic 0.305, language 0.191, literal sentiment 0.560,
intended sentiment 0.577.

## 2. Pipeline stage counts for v5 (2026-11-29)

| stage | in → out | wall clock | source |
|---|---|---|---|
| collected | 588,507 records (40,125 posts, 548,382 comments), 3 subreddits, 2026-06-01 → 11-10 | Arctic Shift backfill 2026-11-11 → ~11-17; Shreddit walks 11-10/11 | card → `counts.corpus` |
| indexed | 588,507 → 588,507 | 74 s (streamed index, 2026-11-19) | HANDOFF 2026-11-19 |
| filtered | 588,507 → 512,471 eligible (76,036 excluded; §1) | minutes | card → `counts.candidates` |
| targets | 512,471 → **21,000**: the 15,000 v1/v2 posts + 1,600 each Jun/Jul/Oct + 1,200 Nov 1–10 (seed 13) | — | v3 `fork` / `target_priority` |
| v4 pilot subset | 21,000 → 5,000 (all 300 gold + 4,700 stratified by month × v3 label × v3 language) | 13.8 h (2026-11-23 11:06 → 11-24 00:52) | v4 `fork_info` |
| gold votes reused | 900 votes (300 gold × 3 models) imported from the guideline-prompt test | — | `annotate import-eval-votes` |
| v5 stage 1 | +11,362 v1/v2 posts × 3 models | 34.3 h (2026-11-24 19:50 → 11-26 06:06) | `data/.v5-run.log`, DB timestamps |
| v5 stage 2 | +4,638 new-month posts × 3 models | ~13.6 h (11-26 06:06 → 19:41) | DB timestamps |
| annotated per model | qwen3 8B 21,000 · Gemma-SEA-LION 9B 21,000 · Llama-SEA-LION 8B 21,000 | mean s/item ≈ 2.5 / 5.8 / 2.3 (laptop RTX 4070, 8 GB; SEA-LION partly on CPU) | `annotate status` |
| failures | qwen3: 3, all retried and stored 2026-11-27 | ~10 s | HANDOFF 2026-11-27 |
| aggregated | 21,000: 3,592 unanimous, 17,408 majority, 0 unresolved | seconds | card → `label_distributions.resolved_by` |
| exported | 21,000 rows; 4,635 sarcastic (22.1%); corpus dump 352,176 records by labeled authors | minutes | card → `counts`, `readiness` |

For comparison: the v3 annotation (same posts, old prompt) took 30.4 h (HANDOFF 2026-11-23).

## 3. Version comparison for slides (2026-11-29)

| | v1 (manuscript) | v3 | v4 pilot | v5 (final) |
|---|---|---|---|---|
| annotators | gemma3 27B, qwen3 8B, SEA-LION v3 9B + qwen3 32B adjudicator | qwen3 8B, Gemma-SEA-LION v3 9B, Llama-SEA-LION v3 8B | same as v3 | same as v3 |
| prompt | sarc-v2 | sarc-v2 | guide-v1.1 (guideline) | guide-v1.1 |
| aggregation | unanimous for sarcastic, else adjudicator | majority, ties by confidence | majority | majority |
| items | 15,000 (Aug–Sep) | 21,000 (Jun–Nov) | 5,000 | 21,000 (same posts as v3) |
| sarcastic | 1,601 (10.7%) | 4,011 (19.1%) | 1,104 (22.1%) | 4,635 (22.1%) |
| Fleiss' κ (sarcasm, 3 annotators) | 0.376 | 0.404 | 0.259 | 0.260 |
| κ vs gold, sarcasm (all 300) | 0.28 [0.13, 0.41] | 0.20 [0.09, 0.31] | 0.31 [0.19, 0.42] | 0.31 [0.19, 0.42] |
| flagged / precision / recall vs gold | 62 / 0.26 / 0.62 | 80 / 0.20 / 0.62 | 80 / 0.26 / 0.81 | 80 / 0.26 / 0.81 |
| language label (shipped `labels.language`) κ vs gold | 0.51 | 0.37 | 0.19 | 0.19 |
| recommended language label | rule-based `aux.lid.language_rule`, κ 0.79 (§1), for every version | ← | ← | ← |

Sources: each version's card (`readiness.sarcastic_positives`,
`agreement.labels.sarcastic.fleiss_kappa`); κ / precision / recall vs gold
and the language κ from the gold vs each version's `aggregates` (bootstrap
95% CIs, 2,000 resamples, seed 13; rules). **Key paired comparison:** the
guideline prompt vs the old prompt, same models and posts, Δκ **+0.11
[+0.01, +0.21]**. Guideline vs v1: +0.03 [−0.09, +0.16]; v1 vs v3: +0.08
[−0.05, +0.21] (UYAM_LATEST, gold table). Stricter vote rules over the v5
votes: the pre-named unanimous rule κ 0.37 [0.17, 0.54] (22 flagged) vs
majority 0.31, Δ +0.06 [−0.12, +0.22], not adopted (rules; UYAM_LATEST §9).

## 4. False-positive examples for the defense (2026-11-29)

Gold posts the v5 label calls sarcastic but Gio labeled not sarcastic: **59**
on all 300 items (57 on the earlier 297-item basis). Gio tagged those 57
(`data/fp_tags.json`, local; counts in UYAM_LATEST §9); the 2 extra are
untagged so far:
- H10 literal complaint or insult: 24
- "direct" statement: 19
- H4 joke: 5
- H5 rhetorical question: 5
- D1 over-applied: 4
- H14 situational irony, H9, H11, doubt: 1 each

31 of the 59 reply to an unseen image or video. Votes are given as **(qwen3,
SEA-LION, Llama-SEA-LION)**. Examples are **paraphrased and generalized** so
no post can be searched; the names of people and groups are removed.

**H10: a literal complaint or insult read as sarcasm (24)**
- Under a news video about a provincial official and flooding: *"He'll win
  again anyway; his voters come cheap, haha."* Votes (yes, yes, no). The
  models read "he'll win" as mock praise. It's a cynical but literal
  prediction.
- Under a post about a careless household helper: a long reply saying it's
  unacceptable to pay someone who can't do the basics and is unhygienic with
  the food. Votes (yes, no, yes). The models took the indignant
  rhetorical-question framing as irony. It's direct criticism.

**"Direct": the post means exactly what it says (19)**
- In a breakup-advice thread: *"Just make her move out, and take her to the
  barangay over the money she owes you."* Votes (yes, yes, no). The models
  invented a hidden meaning (frustration). It's blunt, literal advice.
- In a souvenir thread: an anecdote that a gifted "local" textile turned out
  to be made abroad, so check the label. Votes (yes, yes, no). An ironic
  *situation* told sincerely, not a sarcastic stance.

**H4: a joke that means what it says (5)**
- Under a post about being tired of dating: *"I volunteer as one more frog;
  maybe I'm the prince."* Votes (yes, yes, yes). Playful flirting, with no
  pretended attitude.
- Under a "college is hard" post: *"Think of it as training; work is
  rougher because money's involved 😆."* Votes (yes, yes, no). Friendly,
  literal advice with a laugh.

**H5: a rhetorical or leading question (5)**
- In a fast-food thread, answering a cynical comment: *"They just shared a
  photo, and it's already validation-seeking?"* Votes (yes, yes, yes). A
  genuine pushback phrased as a question.
- *"Are we really getting offended over harmless memes?"* Votes (no, yes,
  yes). A plain opinion phrased as a question.

**D1 over-applied: hugot or self-pity meant literally (4)**
- Under a "must be nice to be rich" post: *"…and they can even travel to visa
  countries 🥲 sana all."* Votes (yes, yes, yes). Sincere, wistful envy.
- *"Fasting is draining my will to live, and it's still hours till 1 pm!"*
  Votes (yes, yes, no). An exaggerated but literal complaint (hyperbole
  without inverted intent).

**Why the models over-call** (from the tags and votes): they treat
negativity, exaggeration, laughter or a question as a sarcasm cue, and
invent a "says vs means" gap the text doesn't have. Across the 57 tagged,
SEA-LION said sarcastic on 55, qwen3 on 51 and Llama-SEA-LION on 19. Gio's
raw agreement with each model on all 300 gold posts: Llama-SEA-LION 0.88,
qwen3 0.72, SEA-LION 0.58.

## 5. Collection and ethics facts (2026-11-29)

- **Sources:**
  - Shreddit, a headed-browser scraper of Reddit's pages: the 2026-08-01 →
    09-04 core, which holds all 15,000 v1 labeled posts, plus walks on
    2026-11-10/11 for Nov 8–10.
  - Arctic Shift, a public third-party Reddit archive API: backfill
    2026-06-01 → 11-10, run 2026-11-11 → ~17.
  - Subreddits: r/Philippines, r/CasualPH, r/OffMyChestPH.
- **Official Reddit API:** the application is pending. **Collection is frozen**
  until it is approved *and* ethics clearance is done (uyam RULES §5.10). The
  archive is not presented as a substitute for the API.
- **Pseudonymization:** usernames are replaced by an HMAC-SHA256 `author_hash`
  on ingest. They are never stored, logged or exported, and tests check
  this. The key never changes, so author history stays linkable.
- **Archive caveats:** scores are archive-time, not live. Comment streams use
  a ≥ 3-day reply horizon. The archive may keep content later deleted on
  Reddit; a deletion check needs the API.
- **Media:** images and videos are never downloaded or shown to the models.
  Gold labels were made from the text; from 2026-11-22 the labeling page
  also hid the Reddit link until the first save (guideline 6.3b).
- **Storage and sharing:** data stays on the laptop and goes to the leische
  PC only by Tailscale direct transfer. It is never on GitHub. **No dataset
  release** until the labels are validated and the manuscript is revised
  (RULES §5.11).
- **Gold annotation:** one human annotator (Gio), 300 posts labeled under
  the written guideline (`docs/GUIDELINE.md`).
- **Retention and deletion policy:** *not yet decided.* It is needed for the
  ethics text.

## 6. Open questions for tsis (2026-11-30)

1. Update the language-rule κ in the manuscript from 0.84 (111 items) to
   **0.79 (all 300)**, and say Tagalog is the weak class (21/44).
2. The filter table: six reasons (74,619) plus the `phatic` seventh (1,417).
   Should the manuscript list phatic as a seventh filter?
3. Which language label goes in per-language results: the rule-based one
   (recommended), or the shipped LLM `labels.language` (κ 0.19 on v5)?
4. Gold reporting: every figure on all 300 items (this file and
   UYAM_LATEST); the cards' older 297-item values are superseded.
5. The retention/deletion policy and the API status line for the ethics
   section: Gio to decide.
6. Exploratory and next-semester only: the confidence-floor rule (+0.04
   [+0.01, +0.07]) and a Llama-anchored rule (κ 0.40). Are they mentioned
   as future work, or left out?
