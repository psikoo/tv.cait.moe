#!/bin/bash

echo "> tv"
git pull
chmod +x ./build.sh
npm install
npm run build