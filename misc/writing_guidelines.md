# Scientific Writing Guidelines

These guidelines promote clear, concise, publication-ready academic prose and diff-friendly LaTeX source.

## General principles

* Keep **one sentence per line** in TeX files for easy reorganization and clean diffs without line-wrapping noise.
* Draft the requested passage in the order that suits the project. As sections come together, check that the introduction motivates the work.
* Favor understatement over overstatement. Overstating an advance rarely helps and can alienate reviewers who value prior methods; substantial advances speak for themselves.
* Spellcheck and read every word of the final version aloud before submitting.
* **Revise hierarchically**: first at the section level, then paragraph, then sentence, then word. Reversing this order wastes effort on prose that may be cut or moved.
* Keep readers engaged by avoiding unnecessary confusion, repetition, and filler.
* Do not make major changes to paper structure or notation without discussing them with co-authors first.

## Document structure

* **Abstract**: follow *problem → gap → approach → headline result → implication*, with one result per sentence rather than compounds that stack several results.
* **Introduction**: follow the layout expected by the target journal. Introduce every object before any paragraph about it, including prior-work paragraphs. Open the new material with "In this paper" (with no prior-work paragraph following it), and use the final paragraph to summarize the main results followed by the paper roadmap.
* **Methods**: open each methods section by stating the form of the data and what is desired from it, then build the method progressively from that goal.
* Sections should flow logically and clearly motivate each step.

## Paragraphs

* Order every paragraph for scanning: start with a topic sentence that states the claim so that reading only first sentences conveys the entire argument.
* Do not place supporting details before the claim they support. When using an analogy, state the properties of the primary object first, then name what else shares them. If the payoff sits in the last sentence, move it to the first.
* Keep one idea per paragraph, and in almost all cases write at least three sentences.
* When transitioning from a problem to a solution, end the paragraph with an indication of the solution and open the next paragraph with how it develops (for example, "Indeed, ...").

## Sentences and prose editing

Many stylistic weaknesses share one root cause: the main clause goes inert and the real content moves into an appositive, a subordinate clause, or the agent slot of a passive.

* **Plain words, clear actors, connected sentences**: use one term per concept, prefer active voice, and avoid noun clusters longer than three words. Vary sentence length. When one claim leads to the next (contrast, cause, or purpose), join them with a plain connective (*but*, *yet*, *so that*, *because*) instead of leaving choppy short declaratives side by side. Keep causal or conditional links inside one sentence, and keep all hypotheses of a formal statement together.
* **Put the payoff in the main clause**: fronted qualifiers followed by trailing relative or participial clauses (*Under X, Y depends on Z that no W samples*; *…, leaving a contrast of Q*; *…, without fitting a model*) bury the finding at the end. Lead with the actor and make the finding the main verb.
* **Every sentence names its actor**: make the subject a concrete thing under discussion (*we*, *the model*, *the estimator*, *the data*) rather than *This*, *That*, *Such a...*, or *The consequence*. Allow at most one backward-pointing subject per paragraph. Prefer active voice (*X carries almost all of it*, not *almost all of it is carried by X*).
* **Watch inert main verbs** (*is*, *are*, *has*, *offers*, *provides*, *represents*, *constitutes*). Promote the real action to the main verb unless giving a genuine definition.
* **Split compounds that stack unrelated claims** joined by colons, semicolons, dashes, or comma chains with *and*, *so*, *since*, *while*, or *where*. Two related claims joined by one connective are fine; three are not. If more than a third of a passage's sentences have this shape, rewrite the passage instead of patching individual sentences.
* **Split sentences past roughly 40 words**, or past two independent clauses plus a subordinate one.
* **No clefts**: rewrite *it is because X that Y* to *because X, Y*; *what P cannot tell us is Z* to *P cannot tell us Z*; *this is what lets us do Z* to *X lets us do Z*. Apply the same fix to *there is/are ... that*.
* **Avoid nominalizations ("zombie nouns")**: watch for process-as-object phrasing ([nominalizations](http://opinionator.blogs.nytimes.com/2012/07/23/zombie-nouns/?_r=2)). Phrases like "the fact that" usually signal one. Let the primary noun and verb name the primary actor and action.
* **Name the technical relation, not a vague verb**: prefer *estimates*, *predicts*, *assigns*, *defines* over *emits*, *captures*, *encodes*, *leverages*; replace elevated verbs (*posit*, *couples*, *rests on*, *strictly contains*) with plain ones.
* **Use an em-dash (`---`) only when every alternative is less elegant**: default to a separate sentence, parentheses, a colon, or a comma. Turn a dash used for a dramatic reveal into two sentences. A pair around a list or gloss can stay; never use one as the hinge before a conclusion or in a topic sentence.
* **Beware of [comma splices](https://www.grammarly.com/blog/comma-splice/) and run-ons.**
* **No meta-commentary about your own claims**: remove contentless framing such as "The key insight is that...", "It is worth noting that...", "Importantly,", "Note that", "Interestingly", "Of course", "We can see that", and "It is important to note that". State the claim directly.
* **No set-up frames or colon reveals** ("Two kinds of tool exist, and neither...", "The first is... The second is...", "Our model posits no generative process: ..."). State the fact directly.
* **Cut rhetorical flourish** (test each candidate by deleting it; if only momentum is lost, leave it deleted):
  * *Punchy closer*: a short sentence at the end of a passage purely for effect. Fold it into the sentence before.
  * *Announcing topic sentence*: announces that a fact is coming rather than stating it. Delete it and lead with the fact.
  * *Coy or negative-space framing*: naming something by what it is not instead of what it is.
  * *Rhythmic three-item list*: keep only when the items are three distinct facts.
  * *Metaphor verdict*: an elevated judgment in place of the fact. Say what is actually missing or gained.
  * *Negated echo*: "an informed move rather than an uninformed one". Define what *informed* means.
  * *Balanced antithesis*: "X does; Y does not". State the claim that carries the weight and drop the symmetry.
* **Cut escalating tails**: delete coordinate clauses or trailing words that add emphasis without information (*"..., and they are multiplying"*, *"which X cannot offer at all"*). Do not split them into separate sentences; if a tail holds a real fact, fold that fact into the sentence.
* **Plain register**: cut intensifiers (*very*, *nice*, *exactly*, *precisely*, *genuinely*, *crucially*, *a real X*) unless they carry technical weight. Delete any sentence that merely restates an earlier claim; refer back to the claim instead.
* **Preserve meaning when polishing prose.** Keep numbers, datasets, attribution, uncertainty and the scope of each claim intact. Flag suspected factual errors separately.
* **When authorized to revise the science**, check the relevant result or source before changing a claim. Report the change and its supporting evidence. Flag unresolved questions for the authors.
* **Recheck connectives and demonstratives after any rewrite**: after splitting or deleting a sentence, reread the next two sentences and verify that every *however*, *also*, *therefore*, *that gap*, or *such a measurement* still points clearly to preceding text.

## Words and punctuation

* Prefer simple words over fancy ones; cut any word that can be removed without losing meaning or flow.
* Avoid contractions in the paper body.
* Observe the [which vs. that](http://www.chicagomanualofstyle.org/CMS_FAQ/Whichvs.That/Whichvs.That01.html) distinction for restrictive vs. non-restrictive clauses.
* Use scare-quotes sparingly: only to introduce non-standard terminology or flag loaded language, and not after first use.
* Use `` `` `` and `''` (two single quotes) for opening and closing quotation marks in TeX.
* Spellcheck all files, including auxiliary documents such as responses to reviewers.
* Define acronyms once in the abstract (if needed), once in the main text, once in figures, and once in tables.

## Verb tense

Keep tense strategy consistent throughout the manuscript. Two common approaches work well:

### Simple strategy

Use the present tense throughout. This fits methods-development papers cleanly, including the Discussion ("In this paper we develop a new approach...").

### Complex strategy

Following [standard scientific manuscript tense conventions](https://www.unlv.edu/sites/default/files/page_files/27/GradCollege-VerbTenseScientificManuscripts.pdf):

* **Title**: simple present tense when writing a complete sentence summarizing a conclusion (e.g., "Gene X is required for cell differentiation").
* **Abstract and Introduction**:
  * Present tense for widely accepted facts (e.g., "DNA is composed of four nucleotides").
  * Present perfect for prior research with current relevance (e.g., "Studies have shown").
  * Past tense for specific methods in prior studies (e.g., "Smith sampled 96 sites").
  * Present tense for your contribution (e.g., "In this paper, we devise").
* **Methods**: pick one tense and stay consistent—present tense for developing a method ("We define a set *X*"), past tense for completed experiments ("We built 200 trees").
* **Results**: primarily past tense for completed experiments ("We detected no signal"); present tense when referring to the manuscript itself ("Figure 1 shows") or stating definitions.
* **Discussion**: past tense for specific results and methods ("We observed"), present tense for conclusions ("We conclude"), and future tense for proposed future work ("We will investigate").

## Figures

A solid foundation for data visualization is [Fundamentals of Data Visualization](http://serialmentor.com/dataviz/) by Claus O. Wilke. Use SVG as the default format for line art and diagrams.

### Figure captions

Start every figure and table caption with a clear headline summarizing the key finding, followed by supporting details. For example, instead of "Distribution of mutation rates across sites", write "Mutation rates vary dramatically across antibody sites, with CDRs showing 10-fold higher rates than framework regions." This guideline may be relaxed for supplementary figures focused on technical or methodological details.

### Referring to figures

Put figure descriptions in the legend so readers can inspect the figure and description together. In the main text, state the finding directly and cite the figure parenthetically:

> We find that X and Y (Figure 1).

Avoid passive or meta constructions such as "as shown in", "is shown in", "The results are shown in", or "We ran an analysis and the results are in Figure 1." Better still, integrate the parenthetical reference into a topic sentence stating the key finding.

### Figure design

Ensure figure text is large enough to read easily and consistent across figures. Use colorblind-safe palettes such as ColorBrewer. Example matplotlib defaults:

```python
import matplotlib as mpl
import seaborn as sns

mpl.rcParams.update({
    'font.size': 16, 'axes.titlesize': 17, 'axes.labelsize': 16,
    'xtick.labelsize': 13, 'ytick.labelsize': 13,
    'font.family': 'Lato', 'font.weight': 600,
    'axes.labelweight': 600, 'axes.titleweight': 600,
    'figure.autolayout': True})

# Make plot, called `fig`

sns.despine(fig=fig, offset=10, trim=True)
```

## File layout and collaboration

* Always keep one sentence per line in TeX files.
* Keep the main manuscript in `main.tex` and bibliography in `main.bib`; avoid splitting the prose across multiple files with `\input` or `\include`.
* Build with the repository's `Makefile` / `latexmk` setup and ignore generated build artifacts via `.gitignore`.
* Mark collaborator and reviewer comments with author initials (e.g., `%XY`, `%AB`) on the line directly above the text they refer to. Preserve signed comments verbatim, even after addressing them. Tell the author what changed and leave removal to them. Agents use `%CC` for their own notes.

## LaTeX conventions

* Use [amsmath alignment environments](https://www.sharelatex.com/learn/Aligning_equations_with_amsmath#/Splitting_and_aligning_an_equation) rather than `eqnarray`.
* Use `\eqref` to refer to equations (it adds parentheses automatically, so write `\eqref{eq:foo}` rather than `Equation \eqref{eq:foo}`).
* Prefix labels consistently (`eq:...`, `lem:...`, `fig:...`, `tab:...`).
* Avoid referring to section numbers where journals disallow them.
* Keep LaTeX simple so arXiv and journal submissions compile smoothly, with zero undefined references or errors.

## Cover letters

A cover letter should explain to the editor why the paper matters for the journal's readership rather than merely summarizing the abstract. Highlight what differentiates the work from prior studies and why it will interest the field. See Springer's [guide to cover letters](https://www.springer.com/gp/authors-editors/authorandreviewertutorials/submitting-to-a-journal-and-peer-review/cover-letters/10285574) for a traditional structure.

## Responses to reviewers

* The editor should be able to understand the response from the reviews alone without having to re-read the entire revised manuscript.
* Reference or quote the new text for nearly every change, including changes in terminology, definitions, and new results.
* Do not ask questions in the response; when a comment is ambiguous, state and follow your best reading.
* If a reviewer found a passage unclear, other readers likely will too—rewrite it.
* Include citations in responses where helpful.
* Avoid flattering reviewers by default; keep the tone professional and direct.
* Prefer simplifying and deleting to adding.

See [Ten simple rules for writing a response to reviewers](https://journals.plos.org/ploscompbiol/article?id=10.1371/journal.pcbi.1005730) by Bill Noble.

## Checklist for submission

### Initial submission

* Does the LaTeX compile cleanly with no errors or undefined references?
* Is every figure referenced in the text, in order?
* Have you acknowledged everyone who contributed to or discussed the work?

### Final submission

* Have problematic packages or constructs (such as `subfigure` or raw `tikz` where journals restrict them) been eliminated?
* Are all citations up to date (replacing preprints like `arxiv` / `biorxiv` with published versions where available)?
* Have you double-checked grant citations and author contributions?

## Further reading

* [Writing procrastinators, this letter is to you](https://www.nature.com/articles/s41587-025-02584-1)
* [Advice from George Orwell](https://www.mtholyoke.edu/acad/intrel/orwell46.htm):
  * Never use a metaphor, simile, or other figure of speech you are used to seeing in print.
  * Never use a long word where a short one will do.
  * If it is possible to cut a word out, always cut it out.
  * Never use the passive where you can use the active.
  * Never use a foreign phrase, scientific word, or jargon word if an everyday English equivalent exists.
  * Break any of these rules sooner than say anything outright barbarous.
* [Novelist Cormac McCarthy's tips on how to write a great science paper](https://www.nature.com/articles/d41586-019-02918-5)
* [Andrew Gelman's advice on writing research articles](http://andrewgelman.com/2014/01/14/advice-writing-research-articles/):
  * Draft conclusions and key evidence early, then build methods, background, and introduction around them.
  * Discuss alternative explanations, limitations, and where the method is not expected to perform well.
  * Test the draft on a reader unfamiliar with the project: ask what message they took away and what evidence supports it.
  * Do not include words, numbers, tables, or figures you do not expect readers to read.
