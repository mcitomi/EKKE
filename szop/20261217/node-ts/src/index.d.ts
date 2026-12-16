type FilmResponse = {
    filmid: number;
    cime: string;
    mufaja: string;
    tipus: "film" | "sorozat";
    idotartama: number;
    bemutatas_eve: number;
    kep: string;
    megtekintesek_szama?: number;
};

type FilmInput = {
    title: string;
    genre_id: number;
    type: "film" | "sorozat";
    duration_minutes: number;
    release_year: number;
    streaming_release_date: string;
    thumbnail_url: string;
};
