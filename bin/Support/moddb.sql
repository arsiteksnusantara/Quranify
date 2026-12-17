PRAGMA foreign_keys = 0;

CREATE TABLE sqlitestudio_temp_table AS SELECT *
                                          FROM tafsir;

DROP TABLE tafsir;

CREATE TABLE tafsir (
    ayah_key       TEXT,
    group_ayah_key TEXT,
    from_ayah      TEXT,
    to_ayah        TEXT,
    ayah_keys      TEXT,
    text           TEXT,
    ayah_keys2     VARCHAR (300),
    translate      TEXT
);

INSERT INTO tafsir (
                       ayah_key,
                       group_ayah_key,
                       from_ayah,
                       to_ayah,
                       ayah_keys,
                       text
                   )
                   SELECT ayah_key,
                          group_ayah_key,
                          from_ayah,
                          to_ayah,
                          ayah_keys,
                          text
                     FROM sqlitestudio_temp_table;

DROP TABLE sqlitestudio_temp_table;

PRAGMA foreign_keys = 1;

update tafsir set ayah_keys2='-'||ayah_keys||'-';
update tafsir set ayah_keys2=replace(ayah_keys2,',','-,-');