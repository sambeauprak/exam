CREATE DATABASE IF NOT EXISTS laplateforme_exam CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE laplateforme_exam;

DROP TABLE IF EXISTS students;

CREATE TABLE students (
    id INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(255) NOT NULL UNIQUE,
    name VARCHAR(255) NOT NULL
);

INSERT INTO
    students (email, name)
VALUES (
        'samy.akam-akam@laplateforme.io',
        'Samy Akam Akam'
    ),
    (
        'julien.alaria@laplateforme.io',
        'Julien Alaria'
    ),
    (
        'akila.atmani@laplateforme.io',
        'Akila Atmani'
    ),
    (
        'alexandre.bapeck@laplateforme.io',
        'Alexandre Bapeck'
    ),
    (
        'syrine.ben-hassine@laplateforme.io',
        'Syrine Ben Hassine'
    ),
    (
        'mina.boussamgane@laplateforme.io',
        'Mina Boussamgane'
    ),
    (
        'salim.boussekine@laplateforme.io',
        'Salim Boussekine'
    ),
    (
        'joao.silva-coutinho@laplateforme.io',
        'Joao Coutinho Silva'
    ),
    (
        'celine.devaux@laplateforme.io',
        'Celine Devaux'
    ),
    (
        'polina.dubova@laplateforme.io',
        'Polina Dubova'
    ),
    (
        'adam.el-kamch@laplateforme.io',
        'Adam El Kamch'
    ),
    (
        'ilane.elezam@laplateforme.io',
        'Ilane Elezam'
    ),
    (
        'hugo.faure@laplateforme.io',
        'Hugo Faure'
    ),
    (
        'melodie.gramlich@laplateforme.io',
        'Melodie Gramlich'
    ),
    (
        'rayan.haj-mohamed@laplateforme.io',
        'Rayan Haj Mohamed'
    ),
    (
        'chahinez.hatem@laplateforme.io',
        'Chahinez Hatem'
    ),
    (
        'mohamed-amine.kouki@laplateforme.io',
        'Mohamed-Amine Kouki'
    ),
    (
        'marco-antonio.pinna@laplateforme.io',
        'Marco Antonio Pinna'
    ),
    (
        'khouloud.kechiche-rais@laplateforme.io',
        'Khouloud Kechiche Rais'
    ),
    (
        'ilmira.raux@laplateforme.io',
        'Ilmira Raux'
    ),
    (
        'vladimir.rodzaevskiy@laplateforme.io',
        'Vladimir Rodzaeskiy'
    ),
    (
        'jorge.santos@laplateforme.io',
        'Jorge Santos'
    ),
    (
        'karim.sebih@laplateforme.io',
        'Karim Sebih'
    ),
    (
        'imen.touati@laplateforme.io',
        'Imen Touati'
    ),
    (
        'dylan.troude@laplateforme.io',
        'Dylan Troude'
    );