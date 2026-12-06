-- VOID_Awards v4. Выполнить целиком в новом подключении к базе VOID_System.
-- Вручённые награды сохраняют прежние ID. Старые награды снимаются с выдачи
-- только после появления всех 41 новых строк.
SET NAMES utf8mb4 COLLATE utf8mb4_unicode_ci;

DROP TEMPORARY TABLE IF EXISTS void_awards_v4_stage;
DROP TEMPORARY TABLE IF EXISTS void_awards_v4_legacy;

CREATE TEMPORARY TABLE void_awards_v4_stage (
  Award INT NOT NULL PRIMARY KEY,
  Award_Name VARCHAR(64) NOT NULL,
  Award_Discription VARCHAR(512) NOT NULL,
  Award_Image VARCHAR(255) NOT NULL UNIQUE,
  Award_Order INT NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO void_awards_v4_stage (Award, Award_Name, Award_Discription, Award_Image, Award_Order)
VALUES
  (401, 'За доблесть', 'Подразделению, которое удержало ключевой рубеж и помогло переломить ход операции.', 'v4/medal_15.png', 10),
  (402, 'За заслуги перед Террой', 'За добровольное продолжение службы и помощь полку в период, когда особенно нужны опытные бойцы.', 'v4/medal_14.png', 20),
  (403, 'Стальная аквила', 'За выполнение задачи в особо опасной операции и возвращение в строй.', 'v4/medal_17.png', 30),
  (404, 'Заслуги перед Верховными лордами', 'Командиру за решение, от которого зависел успех всей кампании полка.', 'v4/medal_19.png', 40),
  (405, 'Орден Орлиного Когтя', 'За победу над превосходящими силами в операции, результат которой подтверждён командованием.', 'v4/medal_20.png', 50),
  (406, 'Рыцарь Медузы', 'Офицеру за успешное руководство полком на протяжении длительной кампании.', 'v4/medal_11.png', 60),
  (407, 'Алый череп', 'За оказание помощи раненым в бою и спасение товарищей.', 'v4/medal_13.png', 70),
  (408, 'Орден «Имперской доблести»', 'За долгую службу в ударных подразделениях и особые заслуги перед полком.', 'v4/medal_16.png', 80),
  (409, 'Медаль Администратума', 'За защиту и эвакуацию гражданского персонала, важных грузов или полковых архивов.', 'v4/medal_18.png', 90),
  (410, 'Орден шторма', 'Бойцу, который был ранен во время крупной кампании и после лечения вернулся в подразделение.', 'v4/medal_12.png', 100),
  (411, 'Золотое крыло', 'За сопровождение и безопасную доставку важного груза через опасный район.', 'v4/medal_21.png', 110),
  (412, 'Крылатый череп', 'За лидерство и координацию группы в момент, когда она осталась без командира.', 'v4/medal_22.png', 120),
  (413, 'Тройной череп', 'Бойцам, которые пережили тяжёлые потери и довели задачу своего подразделения до конца.', 'v4/medal_23.png', 130),
  (414, 'Алый крест', 'За спасение товарищей при обороне позиции и организованном отходе.', 'v4/medal_24.png', 140),
  (415, 'Орден золотого венца', 'За успешное руководство совместной операцией нескольких отрядов.', 'v4/medal_25.png', 150),
  (416, 'Череп легиона', 'За организованный выход подразделения из окружения с сохранением людей и снаряжения.', 'v4/medal_26.png', 160),
  (417, 'Знак трёх рубинов', 'За подтверждённые отличия в трёх отдельных операциях полка.', 'v4/medal_27.png', 170),
  (418, 'Корабельный компас', 'За точную навигацию и успешную проводку группы или рейса через незнакомый район.', 'v4/design_a.png', 180),
  (419, 'Крепостные ворота', 'За защиту и восстановление прохода на укреплённую позицию в ходе операции.', 'v4/design_b.png', 190),
  (420, 'Медицинский знак', 'За организацию полевой помощи, благодаря которой раненые вернулись в подразделения.', 'v4/design_c.png', 200),
  (421, 'Знак кузни', 'За работу мастерской, позволившую восстановить запасы оборудования и подготовить технику полка к следующей операции.', 'v4/design_d.png', 210),
  (422, 'Таран авангарда', 'За прорыв к ключевой точке и удержание её до подхода отделения.', 'v4/as.png', 220),
  (423, 'Порог бастиона', 'За защиту прохода и успешный вывод отделения из тесного укрепления.', 'v4/cs.png', 230),
  (424, 'Завеса прикрытия', 'За прикрытие отхода группы или эвакуации раненых во время ивента.', 'v4/fsp.png', 240),
  (425, 'Стрела фланга', 'За своевременный обход и удержание фланга в решающей фазе операции.', 'v4/asa.png', 250),
  (426, 'Кулак редута', 'За удержание опорной точки до завершения основной задачи группы.', 'v4/has.png', 260),
  (427, 'Щит авангарда', 'За то, что несколько отделений удержали общий рубеж до завершения эвакуации.', 'v4/sh.png', 270),
  (428, 'Дозорное око', 'За первое подтверждённое обнаружение угрозы или безопасного пути, которое помогло группе выполнить задачу.', 'v4/rec.png', 280),
  (429, 'Дальний след', 'За проведение патруля по дальнему маршруту и возвращение группы без потерь.', 'v4/rng.png', 290),
  (430, 'Разорванное звено', 'За выполнение скрытой игровой задачи и возвращение группы после рейда.', 'v4/dvr.png', 300),
  (431, 'Метка дозора', 'За своевременную поддержку отделения по приоритетной цели на дистанции.', 'v4/mks.png', 310),
  (432, 'Холодный объектив', 'За точно выполненную задачу наблюдения и прикрытия группы с дальней позиции.', 'v4/snp.png', 320),
  (433, 'Карта рубежа', 'За разведданные нескольких групп, которые помогли выбрать маршрут и изменить план операции.', 'v4/ra.png', 330),
  (434, 'Свет лазарета', 'За серию спасений раненых и сохранение боеспособности отделения в рамках операции.', 'v4/med.png', 340),
  (435, 'Крылья эвакуации', 'За доставку тяжелораненого живым к безопасной точке или медику.', 'v4/mdp.png', 350),
  (436, 'Руки полка', 'За организованную эвакуацию раненых и работу полевого пункта в течение операции.', 'v4/md.png', 360),
  (437, 'Мастер восстановления', 'За возвращение повреждённой техники в строй прямо во время операции.', 'v4/eng.png', 370),
  (438, 'Единый экипаж', 'За слаженную работу экипажа, который вывел машину и товарищей из окружения.', 'v4/crw.png', 380),
  (439, 'Крыло возвращения', 'За спасение экипажа или доставку пассажиров на базу после повреждения борта.', 'v4/plt.png', 390),
  (440, 'Чистый проход', 'За устранение игрового заграждения и проведение отделения через безопасный проход.', 'v4/spt.png', 400),
  (441, 'Опора полка', 'За восстановление техники или переправы, от которого зависело выполнение общей задачи.', 'v4/in.png', 410);

CREATE TEMPORARY TABLE void_awards_v4_legacy (
  Award INT NOT NULL,
  Award_Image VARCHAR(255) NOT NULL,
  PRIMARY KEY (Award, Award_Image)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO void_awards_v4_legacy (Award, Award_Image)
VALUES
  (1, 'medal_01.png'),
  (2, 'medal_02.png'),
  (3, 'medal_03.png'),
  (4, 'medal_04.png'),
  (5, 'medal_05.png'),
  (6, 'medal_06.png'),
  (7, 'medal_07.png'),
  (8, 'medal_08.png'),
  (9, 'medal_09.png'),
  (10, 'medal_10.png'),
  (11, 'medal_11.png'),
  (12, 'medal_12.png'),
  (13, 'medal_13.png'),
  (14, 'medal_14.png'),
  (15, 'medal_15.png'),
  (16, 'medal_16.png'),
  (17, 'medal_17.png'),
  (18, 'medal_18.png'),
  (19, 'medal_19.png'),
  (20, 'medal_20.png'),
  (21, 'medal_21.png'),
  (22, 'medal_22.png'),
  (23, 'medal_23.png'),
  (24, 'medal_24.png'),
  (1, 'award_001.png'),
  (2, 'award_002.png'),
  (3, 'award_003.png'),
  (4, 'award_004.png'),
  (5, 'award_005.png'),
  (6, 'award_006.png'),
  (7, 'award_007.png'),
  (8, 'award_008.png'),
  (9, 'award_009.png'),
  (10, 'award_010.png');

SET @void_awards_image_base = 'https://raw.githubusercontent.com/Hunter-KMV/VOID_Awards/main/awards/';
SET @void_awards_lock_name = CONCAT('VOID_Awards_v4:', LEFT(SHA2(DATABASE(), 256), 40));
SET @void_awards_lock = GET_LOCK(@void_awards_lock_name, 10);

START TRANSACTION;

SELECT COUNT(*) INTO @void_awards_conflicts
FROM Award_Table AS a
JOIN void_awards_v4_stage AS v
  ON a.Award = v.Award
  OR CAST(a.Award_Image AS BINARY)
     IN (CAST(v.Award_Image AS BINARY), CAST(CONCAT(@void_awards_image_base, v.Award_Image) AS BINARY))
WHERE NOT (
  a.Award = v.Award
  AND CAST(COALESCE(a.Award_Image, '') AS BINARY)
      IN (CAST(v.Award_Image AS BINARY), CAST(CONCAT(@void_awards_image_base, v.Award_Image) AS BINARY))
);

SELECT a.Award AS conflicting_award, a.Award_Image AS conflicting_image, v.Award AS expected_award
FROM Award_Table AS a
JOIN void_awards_v4_stage AS v
  ON a.Award = v.Award
  OR CAST(a.Award_Image AS BINARY)
     IN (CAST(v.Award_Image AS BINARY), CAST(CONCAT(@void_awards_image_base, v.Award_Image) AS BINARY))
WHERE NOT (
  a.Award = v.Award
  AND CAST(COALESCE(a.Award_Image, '') AS BINARY)
      IN (CAST(v.Award_Image AS BINARY), CAST(CONCAT(@void_awards_image_base, v.Award_Image) AS BINARY))
);

INSERT INTO Award_Table (Award, Award_Name, Award_Discription, Award_Image, Award_Order, Award_Active)
SELECT v.Award, v.Award_Name, v.Award_Discription, v.Award_Image, v.Award_Order, 1
FROM void_awards_v4_stage AS v
LEFT JOIN Award_Table AS a ON a.Award = v.Award
WHERE @void_awards_lock = 1 AND @void_awards_conflicts = 0 AND a.Award IS NULL
ORDER BY v.Award;

SELECT COUNT(*) INTO @void_awards_present
FROM Award_Table AS a
JOIN void_awards_v4_stage AS v
  ON a.Award = v.Award
  AND CAST(a.Award_Image AS BINARY)
      IN (CAST(v.Award_Image AS BINARY), CAST(CONCAT(@void_awards_image_base, v.Award_Image) AS BINARY));

UPDATE Award_Table AS a
JOIN void_awards_v4_legacy AS old
  ON a.Award = old.Award
  AND CAST(a.Award_Image AS BINARY)
      IN (CAST(old.Award_Image AS BINARY), CAST(CONCAT(@void_awards_image_base, old.Award_Image) AS BINARY))
SET a.Award_Active = 0
WHERE @void_awards_lock = 1 AND @void_awards_conflicts = 0 AND @void_awards_present = 41
  AND a.Award_Active <> 0;

COMMIT;

SELECT CASE
         WHEN COALESCE(@void_awards_lock, 0) <> 1 THEN 'LOCK_TIMEOUT'
         WHEN @void_awards_conflicts <> 0 THEN 'CONFLICT'
         WHEN @void_awards_present <> 41 THEN 'INCOMPLETE'
         ELSE 'OK'
       END AS migration_status,
       @void_awards_present AS v4_rows, @void_awards_conflicts AS conflicts;

DO RELEASE_LOCK(@void_awards_lock_name);
DROP TEMPORARY TABLE void_awards_v4_legacy;
DROP TEMPORARY TABLE void_awards_v4_stage;
