#!/bin/bash

# Project name
PROJECT_NAME=$1

if [ -z "$PROJECT_NAME" ]; then
  PROJECT_NAME="my-app"
fi

echo "Creating project: $PROJECT_NAME"

# Root
mkdir -p $PROJECT_NAME
cd $PROJECT_NAME

# Folders
mkdir -p src/js
mkdir -p src/scss/base
mkdir -p src/scss/layout
mkdir -p src/scss/components
mkdir -p src/scss/pages
mkdir -p src/assets/images
mkdir -p src/assets/icons
mkdir -p dist/css
mkdir -p dist/js

# Files
touch index.html
touch src/js/app.js
touch src/scss/main.scss

touch src/scss/base/_reset.scss
touch src/scss/base/_variables.scss
touch src/scss/base/_typography.scss

touch src/scss/layout/_header.scss
touch src/scss/components/_button.scss
touch src/scss/pages/_home.scss

touch .prettierrc
touch .prettierignore
touch .stylelintrc.json
touch .stylelintignore
touch .gitignore
touch README.md

# Basic index.html
cat > index.html <<EOL
<!DOCTYPE html>
<html>
<head>
  <title>$PROJECT_NAME</title>
  <link rel="stylesheet" href="dist/css/main.css">
</head>
<body>
  <h1>$PROJECT_NAME</h1>
  <script src="dist/js/app.js"></script>
</body>
</html>
EOL

echo "✅ Project created!"