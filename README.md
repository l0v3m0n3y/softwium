# softwium
api for site softwium.com site that enables developers to effortlessly obtain fake JSON data
# Example
```nim
import asyncdispatch, softwium, json, strutils
let data = waitFor get_books(10)
echo data
```

# Launch (your script)
```
nim c -d:ssl -r  your_app.nim
```
