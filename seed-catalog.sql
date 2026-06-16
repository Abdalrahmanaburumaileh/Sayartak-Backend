-- ============================================================
-- Sayartak - Car catalog seed data
-- Populates car_makes and car_models from data/cars.js + data/carImages.js
-- Run after schema.sql: psql -d <your_db> -f seed-catalog.sql
-- Safe to re-run (uses ON CONFLICT DO NOTHING)
-- ============================================================

-- Car Makes
INSERT INTO car_makes (name, logo_url) VALUES
  ('Toyota',   'https://global.toyota/pages/global_toyota/mobility/toyota-brand/emblem_001.jpg'),
  ('BMW',      'https://media1.europe-moto.com/26464-large_default/bmw-emblem.jpg'),
  ('Honda',    'https://i.pinimg.com/736x/da/9c/a5/da9ca5610b6a94b59294e9cc37657cb1.jpg'),
  ('Mercedes', 'https://www.aljoumhouria.com/glide/News/archive/132/131031_mercedesss.jpg'),
  ('Tesla',    'https://i.pinimg.com/736x/43/e9/69/43e969979dfd8ae4b364f517571aee58.jpg'),
  ('Audi',     'https://uploads.audi-mediacenter.com/system/production/media/116125/images/74022a65b478f7b3a8e0bf8ba70994f66fde5dd7/A231415_web_2880.jpg?1698528985'),
  ('Ford',     'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ7YkT9ZOI0ZYhGqISikbEHdNageXhoJqif3YSenzvKyQ&s=10'),
  ('Porsche',  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSQq7M4asBbURdKi5OA5FIeRhJRU_CkotuzGlYTPokghblW-qGOKM4LiJU&s=10')
ON CONFLICT (name) DO NOTHING;

-- ---- Toyota ----
INSERT INTO car_models (make_id, name, fuel, tag, image_url)
SELECT id, 'Camry',      'gas',      'SEDAN', 'https://www.pngitem.com/pimgs/m/9-99963_toyota-camry-src-https-toyota-camry-hybrid-se.png'
FROM car_makes WHERE name = 'Toyota' ON CONFLICT (make_id, name) DO NOTHING;

INSERT INTO car_models (make_id, name, fuel, tag, image_url)
SELECT id, 'RAV4',       'gas',      'SUV',   'https://masafatrental.com/wp-content/uploads/2023/11/toyota-rav4-gr-sport.jpg'
FROM car_makes WHERE name = 'Toyota' ON CONFLICT (make_id, name) DO NOTHING;

INSERT INTO car_models (make_id, name, fuel, tag, image_url)
SELECT id, 'RAV4 Hybrid','hybrid',   'SUV',   'https://masafatrental.com/wp-content/uploads/2023/11/toyota-rav4-gr-sport.jpg'
FROM car_makes WHERE name = 'Toyota' ON CONFLICT (make_id, name) DO NOTHING;

INSERT INTO car_models (make_id, name, fuel, tag, image_url)
SELECT id, 'Prius',      'hybrid',   'SEDAN', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSj9uZQmrikxcj4SCf5h6x9bmnlvtxjpxfuvbegE7Tdpg&s=10'
FROM car_makes WHERE name = 'Toyota' ON CONFLICT (make_id, name) DO NOTHING;

INSERT INTO car_models (make_id, name, fuel, tag, image_url)
SELECT id, 'bZ4X',       'electric', 'SUV',   'https://di-sitebuilder-assets.dealerinspire.com/Toyota/MLP/bZ4X/2025/trim-xle.png'
FROM car_makes WHERE name = 'Toyota' ON CONFLICT (make_id, name) DO NOTHING;

-- ---- BMW ----
INSERT INTO car_models (make_id, name, fuel, tag, image_url)
SELECT id, '320i',  'gas',      'SEDAN', 'https://i0.wp.com/practicalmotoring.com.au/wp-content/uploads/2014/01/image103500_b.jpg?fit=768%2C582&ssl=1'
FROM car_makes WHERE name = 'BMW' ON CONFLICT (make_id, name) DO NOTHING;

INSERT INTO car_models (make_id, name, fuel, tag, image_url)
SELECT id, 'X5',    'gas',      'SUV',   'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSlBbg8UsD34dwXJzF3hVz21Bw7bOkR0bB7kDZUReAhMw&s=10'
FROM car_makes WHERE name = 'BMW' ON CONFLICT (make_id, name) DO NOTHING;

INSERT INTO car_models (make_id, name, fuel, tag, image_url)
SELECT id, '330e',  'hybrid',   'SEDAN', 'https://cdn.motor1.com/images/mgl/AEvg9/s1/2020-bmw-330e.jpg'
FROM car_makes WHERE name = 'BMW' ON CONFLICT (make_id, name) DO NOTHING;

INSERT INTO car_models (make_id, name, fuel, tag, image_url)
SELECT id, 'i4',    'electric', 'SEDAN', 'https://ev-database.org/img/auto/BMW_i4_2024/BMW_i4_2024-01@2x.jpg'
FROM car_makes WHERE name = 'BMW' ON CONFLICT (make_id, name) DO NOTHING;

INSERT INTO car_models (make_id, name, fuel, tag, image_url)
SELECT id, 'iX',    'electric', 'SUV',   'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRET0gtwAMdSsu-VT6bd1RGxk3OdPJ0QFqSWmA6_OVkwrHDGArEfC7_PZw7&s=10'
FROM car_makes WHERE name = 'BMW' ON CONFLICT (make_id, name) DO NOTHING;

-- ---- Honda ----
INSERT INTO car_models (make_id, name, fuel, tag, image_url)
SELECT id, 'Civic',         'gas',      'SEDAN', 'https://media.ed.edmunds-media.com/honda/civic/2026/oem/2026_honda_civic_sedan_si_fq_oem_1_1600.jpg'
FROM car_makes WHERE name = 'Honda' ON CONFLICT (make_id, name) DO NOTHING;

INSERT INTO car_models (make_id, name, fuel, tag, image_url)
SELECT id, 'CR-V',          'gas',      'SUV',   'https://automobiles.honda.com/-/media/Honda-Automobiles/Vehicles/2026/CR-V/Hybrid/OP-Promo-Banner/2026-honda-crv-trailsport-hybrid-radiant-red-metallic-S.jpg?sc_lang=en'
FROM car_makes WHERE name = 'Honda' ON CONFLICT (make_id, name) DO NOTHING;

INSERT INTO car_models (make_id, name, fuel, tag, image_url)
SELECT id, 'Accord Hybrid', 'hybrid',   'SEDAN', 'https://automobiles.honda.com/-/media/Honda-Automobiles/Vehicles/2026/accord-sedan/Car-and-Diver-10Best-Cars-award-banner/2026-honda-accord-sport-hybrid-platinum-white-pearl-S.jpg?sc_lang=en'
FROM car_makes WHERE name = 'Honda' ON CONFLICT (make_id, name) DO NOTHING;

INSERT INTO car_models (make_id, name, fuel, tag, image_url)
SELECT id, 'Prologue',      'electric', 'SUV',   'https://hips.hearstapps.com/hmg-prod/images/2025-honda-prologue-3-672e5d587096e.jpg?crop=0.574xw:0.479xh;0.196xw,0.355xh&resize=1200:*'
FROM car_makes WHERE name = 'Honda' ON CONFLICT (make_id, name) DO NOTHING;

-- ---- Mercedes ----
INSERT INTO car_models (make_id, name, fuel, tag, image_url)
SELECT id, 'C200',  'gas',      'SEDAN',  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSWTJxU8ddKr2n2KGBw8x60L_0r04V0mMC8vpazSb3edsEGJi1vn9ftraw5&s=10'
FROM car_makes WHERE name = 'Mercedes' ON CONFLICT (make_id, name) DO NOTHING;

INSERT INTO car_models (make_id, name, fuel, tag, image_url)
SELECT id, 'E300',  'gas',      'SEDAN',  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR_i5oaEzBgLP4fZfgV4t_q-vzuDbeu_ljGZSBZRSLqmXTZU5b4FSWwCv5z&s=10'
FROM car_makes WHERE name = 'Mercedes' ON CONFLICT (make_id, name) DO NOTHING;

INSERT INTO car_models (make_id, name, fuel, tag, image_url)
SELECT id, 'C300e', 'hybrid',   'SEDAN',  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSStCI8NlZ9Cu1P8lSujsDqs0a561wr0QQTPkv72kDnKxGQPxwhpM0ONNOX&s=10'
FROM car_makes WHERE name = 'Mercedes' ON CONFLICT (make_id, name) DO NOTHING;

INSERT INTO car_models (make_id, name, fuel, tag, image_url)
SELECT id, 'EQS',   'electric', 'LUXURY', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSOccCNOZwZ2nResil97nYQSHNtX6YsKAHmHyTkUOcYkS5aeTaXNMeEDJcC&s=10'
FROM car_makes WHERE name = 'Mercedes' ON CONFLICT (make_id, name) DO NOTHING;

-- ---- Tesla ----
INSERT INTO car_models (make_id, name, fuel, tag, image_url)
SELECT id, 'Model 3', 'electric', 'SEDAN',  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQnJqYqko4j28W_bbqc18ndXddEUfUsI77GDslQy69txncTunFB55LFYGZk&s=10'
FROM car_makes WHERE name = 'Tesla' ON CONFLICT (make_id, name) DO NOTHING;

INSERT INTO car_models (make_id, name, fuel, tag, image_url)
SELECT id, 'Model Y', 'electric', 'SUV',    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQHyNvGZ8cs9seYAiEoT4cSdsdQI7K4pci3nzlIXChmEQ&s=10'
FROM car_makes WHERE name = 'Tesla' ON CONFLICT (make_id, name) DO NOTHING;

INSERT INTO car_models (make_id, name, fuel, tag, image_url)
SELECT id, 'Model S', 'electric', 'LUXURY', 'https://upload.wikimedia.org/wikipedia/commons/9/9e/Tesla_Model_S_%28Facelift_ab_04-2016%29_%28cropped%29.jpg'
FROM car_makes WHERE name = 'Tesla' ON CONFLICT (make_id, name) DO NOTHING;

-- ---- Audi ----
INSERT INTO car_models (make_id, name, fuel, tag, image_url)
SELECT id, 'A4',        'gas',      'SEDAN',  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTd9ptSvQIFPi-bg39Ef0mvXk09yq3QmF5k1YGvPLmkLfRyihhC4W1kI0pS&s=10'
FROM car_makes WHERE name = 'Audi' ON CONFLICT (make_id, name) DO NOTHING;

INSERT INTO car_models (make_id, name, fuel, tag, image_url)
SELECT id, 'Q5',        'gas',      'SUV',    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRX9fU8XCYoil9DCpuNk2drJcaXRiGIXOICfWUeNW0aTs14Xq2QHvxfMYTw&s=10'
FROM car_makes WHERE name = 'Audi' ON CONFLICT (make_id, name) DO NOTHING;

INSERT INTO car_models (make_id, name, fuel, tag, image_url)
SELECT id, 'A3 e-tron', 'hybrid',   'SEDAN',  'https://hips.hearstapps.com/hmg-prod/amv-prod-cad-assets/wp-content/uploads/2016/09/news-2017-audi-a3-e-tron.jpeg?crop=0.877xw:0.804xh;0.0641xw,0.196xh&resize=2048:*'
FROM car_makes WHERE name = 'Audi' ON CONFLICT (make_id, name) DO NOTHING;

INSERT INTO car_models (make_id, name, fuel, tag, image_url)
SELECT id, 'e-tron GT', 'electric', 'LUXURY', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTtyMbqMGlnnihAPUQNNJSfukMij6QFtfPuY-P8FRY7f7c35FH72gVV-4o&s=10'
FROM car_makes WHERE name = 'Audi' ON CONFLICT (make_id, name) DO NOTHING;

-- ---- Ford ----
INSERT INTO car_models (make_id, name, fuel, tag, image_url)
SELECT id, 'Mustang',        'gas',      'COUPE', 'https://cdn.motor1.com/images/mgl/LRAQQ/s1/2019-ford-mustang-shelby-gt350.jpg'
FROM car_makes WHERE name = 'Ford' ON CONFLICT (make_id, name) DO NOTHING;

INSERT INTO car_models (make_id, name, fuel, tag, image_url)
SELECT id, 'F-150',          'gas',      'SUV',   'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTiCZSYXBQy7gef0yijCHjYsFSbwlg5OSa6CMgmk3QpWKGelfFKrO8Dnrs&s=10'
FROM car_makes WHERE name = 'Ford' ON CONFLICT (make_id, name) DO NOTHING;

INSERT INTO car_models (make_id, name, fuel, tag, image_url)
SELECT id, 'Escape Hybrid',  'hybrid',   'SUV',   'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSJjdjhUXIBQ6vX1kpW8klE0NAqjRthZSa30zBG759YWo9WgUBexxD6auk&s=10'
FROM car_makes WHERE name = 'Ford' ON CONFLICT (make_id, name) DO NOTHING;

INSERT INTO car_models (make_id, name, fuel, tag, image_url)
SELECT id, 'Mustang Mach-E', 'electric', 'SUV',   'https://di-uploads-pod41.dealerinspire.com/sunriseford/uploads/2022/12/2023-Ford-Mustang-Mach-E.jpg'
FROM car_makes WHERE name = 'Ford' ON CONFLICT (make_id, name) DO NOTHING;

-- ---- Porsche ----
INSERT INTO car_models (make_id, name, fuel, tag, image_url)
SELECT id, '911 Carrera',      'gas',      'COUPE',  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQxmupsq_Pfj270y942juDRKrhtR4LFl0d4Tq9kyW0nDMbNCjk4ObP3BVQF&s=10'
FROM car_makes WHERE name = 'Porsche' ON CONFLICT (make_id, name) DO NOTHING;

INSERT INTO car_models (make_id, name, fuel, tag, image_url)
SELECT id, 'Cayenne',          'gas',      'SUV',    'https://a.storyblok.com/f/322327/2586x1449/d7faab91f0/cayenne.jpg/m/865x486/smart/filters:format(webp)?dpl=dpl_J7XM5Cgq1Np2MdLodWBANrgVuugw'
FROM car_makes WHERE name = 'Porsche' ON CONFLICT (make_id, name) DO NOTHING;

INSERT INTO car_models (make_id, name, fuel, tag, image_url)
SELECT id, 'Panamera Hybrid',  'hybrid',   'SEDAN',  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQE_vIhlFc9u-BlgAobHmOQ02NnI-fQKk0hUbMChIdXI_TMLdYdCCYsna41&s=10'
FROM car_makes WHERE name = 'Porsche' ON CONFLICT (make_id, name) DO NOTHING;

INSERT INTO car_models (make_id, name, fuel, tag, image_url)
SELECT id, 'Taycan',           'electric', 'LUXURY', 'https://cdn.motor1.com/images/mgl/kJWEN/s1/2020-porsche-taycan.jpg'
FROM car_makes WHERE name = 'Porsche' ON CONFLICT (make_id, name) DO NOTHING;
