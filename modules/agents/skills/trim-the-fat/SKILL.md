---
name: trim-the-fat
description: Cut a document down to what its reader needs. Removes unneeded content and decorative descriptors, and links to sources instead of restating them.
argument-hint: "[path to document]"
disable-model-invocation: true
---

# Trim the fat

Cut a document down to what its reader needs to act or decide. Keep complete sentences, and do not add information other than links. Shorter is not the goal: cutting something the reader needs is worse than keeping something they do not.

With a path, read the file from disk, even if you wrote it, and edit it in place. Without one, trim the last document in the conversation.

## 1. Identify purpose and reader

Decide what the document must enable and who reads it, from the document and the conversation. If either is unclear, make an assumption and continue.

## 2. Cut content

Cut content that:

- does not serve the purpose, even if accurate
- restates other content in the document (previews, recaps, repeated conclusions)
- explains what the reader already knows
- narrates what was tried rather than what was found, unless a decision depends on it
- covers future work or speculation nobody asked for

Replace content that exists elsewhere (code, docs, issues, specs) with a link and at most one sentence on what the reader will find there. Link only to sources you have confirmed exist. Use relative paths for files in the same repository.

## 3. Cut descriptors

Delete adjectives and adverbs that assert quality, importance, or effort without evidence, such as robust, comprehensive, seamless, key, critical, carefully, and significantly. Keep a modifier only if deleting it changes what the reader knows: it distinguishes one thing from another (the failing test, read-only access) or states a measurable fact (3× faster). Where the document holds the evidence behind a descriptor, state the evidence instead.

Replace adjective forms of verbs with the verb: "preserve behaviour", not "be behaviour-preserving".

Edit prose only. Leave code, commands, and link targets unchanged.

## 4. Check and report

Re-read the result. Confirm nothing under Never cut was lost, and fix references to removed content.

Report the purpose and reader you assumed, then one line per content cut or link replacement, with the reason. Do not list word-level edits. List anything you were unsure about under "Uncertain", and keep it in the document.

## Never cut

- Decisions and their rationale
- Options compared, with trade-offs
- Evidence, links, and citations
- Caveats and risks that change what the reader does
- Commands, paths, identifiers, numbers, and versions
- Anything the user asked to include
