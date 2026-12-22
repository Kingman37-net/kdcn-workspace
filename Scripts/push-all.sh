# !/bin/bash
BASE="$HOME/KDCN37K"
find " $BASE" -type d -name ".git" | while read gitdir; do   repo=$(dirname "$gitdir")
  echo ""
  echo "=== $repo ==="
  cd " $repo" || continue   branch=$(git branch --show-current)
  echo "Branch: $branch"
  for remote in $(git remote); do
    echo "Pushing to $remote..."
    git push "$remote" "$branch" || echo "FAILED: $remote in $repo"
  done
done
echo ""
echo "Done bro."
