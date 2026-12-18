# tech-flashcards

Study notes on technical topics, written as Markdown and turned into flashcards.
Each folder is a **deck**, and each `.md` file in it covers one topic. Every leaf heading in a note becomes one flashcard.

Current decks:

- `kubernetes/`: Kubernetes, one file per big topic (architecture, objects and API, pods, …)

Other contents:

- `lessons/`: hands-on HTML lessons that go with the notes (open them in a browser)
- `lab/`: manifests and config for the exercises, including a local
  [kind](https://kind.sigs.k8s.io/) cluster (`lab/kind-cluster.yaml`)
- `flashcards/`: generated cards. Don't edit by hand.

## Writing notes

```markdown
# Node

## Definition

A machine that runs a kubelet and a container runtime...

#some-tag #another-tag
```

- Each heading with no sub-headings becomes a card. Its title is the full heading path,
  e.g. `Node: Definition`.
- Cards are tagged automatically with the deck name and the file name (`kubernetes`, `architecture`).
  Extra tags can go on the last lines of a section, as `#tag` words. They apply to that
  section and its sub-sections.
- Headings must be unique across a deck. Cards with the same heading path overwrite each other.

## Updating the flashcards

After editing the notes, regenerate the cards:

```sh
nix develop          # provides python3 (plus kind and kubectl for the lessons)
./gen-flashcards.sh
```

The script deletes `flashcards/<deck>/` and rebuilds it from `<deck>/*.md` using
`split_markdown.py`. To add a new deck, create the folder and add its name to the
`decks` list in `gen-flashcards.sh`.
