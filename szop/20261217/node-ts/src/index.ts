import express, {json, type Request, type Response} from "express";
import { createConnection, type Connection, type ResultSetHeader } from "mysql2/promise";
import swaggerUi from "swagger-ui-express";
import { readFileSync } from "node:fs";

const app = express();
app.use(json());

var connection : Connection;

const PORT = 3030;

try {
    connection = await createConnection({
        host: "127.0.0.1",
        port: 3306,
        user: "filmdb_user",
        password: "user_pass",
        database: "filmdb"
    });

    console.log("Sikeres adatbázis csatlakozás");
    
} catch (error) {
    console.log("Adatbázis kapcsolódási hiba", error);
    process.exit(1);
}

const openApiDocument = JSON.parse(readFileSync("./swagger.json", "utf-8"));

app.use("/api-docs", swaggerUi.serve, swaggerUi.setup(openApiDocument));

app.get("/top10", async (req: Request, res: Response) => {
    try {
        const [rows, _] = await connection.query(`
            SELECT 
                f.id AS filmid,
                f.title AS cime,
                g.name AS mufaja,
                f.type AS tipus,
                f.duration_minutes AS idotartama,
                f.release_year AS bemutatas_eve,
                f.thumbnail_url AS kep,
                COUNT(v.id) AS megtekintesek_szama
            FROM films f
            JOIN genres g ON f.genre_id = g.id
            LEFT JOIN views v ON f.id = v.film_id
            GROUP BY f.id
            ORDER BY megtekintesek_szama DESC
            LIMIT 10
        `);

        const films = rows as FilmResponse[];
        res.json(films);

    } catch (err) {
        res.status(500).json({ message: "Hiba a Top 10 lekérdezésekor", error: err });
    }
});

app.get("/films", async (req: Request, res: Response) => {
    try {
        const [rows, _] = await connection.query(`
            SELECT 
                f.id AS filmid,
                f.title AS cime,
                g.name AS mufaja,
                f.type AS tipus,
                f.duration_minutes AS idotartama,
                f.release_year AS bemutatas_eve,
                f.thumbnail_url AS kep
            FROM films f
            JOIN genres g ON f.genre_id = g.id
        `);

        const films = rows as FilmResponse[];
        res.json(films);
        
    } catch (err) {
        res.status(500).json({ message: "Hiba a filmek lekérdezésekor", error: err });
    }
});

app.get("/films/:id", async (req: Request, res: Response) => {
    try {
        const [rows, _] = await connection.query(
            `SELECT 
                f.id AS filmid,
                f.title AS cime,
                g.name AS mufaja,
                f.type AS tipus,
                f.duration_minutes AS idotartama,
                f.release_year AS bemutatas_eve,
                f.thumbnail_url AS kep
            FROM films f
            JOIN genres g ON f.genre_id = g.id
            WHERE f.id = ?`,
            [req.params.id]
        );
        const films = rows as FilmResponse[];

        if (films.length === 0) {
            res.status(404).json({ message: "A film nem található", error: "Not found" });
            return;
        }

        res.json(films[0]);

    } catch (err) {
        res.status(500).json({ message: "Hiba a film lekérdezésekor", error: err });
    }
});


app.post("/films", async (req: Request, res: Response) => {
    const { title, genre_id, type, duration_minutes, release_year, streaming_release_date, thumbnail_url } = req.body as FilmInput;

    if (!title || !genre_id || !type || !duration_minutes || !release_year || !streaming_release_date || !thumbnail_url) {
        res.status(400).json({ message: "Minden mező megadása kötelező!", error: "Bad request" });
        return;
    }

    try {
        const [insertRows, _] = await connection.query(
            `INSERT INTO films (title, genre_id, type, duration_minutes, release_year, streaming_release_date, thumbnail_url)
             VALUES 
             (?, ?, ?, ?, ?, ?, ?)`,
            [title, genre_id, type, duration_minutes, release_year, streaming_release_date, thumbnail_url]
        );

        const result = insertRows as ResultSetHeader;

        const [rows, __] = await connection.query(
            `SELECT 
                f.id AS filmid,
                f.title AS cime,
                g.name AS mufaja,
                f.type AS tipus,
                f.duration_minutes AS idotartama,
                f.release_year AS bemutatas_eve,
                f.thumbnail_url AS kep
            FROM films f
            JOIN genres g ON f.genre_id = g.id
            WHERE f.id = ?`,
            [result.insertId]
        );

        const newFilms = rows as FilmResponse[];

        res.status(201).json(newFilms[0]);

    } catch (err) {
        res.status(500).json({ message: "Hiba a film létrehozásakor", error: err });
    }
});

app.put("/films/:id", async (req: Request, res: Response) => {

    const { title, genre_id, type, duration_minutes, release_year, streaming_release_date, thumbnail_url } = req.body as FilmInput;

    try {
        const [updateRows, _] = await connection.query(
            `UPDATE films 
             SET title = ?, genre_id = ?, type = ?, duration_minutes = ?, release_year = ?, streaming_release_date = ?, thumbnail_url = ?
             WHERE id = ?`,
            [title, genre_id, type, duration_minutes, release_year, streaming_release_date, thumbnail_url, req.params.id]
        );
        const result = updateRows as ResultSetHeader;

        if (result.affectedRows === 0) {
            res.status(404).json({ message: "A film nem található", error: "Not found" });
            return;
        }

        const [rows, __] = await connection.query(
            `SELECT 
                f.id AS filmid,
                f.title AS cime,
                g.name AS mufaja,
                f.type AS tipus,
                f.duration_minutes AS idotartama,
                f.release_year AS bemutatas_eve,
                f.thumbnail_url AS kep
            FROM films f
            JOIN genres g ON f.genre_id = g.id
            WHERE f.id = ?`,
            [req.params.id]
        );

        const updatedFilms = rows as FilmResponse[];
        res.json(updatedFilms[0]);

    } catch (err) {
        res.status(500).json({ message: "Hiba a film módosításakor", error: err });
    }
});


app.delete("/films/:id", async (req: Request, res: Response) => {
    try {
        const [deleteRows, _] = await connection.query(
            `DELETE FROM films WHERE id = ?`,
            [req.params.id]
        );
        const result = deleteRows as ResultSetHeader;

        if (result.affectedRows === 0) {
            res.status(404).json({ message: "A film nem található", error: "Not found" });
            return;
        }
        res.status(200).json({message: "Sikeresen törölve" });

    } catch (err) {
        res.status(500).json({ message: "Hiba a film törlésekor", error: err });
    }
});

app.listen(PORT, () => {
    console.log(`Szerver elindult a ${PORT}-as porton`);
});