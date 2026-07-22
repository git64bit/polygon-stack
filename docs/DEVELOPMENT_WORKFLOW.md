# Development workflow

1. Discuss and accept one bounded change.
2. Implement only that batch.
3. Deliver new and changed files in a delta ZIP.
4. The user uploads complete files through GitHub and tests in OpenSCAD.
5. The user pushes and provides the commit SHA.
6. Reconcile against that SHA before continuing.

The user is not required to edit source files. Deletions, when required, are supplied in a separate deletion list.
