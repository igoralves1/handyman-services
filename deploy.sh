#!/bin/bash

# Build the project
npm run build

# Navigate into the build output directory
cd dist

# Initialize a new Git repository
git init
git add -A
git commit -m 'Deploy to GitHub Pages'

# Push to the gh-pages branch
git push -f git@github.com:igoralves1/handyman-services.git master:gh-pages

cd -