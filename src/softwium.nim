import asyncdispatch, httpclient, json, strutils, uri

const api = "https://softwium.com/api"
var headers = newHttpHeaders({
    "Connection": "keep-alive",
    "User-Agent": "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36",
    "Host": "softwium.com",
    "Accept": "application/json",
    "Content-Type": "application/json"
})

# Books API
proc get_books*(limit: int = 0): Future[JsonNode] {.async.} =
  let client = newAsyncHttpClient()
  client.headers = headers
  try:
    var url = api & "/books"
    if limit > 0:
      url &= "?limit=" & $limit
    let response = await client.get(url)
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()

proc get_book*(id: int): Future[JsonNode] {.async.} =
  let client = newAsyncHttpClient()
  client.headers = headers
  try:
    let response = await client.get(api & "/books/" & $id)
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()

proc create_book*(data: JsonNode): Future[JsonNode] {.async.} =
  let client = newAsyncHttpClient()
  client.headers = headers
  try:
    let response = await client.post(api & "/books", $data)
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()

proc update_book*(id: int, data: JsonNode): Future[JsonNode] {.async.} =
  let client = newAsyncHttpClient()
  client.headers = headers
  try:
    let response = await client.put(api & "/books/" & $id, $data)
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()

proc patch_book*(id: int, data: JsonNode): Future[JsonNode] {.async.} =
  let client = newAsyncHttpClient()
  client.headers = headers
  try:
    let response = await client.patch(api & "/books/" & $id, $data)
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()

proc delete_book*(id: int): Future[JsonNode] {.async.} =
  let client = newAsyncHttpClient()
  client.headers = headers
  try:
    let response = await client.delete(api & "/books/" & $id)
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()

# Currencies API
proc get_currencies*(limit: int = 0): Future[JsonNode] {.async.} =
  let client = newAsyncHttpClient()
  client.headers = headers
  try:
    var url = api & "/currencies"
    if limit > 0:
      url &= "?limit=" & $limit
    let response = await client.get(url)
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()

proc get_currency*(id: int): Future[JsonNode] {.async.} =
  let client = newAsyncHttpClient()
  client.headers = headers
  try:
    let response = await client.get(api & "/currencies/" & $id)
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()

# Peoples API
proc get_peoples*(limit: int = 0): Future[JsonNode] {.async.} =
  let client = newAsyncHttpClient()
  client.headers = headers
  try:
    var url = api & "/peoples"
    if limit > 0:
      url &= "?limit=" & $limit
    let response = await client.get(url)
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()

proc get_person*(id: int): Future[JsonNode] {.async.} =
  let client = newAsyncHttpClient()
  client.headers = headers
  try:
    let response = await client.get(api & "/peoples/" & $id)
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()

# Pokemons API
proc get_pokemons*(limit: int = 0): Future[JsonNode] {.async.} =
  let client = newAsyncHttpClient()
  client.headers = headers
  try:
    var url = api & "/pokemons"
    if limit > 0:
      url &= "?limit=" & $limit
    let response = await client.get(url)
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()

proc get_pokemon*(id: int): Future[JsonNode] {.async.} =
  let client = newAsyncHttpClient()
  client.headers = headers
  try:
    let response = await client.get(api & "/pokemons/" & $id)
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()
