version=$(cat src/modinfo.json | grep -zoPi '"version":\s*\K[^\s,]*(?=\s*,)' | sed 's/"//g')

7z a -r "dist/rustrotnadilion-v$version.zip" ./src/*