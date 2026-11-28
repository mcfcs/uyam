# Dataset Contract: uyam → leische

This document is the handoff contract between **uyam** (data collection +
annotation, this repo) and **leische** (the model repository for the thesis
*Context-Aware Sarcasm Detection in Code-Switching Social Media Posts*).
uyam's responsibility ends at the artifacts described here; leische must not
need to re-crawl Reddit or re-run annotation.

The model-side companion — architecture, notebook plan, feature-to-model
mapping, and upgrade recommendations — is
[leische-model-notebook-guide.md](leische-model-notebook-guide.md).

## 1. Artifacts and versioning

Produced by `uyam annotate export --version v1` under `data/annotated/`:

| File | Contents |
|---|---|
| `dataset-v1.jsonl` | One row per resolved annotation target (submission or comment) — the training dataset |
| `dataset-v1.parquet` | Same rows, flattened (nested objects as `*_json` string columns) |
| `corpus-v1.jsonl` | Pseudonymized corpus dump, the source for temporal context. v1: the full collected corpus. From v2 the default (`--corpus-scope labeled_authors`) is every exported row plus every record by an author of an exported row; `--corpus-scope all` dumps everything. The card's `corpus_dump_scope` says which |
| `dataset_card.json` | Counts, label distributions, agreement statistics, model provenance, filter settings. Always the latest export; from v2 each export also writes `dataset_card-<version>.json` |
| `uyam-dataset-v1.zip` | All of the above plus `SHA256SUMS.txt` — the transfer bundle |

Transfer: the Annotation tab's **Download bundle (.zip)** button serves the zip
to whichever browser is viewing the app, so opening the app at
`http://<tailscale-ip>:8501` from the leische machine downloads it there
directly. Unzip and verify with `sha256sum -c SHA256SUMS.txt`.

Versioning: the dataset version (`v1`) is bumped for any re-export with
different labels; `dataset_card.json` records the `prompt_version`
(annotation prompt contract), the `uyam_commit` hash and `created_at`.
Treat `(dataset_version, prompt_version, uyam_commit)` as the full identity
of the dataset.

**Only these files are the contract.** The CSV buttons in the Streamlit app
(`annotated-review.csv`, `uyam_export.csv`) are eyeballing aids: they carry
no context snapshot, no cues, no per-annotator confidence, no LID ratios and
no identity stamp. Do not build the model dataset from them.

## 2. Row schema (`dataset-v1.jsonl`)

Identity and metadata:

- `reddit_fullname` — stable unique id (`t3_…` submission, `t1_…` comment)
- `record_type` — `submission` | `comment`
- `subreddit`, `permalink`, `created_utc` (ISO-8601 UTC), `score`
- `submission_fullname` — thread id (equals `reddit_fullname` for submissions).
  **Use this for thread-level fold grouping** (see §7).
- `parent_fullname`, `depth` — thread structure
- `author_hash` — HMAC-SHA256 pseudonym; consistent across this dataset and
  `corpus-v1.jsonl`, meaningless outside them. Raw usernames never ship.
- `is_submitter` — comment author is the thread OP
- `sampling_strategy` — `natural` | `keyword_oversampled` (see §7),
  `matched_query_or_keyword`. Comments inherit their submission's value, so
  the column is never blank.
- `is_text_only` — false for submissions that are link/image posts with no
  body (thesis §3.2 excludes them at candidate selection; the flag lets you
  verify none slipped through and slice by it)

Text:

- `text` — the annotation target (comments: body; submissions: title + selftext)
- `title`, `selftext` — populated for submissions, null for comments

Labels (`labels`, the ensemble finals — the training targets):

- `sarcastic` — bool. Binary sarcasm label per the thesis's four operationalized cues.
  This is the shipped (adjudicated) label.
- `sarcastic_majority` (from v2, leische U1) — bool. The three base annotators'
  own majority on sarcasm, before adjudication. A tie (only possible with fewer
  than three votes) falls back to `sarcastic`.
- `sarcasm_vote_share` (from v2) — share of base annotators voting sarcastic
  (e.g. 0.6667 for 2-1), or null with no votes. The card's `label_sets`
  compares the two label sets (rows that differ, Cohen's κ).
- `language` — `english` | `tagalog` | `taglish`
- `literal_sentiment` — surface polarity (`positive`|`neutral`|`negative`)
- `intended_sentiment` — the sentiment actually meant. **This is the ground
  truth for the RQ3 sentiment evaluation**; for sarcastic rows it is typically
  inverted/shifted from `literal_sentiment`.
- `cues` — four booleans: `polarity_inversion`, `rhetorical_intent`,
  `contextual_incongruity`, `hyperbole`. Auxiliary; interpret only when
  `sarcastic` is true.

Reliability (`reliability`):

- `resolved_by` — `unanimous` | `majority` | `adjudicator` | `human`. How the
  final label was decided (see §3) — the JOINT resolution of all four labels.
- `per_label` — the same decision for EACH label separately:
  `{sarcastic, language, literal_sentiment, intended_sentiment}` →
  `unanimous` | `majority` | `adjudicator` | `human` | `unresolved`. Sarcasm
  is `unresolved` only under `--include-unresolved`; use this rather than
  `resolved_by` when a single label (e.g. language) is what you filter on.
- `sarcasm_votes` — e.g. `"3-0"`, `"2-1"` across the base annotators
- `n_annotators`, `mean_confidence` (weakly calibrated — prefer the vote
  pattern), `needs_human`
- `annotators` — the raw per-model labels (model key + digest, all labels,
  confidence, one-sentence rationale)
- `adjudicator` — the adjudicator's labels when the item was escalated, else null

`media_context` (from v3; for v2 as the side file `media_context-v2.jsonl`,
one line per row) holds `post_type` (`text` | `image` | `video` | `link` |
`unknown`, the post the item belongs to), `is_post`, `post_body_has_media`,
`parent_has_media`, `target_has_media` and `text_only`. Neither the
annotators nor the model saw images or video: for an image post they saw only
its title. In v2, 43% of rows reply to image or video posts and carry 63% of
the sarcastic labels. **Report results overall and on `text_only`**
(7,798 rows, 565 positives in v2). The card's `media_context` has the counts
per post type and the gold κ per slice. A "context incomplete" input tag built
from it is a possible ablation. It risks a shortcut (sarcasm is about twice as
common under image posts), so judge it on the text-only slice and the gold
labels, not on overall F1.

`flags` (from v2) — `{"phatic": bool}`. True for an already-labeled item
that matches the `phatic` rule (§8.5). Such items keep their labels and stay
in the dataset (leische U9); slice or drop them as an evaluation choice.

`human_gold` — non-null only for the ~300-item stratified validation subset:
the native-speaker labels, shipped ALONGSIDE (not replacing) the ensemble
labels. **Gold rows are evaluation-only: never train on them.**

- `sarcastic`, `language`, `literal_sentiment`, `intended_sentiment`, `cues`
  (same shape as `labels`), `notes`.
- From v2: `sarcastic_span` (the sarcastic sentence(s) of the target, joined
  by `\n`, or null), `unsure` (bool).
- From v2: `first_pass` holds the reviewer's **blind first-pass** labels, in the
  same shape as the fields above (minus `notes`). The top-level fields are
  the latest save, which may be revised after the reviewer saw a
  Claude-written suggestion (`assist_seen`). `first_pass` is null only for
  rows saved before it was recorded; their top-level labels were saved blind.
- From v2: `votes_seen` (bool) is true when the model votes were on screen at
  the first save, so that first pass is not blind.
- From v2 (re-exports after 2026-11-22): `assist_before_first_pass` (bool) is
  true when the reviewer chose to see the Claude suggestion before labeling
  (a "second judgement"). That first pass is Claude-informed. It still
  counts in the gold κ, and the card reports how many there are
  (`gold_vs_ensemble_cohen_kappa.n_first_pass_with_assist`).

**To reproduce the card's human-vs-ensemble κ**, use `first_pass` when it is
non-null, else the top-level fields, and leave out `votes_seen` rows. The
card's `gold_vs_ensemble_cohen_kappa`, `lid_vs_human_gold_language` and
`uyam annotate eval-report` all follow this rule.

Sampling: v1 stratified on `sarcastic × language × record_type × subreddit ×
split`. The v2 redraw (2026-11-19) kept the 31 labeled items and drew the
rest proportionally on `sarcastic × language × split × length band`
(≤3 / 4–5 / 6+ sentences), from eligible, non-phatic items only. Split rows
(the base annotators disagreed on sarcasm, and the adjudicator decided)
are weighted ×2 (`review.gold_split_oversample`).

Auxiliary signals (`aux`):

- `tx_sentiment` — cardiffnlp/twitter-xlm-roberta-base-sentiment probabilities
  (model-independent literal-sentiment vote)
- `lid` — two-stage fastText token-ratio language ID: `auto_label` (alias
  `language`), `en_ratio`, `tl_ratio`, `other_ratio`, message-level
  `confidence`. The ensemble `labels.language` is the primary language label;
  `aux.lid` exists for the LID-validation analysis (thesis §3.2.1). The card
  reports `lid_vs_ensemble_language` and, once gold labels exist,
  `lid_vs_human_gold_language` accuracy. Each annotator's own language vote
  is in `reliability.annotators[].language`.
  - `language_rule` / `rule_version` (v3 and v4 re-exports, 2026-11-24): the
    guideline's L2–L4b rules on the same token tags (laughter and internet
    tokens aren't counted; a lone particle keeps the main language; repeats
    count). Words are tagged with wordfreq's English and Filipino frequency
    lists (Tagalog if ≥10× more frequent in Filipino), and fastText decides
    only words neither list knows (`rule_version` `L-rules-v2`). The card
    reports `language_rule_vs_human_gold`: on the full gold (297 usable
    items) κ 0.80 (accuracy 88.6%; English 88/93, Taglish 154/161, **Tagalog
    only 21/43**, the rest called Taglish), against the LLM ensembles' 0.51
    (v1/v2), 0.37 (v3) and 0.19 (v4/v5). (On the first 111 items it was 0.84.) **Recommended language label for
    per-language analyses.** No label changed; `labels.language` is still the
    ensemble's. v3: English 6,537, Tagalog 1,217, Taglish 13,246; the
    smallest language × sarcasm cell is Tagalog-sarcastic, 360.

`context` — see §5. `provenance` — `prompt_version`, `dataset_version`.

## 3. How the labels were produced

1. Three LLM annotators labeled every eligible item independently at
   temperature 0 with schema-constrained JSON output, each seeing the thread
   context (§5): `qwen3:8b` and SEA-LION v3 9B (Filipino-tuned) on an 8 GB
   local GPU, `gemma3:27b` on a 24 GB box. Field order in the output schema
   forces cue analysis before the sarcasm verdict.
2. Aggregation: sarcasm requires **unanimity**; any split (incl. 2-1)
   escalates. 3-class labels take a ≥2 majority; three-way ties escalate.
3. Escalated items were re-annotated **blind** (no access to the three votes)
   by the adjudicator `qwen3:32b`; its labels replace all labels on those rows
   (`resolved_by = "adjudicator"`).
4. Adjudications below the confidence floor (0.6) went to a human queue; human
   labels are final (`resolved_by = "human"`).
5. A stratified ~300-item gold subset (§2 `human_gold`) is labeled blind by
   the author (native Tagalog/English speaker). From v2 it follows the
   written guideline `docs/GUIDELINE.md`, and a Claude suggestion can be
   shown only after the blind first pass is saved.

Agreement statistics in `dataset_card.json`: per-label Fleiss' kappa over the
three base annotators, Krippendorff's alpha (nominal, missing-tolerant),
Cohen's kappa human-vs-ensemble on the gold subset, and fastText-vs-ensemble
language agreement. Cite these as the dataset's reliability evidence.

## 4. Provenance / reproducibility caveats

- Every per-model annotation carries the Ollama model digest, endpoint,
  server version, decoding options, and prompt version. That tuple — not
  re-running — is the reproducibility contract: temperature-0 decoding is
  near- but not bit-identical across Ollama versions, GPU kernels, and quants.
- The annotation prompt (guideline encoding the four thesis cues + five
  Taglish few-shot examples) lives at `src/uyam/annotate/prompts.py`, hash-
  guarded per `prompt_version`.

## 5. Conversational context (precomputed — use as-is)

`context` embeds **exactly what the annotators saw**, snapshotted at
annotation time:

```json
{
  "source":       "annotator_snapshot",
  "submission":   {"reddit_fullname", "author_hash", "created_utc", "title", "selftext"},
  "parent_chain": [{"reddit_fullname", "author_hash", "is_submitter", "depth", "created_utc", "text"}, ...],
  "replies":      [{...same shape...}]
}
```

`source` is always `annotator_snapshot` for annotated rows (`missing` would
mean the snapshot was lost — treat as a bug, never rebuild from the corpus).

- `parent_chain` is oldest→newest, capped at 6 ancestors (nearest 2 kept
  fullest); `replies` are up to 3 direct replies to the target; long selftexts
  are head+tail truncated. Truncation marks: `…` and `[…]`.
- For submission targets, `submission` is null (the target IS the submission)
  and `replies` hold its first top-level comments.
- Feed this object to the conversational-context encoder. Do not rebuild
  context from `corpus-v1.jsonl` for training the conversational channel —
  the labels were conditioned on THIS snapshot.

## 6. Temporal and retrieval context (leische builds these)

**Temporal** (author-history) context is reconstructable, not precomputed:
group `corpus-v1.jsonl` rows by `author_hash`, sort by `created_utc`, and take
the author's posts/comments preceding the target's timestamp (the thesis's
exponential time-decay weighting is a model-side concern). `author_hash` is
HMAC-keyed and consistent across both files, so author histories are exact
within this dataset.

**Retrieval** context (sarcastic / non-sarcastic exemplars) is built at train
time from the labeled rows. To avoid leakage, restrict each fold's retrieval
pool to that fold's TRAINING rows only — never retrieve from validation/test.

### Dataset card additions

- `readiness` — the numbers the model-side gate checks: exported rows,
  sarcastic positives, the smallest `language × sarcastic` cell, gold items
  labeled and their sarcasm Cohen's κ, rows with a snapshot context.
- `collection_window` — first/last `created_utc` of the corpus and of the
  exported rows. Thesis §1.4 scopes "at least three months"; the card makes
  the actual span explicit so the limitation is stated with the data.
- `temporal_context_coverage` — under the thesis §3.4 rule (≤5 same-author
  posts within 48 h before the target, from the collected corpus): share of
  exported rows with ≥1, ≥3 and the full 5 history posts. Two thirds of v1
  rows have none; a wider *subreddit* crawl is the only way to raise it —
  per-author history cannot be back-filled because usernames are hashed
  before storage (§3.1), by design. From v2 the corpus is widened to
  2026-06-01 → 2026-11 with the Arctic Shift archive (`--source archive`),
  hashed with the same key, so labeled Aug–Sep rows gain author history from
  the surrounding months without any re-annotation.
- `label_distributions.is_text_only`, `sarcastic_per_label_resolution`.
- From v2: `temporal_context_coverage.by_window` repeats the coverage for
  48 h, 7 d, 30 d and unbounded history (the top-level keys stay the 48 h
  thesis rule). `label_sets` compares `labels.sarcastic` with
  `labels.sarcastic_majority`. `counts.phatic_flagged_rows` counts
  `flags.phatic`. `corpus_dump_scope` (see §1).
- From the 2026-11-25 re-exports (v3, v4) and v5: `flags.gold_queue` is true
  on every post in the 300-item gold queue, labeled or not, and
  `counts.gold_queue_rows` counts them. Hold all of them out of training and
  validation. `human_gold` is set only where Gio's label exists (all 300 since
  2026-11-25). The parquet has the same flag as `flag_gold_queue`.
  `gold_vs_ensemble_cohen_kappa.n_excluded_votes_seen` counts the gold items
  left out of the κ.

## 7. Recommended evaluation protocol

- Stratified 5-fold cross-validation, stratifying jointly on
  `labels.sarcastic` × `labels.language` (per the thesis).
- **Group folds by `submission_fullname`** so no thread is split across folds
  — thread-mates share conversational context and would leak.
- Keep `sampling_strategy = "keyword_oversampled"` rows out of any fold or
  metric that claims to reflect the natural label distribution; report their
  contribution separately (the dataset card breaks distributions down by
  strategy).
- Class weighting: inverse-frequency on the sarcasm label (expected minority
  ~5–15% under natural sampling; check `label_distributions` in the card).
- Optional sample weighting: down-weight `resolved_by = "adjudicator"` rows
  or `sarcasm_votes = "2-1"`-escalated rows in sensitivity analyses.

## 8. Known limitations

1. Labels come from an LLM ensemble, not a human committee; the gold-subset
   Cohen's kappa is the human-alignment evidence. Report it alongside results.
2. Self-reported LLM confidence is weakly calibrated; use `sarcasm_votes` /
   `resolved_by` as the reliability signal.
3. fastText LID is weak on very short informal text; the ensemble language
   label is primary, `aux.lid` is a cross-check.
4. Three Filipino subreddits only; findings may not transfer to other
   platforms/communities.
5. Deleted/removed content, link-only posts and (from v2) `phatic` items —
   short happy-birthday / thanks / congrats / greeting text with nothing else
   in it — were excluded at candidate selection (`dataset_card.json` →
   `counts.candidates` lists every exclusion reason and count;
   `counts.skipped_ineligible` counts annotated rows a later filter removed).
   The rule excludes only items that were never labeled: an already-labeled
   item that matches it keeps its labels and ships with `flags.phatic = true`
   (leische U9; 120 rows in v2, none labeled sarcastic).
6. Sarcasm class imbalance is expected; do not rebalance the test folds.
7. Mixed collection sources (from v2): the Aug–Sep 2026 core was scraped live
   from Reddit (Shreddit), the rest of 2026-06-01 → 2026-11 comes from the
   Arctic Shift archive. Archive `score` / `num_comments` are snapshots from
   when the archive ingested the item (often minutes after posting), so do
   not use `score` as a feature across sources. A row's source is recorded in
   its collection run manifest (`collection_run_id` → `source_type`).
   Archive comments are collected for at least 3 days after each post
   (`comment_horizon_days`). Later replies to archive-sourced posts may be
   missing, so a thread's late tail is thinner than in live-scraped ones.

## 9. Re-running / extending

All commands are resumable and idempotent (`uyam annotate status` shows
progress):

```
uyam scrub-authors                          # once: strip legacy plaintext usernames
uyam collect --source shreddit --oversample-only   # keyword_oversampled threads
uyam collect --source archive --since 2026-06-01 --until 2026-11-10   # historical backfill
uyam annotate pipeline                      # everything below, to pipeline.target_items
uyam annotate gold-sample                   # (pipeline draws it) then label in the Streamlit tab
uyam annotate aggregate && uyam annotate export --version vN

# pass by pass, if you prefer:
uyam annotate index && uyam annotate select && uyam annotate lid
uyam annotate sentiment --target 0          # local GPU, BEFORE Ollama passes
uyam annotate run --annotator gemma3 --target 0        # remote box (parallel with below)
uyam annotate run --annotator sealion --annotator qwen3 --target 0   # local, least-done first
uyam annotate aggregate
uyam annotate adjudicate                    # remote box
uyam annotate aggregate
```

## 10. Handoff status (uyam, 2026-09-08)

Response to `UYAM_HANDOFF.md` (written by leische against the Streamlit CSV
downloads, not against `dataset-*.jsonl`):

| item | status |
|---|---|
| H1 gold subset + κ | Pipeline draws a 300-item gold sample weighted ×2 on split votes; Gio labels it in the Annotation Review tab; `aggregate` + `export` then fill `human_gold` and the card's `gold_vs_ensemble_cohen_kappa`. Not automatable. |
| H2 context snapshot | Was already in the JSONL export; now stamped `context.source = "annotator_snapshot"` with `depth` / `is_submitter` / `created_utc` per entry. |
| H3 sealion "failures" | Not failures: zero sealion failure records. Those rows were simply not yet annotated by sealion (least-covered model). `annotate pipeline` runs it first to the shared target. |
| H4 adjudication | Runs inside `annotate pipeline`; rows it decides carry `resolved_by = "adjudicator"`. `reliability.per_label` added for per-label resolution. |
| H5 cues | Always in the JSONL export (`labels.cues`, per-annotator `cues`). |
| H6 LID | Always in the JSONL export (`aux.lid`); `auto_label` alias added, plus `lid_vs_human_gold_language` in the card. |
| H7 plaintext authors | Fixed at the source (no `author` field on records); `uyam scrub-authors` rewrites legacy files; the browser shows hashes. |
| H8 collection window | Cannot be fixed by code: `/new` reaches only days back and per-author back-fill is impossible with hashed identifiers. Card now reports `collection_window` + `temporal_context_coverage`; the thesis must state the actual span. |
| H9 oversampling | Comments inherit `sampling_strategy`; `uyam collect --oversample-only` / sidebar checkbox runs the keyword searches on their own (before, they only ran after an un-stopped natural pass). |
| H10 image-only posts | Already excluded at candidate selection (`link_post`, 0 in the annotated set); `is_text_only` flag added to every row. |
| H11 export identity | Always in `dataset_card.json` (`dataset_version`, `prompt_version`, `uyam_commit`, `created_at`). |
| H12 per-annotator confidence | Always in the JSONL export (`reliability.annotators[].confidence`). |

New scraped data only requires re-running from `index`; existing annotations
are keyed by `(reddit_fullname, model, prompt_version)` and are never redone.
Changing the prompt requires bumping `PROMPT_VERSION` (prompts.py +
annotation.yaml), which re-annotates everything under the new version.
