# REPO_URL https://github.com/Atheren009/blackbirde

# Step 1: Create React app using create-react-app
npx --yes create-react-app my-app
cd my-app

# Step 2: Commit the code and create public GitHub repo using GitHub CLI
gh repo create blackbirde --public --source=. --remote=origin --push

# Step 3: Switch branch to update_logo
git checkout -b update_logo

# Step 4 & 5: Replace existing logo and link in src/App.js
# Logo: https://cdn-ikponof.nitrocdn.com/vGqfYAGlOLDkYkJqZhYIYKEsibdbZnkc/assets/images/optimized/rev-f684a87/www.propelleraero.com/wp-content/uploads/2023/05/footer-logo.svg
# Link: https://www.propelleraero.com/dirtmate/

# Step 6: Commit, then push the code
git add .
git commit -m "Update logo and link"
git push -u origin update_logo

# Step 7: Create PR from update_logo to master branch using GitHub CLI
gh pr create --base master --head update_logo --title "Update logo and link" --body "Replaced existing logo and link with Propeller Aero logo and DirtMate URL."

# Step 8: Merge the PR using GitHub CLI
gh pr merge 1 --merge
