## NodeJs TypeScript projekt készítse Express.js és OpenAPI Swaggerrel

`node -v` -> legalább 22 feletti, legjobb 24+ lenne


1. lépés:
`npm init `
 - entry point: src/index.ts
 - type: module 

`npm i express`
`npm i mysql2` -> mysql2! A PPT-n sima mysql szerepel, ami már elavult és nem működik friss adatbázis verziókkal. (mysql8 és async hiánya)
`npm i --save-dev @types/express`
`npm i swagger-ui-express`
`npm i --save-dev @types/swagger-ui-express`

**FONTOS**: Node 23.6 felett, (2024 oct update) nem kell külön tsx modult telepíteni, az eredeti nodejs beépítetten támogatja a typescriptet.

Futtatás: `node .`

`.` -> az entry pointon lép be az app

A type-ok a index.d.ts (Declaration) fájlban vannak, a node és a vs code automatikusan felismeri. (nem szabad itt import/exportot használni, kévive ha nem globális type-ként akarjuk használni)
