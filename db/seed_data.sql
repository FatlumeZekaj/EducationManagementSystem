-- ============================================================
--  LMS Seed Data  |  Faculty Demo
--  Run AFTER importing dblearning.sql
-- ============================================================

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ------------------------------------------------------------
-- 0. Clear demo-safe tables (keep admin user & system data)
-- ------------------------------------------------------------
TRUNCATE TABLE category;
TRUNCATE TABLE course;
TRUNCATE TABLE section;
TRUNCATE TABLE lesson;
TRUNCATE TABLE enrol;
TRUNCATE TABLE payment;
TRUNCATE TABLE rating;
TRUNCATE TABLE tag;
DELETE FROM users WHERE id != 1;

-- ------------------------------------------------------------
-- 1. Categories
-- ------------------------------------------------------------
INSERT INTO `category` (`id`,`code`,`name`,`parent`,`slug`,`font_awesome_class`,`thumbnail`,`date_added`,`last_modified`) VALUES
-- Parent categories
(1, 'PROG',  'Programim & IT',     0, 'programim-it',     'fas fa-code',             NULL, 1735689600, NULL),
(2, 'MATH',  'Matematikë',         0, 'matematike',        'fas fa-square-root-alt',  NULL, 1735689600, NULL),
(3, 'SCI',   'Shkenca Natyrore',   0, 'shkenca-natyrore',  'fas fa-flask',            NULL, 1735689600, NULL),
(4, 'BIZ',   'Biznes & Ekonomi',   0, 'biznes-ekonomi',    'fas fa-chart-line',       NULL, 1735689600, NULL),
(5, 'DSGN',  'Dizajn & Arts',      0, 'dizajn-arts',       'fas fa-paint-brush',      NULL, 1735689600, NULL),
(6, 'LANG',  'Gjuhë të Huaja',     0, 'gjuhe-huaja',       'fas fa-language',         NULL, 1735689600, NULL),
-- Sub-categories
(7, 'WEB',   'Zhvillim Web',        1, 'zhvillim-web',      'fas fa-globe',            NULL, 1735689600, NULL),
(8, 'DB',    'Bazat e të Dhënave', 1, 'bazat-dhenave',     'fas fa-database',         NULL, 1735689600, NULL),
(9, 'SEC',   'Siguri Kompjuterike', 1, 'siguri',           'fas fa-shield-alt',       NULL, 1735689600, NULL),
(10,'STAT',  'Statistikë',          2, 'statistike',        'fas fa-chart-bar',        NULL, 1735689600, NULL),
(11,'ALG',   'Algjebrë Lineare',    2, 'algjebra-lineare',  'fas fa-vector-square',    NULL, 1735689600, NULL),
(12,'PHY',   'Fizikë',              3, 'fizike',            'fas fa-atom',             NULL, 1735689600, NULL),
(13,'CHEM',  'Kimi',                3, 'kimi',              'fas fa-vial',             NULL, 1735689600, NULL),
(14,'MKT',   'Marketing',           4, 'marketing',         'fas fa-bullhorn',         NULL, 1735689600, NULL),
(15,'FIN',   'Financa',             4, 'financa',           'fas fa-coins',            NULL, 1735689600, NULL),
(16,'ENG',   'Anglisht',            6, 'anglisht',          'fas fa-flag',             NULL, 1735689600, NULL),
(17,'GER',   'Gjermanisht',         6, 'gjermanisht',       'fas fa-flag',             NULL, 1735689600, NULL);

-- ------------------------------------------------------------
-- 2. Instructor & Student Users  (SHA1 password = "password123")
-- ------------------------------------------------------------
INSERT INTO `users`
  (`id`,`first_name`,`last_name`,`email`,`password`,`social_links`,`biography`,`role_id`,`date_added`,`last_modified`,`watch_history`,`wishlist`,`title`,`paypal_keys`,`stripe_keys`,`verification_code`,`status`)
VALUES
-- Instructors
(2, 'Artan',   'Morina',   'artan.morina@university.edu',   SHA1('password123'), '{"facebook":"","twitter":"","linkedin":""}',
 'Profesor i Informatikës me mbi 10 vjet eksperiencë në mësimdhënie dhe hulumtime shkencore. Specialist i programimit dhe algoritmeve.', 2, 1735689600, NULL, NULL, NULL, 'Prof. Dr.', NULL, NULL, NULL, 1),

(3, 'Besarta', 'Krasniqi', 'besarta.krasniqi@university.edu', SHA1('password123'), '{"facebook":"","twitter":"","linkedin":""}',
 'Doktoreshë në Shkenca Kompjuterike, specializuar në sigurinë kibernetike dhe rrjetat kompjuterike. Autore e disa publikimeve ndërkombëtare.', 2, 1735689600, NULL, NULL, NULL, 'Dr.', NULL, NULL, NULL, 1),

(4, 'Driton',  'Berisha',  'driton.berisha@university.edu',  SHA1('password123'), '{"facebook":"","twitter":"","linkedin":""}',
 'Profesor i Matematikës dhe Statistikës me fokus të veçantë në analizën numerike dhe modelimin matematik. Konsulent për kompani të shumta.', 2, 1735689600, NULL, NULL, NULL, 'Prof. Dr.', NULL, NULL, NULL, 1),

(5, 'Vlora',   'Gashi',    'vlora.gashi@university.edu',    SHA1('password123'), '{"facebook":"","twitter":"","linkedin":""}',
 'Doktoreshë në Fizikë Teorike. Hulumton fushat e fizikës kuantike dhe termidinamikës. Çmimtare e shumë granteve shkencore.', 2, 1735689600, NULL, NULL, NULL, 'Dr.', NULL, NULL, NULL, 1),

(6, 'Mentor',  'Zeka',     'mentor.zeka@university.edu',    SHA1('password123'), '{"facebook":"","twitter":"","linkedin":""}',
 'Ekspert në menaxhimin e biznesit dhe marketingun digjital me mbi 15 vjet eksperiencë praktike dhe akademike. Lektor i preferuar nga studentët.', 2, 1735689600, NULL, NULL, NULL, 'Prof.', NULL, NULL, NULL, 1),

-- Students
(7,  'Albin',   'Hasani',   'albin.hasani@student.edu',   SHA1('student123'), '{"facebook":"","twitter":"","linkedin":""}', NULL, 2, 1738368000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1),
(8,  'Drita',   'Osmani',   'drita.osmani@student.edu',   SHA1('student123'), '{"facebook":"","twitter":"","linkedin":""}', NULL, 2, 1738368000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1),
(9,  'Liridon', 'Kelmendi', 'liridon.k@student.edu',      SHA1('student123'), '{"facebook":"","twitter":"","linkedin":""}', NULL, 2, 1738368000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1),
(10, 'Fjolla',  'Rexhepi',  'fjolla.r@student.edu',       SHA1('student123'), '{"facebook":"","twitter":"","linkedin":""}', NULL, 2, 1738368000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1),
(11, 'Besnik',  'Gashi',    'besnik.g@student.edu',       SHA1('student123'), '{"facebook":"","twitter":"","linkedin":""}', NULL, 2, 1740787200, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1),
(12, 'Arta',    'Bajrami',  'arta.b@student.edu',         SHA1('student123'), '{"facebook":"","twitter":"","linkedin":""}', NULL, 2, 1740787200, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1),
(13, 'Granit',  'Musliu',   'granit.m@student.edu',       SHA1('student123'), '{"facebook":"","twitter":"","linkedin":""}', NULL, 2, 1743465600, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1),
(14, 'Blerta',  'Hoxha',    'blerta.h@student.edu',       SHA1('student123'), '{"facebook":"","twitter":"","linkedin":""}', NULL, 2, 1743465600, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1);

-- ------------------------------------------------------------
-- 3. Courses
-- fields: id, title, short_description, description, outcomes, language,
--         category_id, sub_category_id, section, requirements, price,
--         discount_flag, discounted_price, level, user_id, thumbnail,
--         video_url, date_added, last_modified, visibility, is_top_course,
--         is_admin, status, course_overview_provider, meta_keywords,
--         meta_description, is_free_course
-- ------------------------------------------------------------
INSERT INTO `course`
  (`id`,`title`,`short_description`,`description`,`outcomes`,`language`,`category_id`,`sub_category_id`,`section`,`requirements`,`price`,`discount_flag`,`discounted_price`,`level`,`user_id`,`thumbnail`,`video_url`,`date_added`,`last_modified`,`visibility`,`is_top_course`,`is_admin`,`status`,`course_overview_provider`,`meta_keywords`,`meta_description`,`is_free_course`)
VALUES

-- 1. Python Basics (FREE, Top)
(1, 'Hyrje në Programim me Python',
 'Mëso bazat e programimit me Python nga zero. Kursi ideal për fillestarët.',
 '<p>Python është gjuha e programimit më e popullarizuar në botë sot. Në këtë kurs do të mësoni të menduarit algoritmik dhe bazat e programimit nga e para.</p><p>Do të praktikoni me projekte reale dhe ushtrime interaktive.</p>',
 '["Kuptimi i bazave të programimit", "Shkruani programe të thjeshta Python", "Zgjidhni probleme me algoritme bazike", "Punoni me lista, fjalorë dhe funksione", "Ndërtoni projektin tuaj të parë Python"]',
 'shqip', 1, NULL, NULL,
 'Nuk kërkohet eksperiencë paraprake. Kompjuter me akses në internet.',
 0, 0, 0, 'beginner', 2, NULL, NULL,
 1735689600, NULL, 1, 1, 0, 'active', NULL,
 'python, programim, fillestar, algoritme',
 'Kursi bazë i Python për studentët e Fakultetit.',
 1),

-- 2. PHP & MySQL Web Dev (PAID, Top)
(2, 'Zhvillim Web me PHP dhe MySQL',
 'Ndërtoni aplikacione web dinamike me PHP dhe bazat e të dhënave MySQL.',
 '<p>Ky kurs ju mëson zhvillimin e aplikacioneve web nga ana e serverit. Do të mësoni PHP modern, MySQL, dhe si të integroni të dy teknologjitë.</p><p>Në fund të kursit do të keni ndërtuar një aplikacion web funksional.</p>',
 '["Instalimi i mjedisit XAMPP", "Programimi me PHP 8", "Krijimi dhe menaxhimi i bazave të të dhënave MySQL", "Ndërtimi i sistemit të autentifikimit", "Deployment i aplikacionit"]',
 'shqip', 1, 7, NULL,
 'Njohuri bazike HTML/CSS. Njohuri elementare të programimit.',
 39.99, 1, 29, 'intermediate', 2, NULL, NULL,
 1738368000, NULL, 1, 1, 0, 'active', NULL,
 'php, mysql, web development, server-side',
 'Kurs i plotë i zhvillimit web me PHP dhe MySQL.',
 0),

-- 3. SQL Database Fundamentals (PAID, Top)
(3, 'Bazat e të Dhënave me SQL',
 'Kursi gjithëpërfshirës për SQL dhe menaxhimin e bazave të të dhënave relacionale.',
 '<p>Mësoni SQL nga e para deri tek queries komplekse. Ky kurs mbulon MySQL, PostgreSQL dhe konceptet e bazave të të dhënave relacionale.</p>',
 '["Kuptimi i modelit relacional", "Shkrimi i queries SQL bazike dhe komplekse", "Dizajnimi i skemave të bazave të të dhënave", "Optimizimi i performancës", "Triggers dhe procedures"]',
 'shqip', 1, 8, NULL,
 'Njohuri bazike të kompjuterit.',
 29.99, 0, 0, 'beginner', 3, NULL, NULL,
 1738368000, NULL, 1, 1, 0, 'active', NULL,
 'sql, database, mysql, postgresql',
 'Kurs gjithëpërfshirës i SQL për studentët.',
 0),

-- 4. Discrete Mathematics (FREE, Top)
(4, 'Matematikë Diskrete',
 'Themelti matematikë për shkencën kompjuterike: logjika, teoria e grupeve dhe grafet.',
 '<p>Matematika Diskrete është themeli i shkencës kompjuterike. Ky kurs mbulon logjikën propozicionale, teorinë e grupeve, marrëdhëniet, dhe teorinë e grafeve.</p>',
 '["Logjika propozicionale dhe predikate", "Teori grupesh dhe kombinatorikë", "Grafet dhe algoritmet e tyre", "Prova matematike formale", "Aplikime në informatikë"]',
 'shqip', 2, NULL, NULL,
 'Njohuri bazike të matematikës së shkollës së mesme.',
 0, 0, 0, 'beginner', 4, NULL, NULL,
 1740787200, NULL, 1, 1, 0, 'active', NULL,
 'matematike diskrete, logjike, grafe',
 'Kursi i Matematikës Diskrete për inxhinieri kompjuterike.',
 1),

-- 5. Statistics with R (PAID, Top)
(5, 'Statistikë me R - Analiza e të Dhënave',
 'Mësoni analizën statistikore dhe vizualizimin e të dhënave me gjuhën R.',
 '<p>Gjuha R është standardi de facto për analizën statistikore. Ky kurs ju mëson nga instalimet bazike deri tek modelet statistikore komplekse dhe vizualizimet e avancuara.</p>',
 '["Instaliimi dhe mjedisi RStudio", "Struktura e të dhënave në R", "Statistika deskriptive dhe inferenziale", "Vizualizimi me ggplot2", "Modele regresioni linear dhe logjistik"]',
 'shqip', 2, 10, NULL,
 'Njohuri bazike të matematikës. Nuk kërkohet programim paraprak.',
 34.99, 1, 24, 'intermediate', 4, NULL, NULL,
 1740787200, NULL, 1, 1, 0, 'active', NULL,
 'statistike, R, analiza te dhenave, ggplot2',
 'Kursi i Statistikës me R për analizë të të dhënave.',
 0),

-- 6. Linear Algebra (FREE)
(6, 'Algjebrë Lineare - Teoria dhe Aplikime',
 'Vektorët, matricat dhe transformimet lineare me aplikime në informatikë dhe inxhinieri.',
 '<p>Algjebra Lineare është baza e Machine Learning, grafikës kompjuterike dhe shumë fushave të tjera. Ky kurs mbulon konceptet themelore me shembuj praktikë.</p>',
 '["Vektorët dhe operacionet me vektorë", "Matricat dhe determinantët", "Sistemet e ekuacioneve lineare", "Vlerat dhe vektorët eigen", "Aplikime në ML dhe grafikë kompjuterike"]',
 'shqip', 2, 11, NULL,
 'Matematikë e mesme: funksionet, trigonometria bazike.',
 0, 0, 0, 'intermediate', 4, NULL, NULL,
 1743465600, NULL, 1, 0, 0, 'active', NULL,
 'algjebra lineare, matrica, vektore, linear algebra',
 'Kurs i algjebrës lineare me aplikime praktike.',
 1),

-- 7. Classical Physics (FREE)
(7, 'Fizikë Klasike - Mekanika dhe Termodinamika',
 'Bazat e mekanikës Newtoniane dhe termodinamikës me laboratore virtuale.',
 '<p>Ky kurs mbulon ligjet fondamentale të fizikës klasike: kinematika, dinamika, puna dhe energjia, termodinamika. Çdo temë shoqërohet me shembuj nga jeta reale.</p>',
 '["Kinematika dhe dinamika e pikës materiale", "Ligjet e Newtonit dhe zbatimi i tyre", "Puna, energjia dhe fuqia", "Sistemet termodinamike", "Ligjet e termodinamikës"]',
 'shqip', 3, 12, NULL,
 'Matematikë e mesme. Njohuritë bazike të fizikës së gjimnazit.',
 0, 0, 0, 'beginner', 5, NULL, NULL,
 1743465600, NULL, 1, 0, 0, 'active', NULL,
 'fizike, mekanika, termodinamike, Newton',
 'Kurs i Fizikës Klasike për studentët e parë të fakultetit.',
 1),

-- 8. Organic Chemistry (PAID)
(8, 'Kimi Organike - Bazat dhe Reaksionet',
 'Struktura e molekulave organike, grupet funksionale dhe reaksionet kimike bazike.',
 '<p>Kimia organike studion komponentin e karbonit. Ky kurs mbulon strukturën molekulare, izomerinë, grupet funksionale dhe mekanizmat e reaksioneve kimike.</p>',
 '["Nomenklatura IUPAC e komponimeve organike", "Grupet funksionale dhe vetitë e tyre", "Mekanizmat e reaksioneve bazike", "Sinteza organike e thjeshtë", "Metodat analitike"]',
 'shqip', 3, 13, NULL,
 'Kimi bazike e gjimnazit. Njohuri elementare të matematikës.',
 24.99, 0, 0, 'beginner', 5, NULL, NULL,
 1746057600, NULL, 1, 0, 0, 'active', NULL,
 'kimi organike, molekula, reaksione kimike',
 'Kurs i Kimisë Organike për studentët e shkencave natyrore.',
 0),

-- 9. Business Management (PAID, Top)
(9, 'Menaxhim Biznesi dhe Lidershipi',
 'Parimet moderne të menaxhimit, lidershipit dhe strategjisë biznesore.',
 '<p>Ky kurs ju pajis me njohuritë e nevojshme për të menaxhuar organizata moderne. Mbulon teoritë e menaxhimit, lidershipin strategjik dhe vendimmarrjen biznesore.</p>',
 '["Teoritë klasike dhe moderne të menaxhimit", "Lidershipi dhe motivimi i punonjësve", "Planifikimi strategjik", "Menaxhimi i projekteve", "Vendimmarrja e bazuar në të dhëna"]',
 'shqip', 4, NULL, NULL,
 'Nuk kërkohen njohuri paraprake specifike.',
 44.99, 1, 34, 'intermediate', 6, NULL, NULL,
 1746057600, NULL, 1, 1, 0, 'active', NULL,
 'menaxhim, biznes, lidership, strategji',
 'Kursi i Menaxhimit të Biznesit dhe Lidershipit.',
 0),

-- 10. Digital Marketing (PAID, Top)
(10, 'Marketing Digjital - Strategji dhe Mjete',
 'SEO, rrjetet sociale, email marketing dhe analitika digjitale për bizneset moderne.',
 '<p>Marketing digjital është e ardhmja e promovimit të biznesit. Ky kurs mbulon të gjitha kanalet kryesore: SEO, SEM, Social Media, Email Marketing dhe analitikën e të dhënave.</p>',
 '["Bazat e marketingut digjital", "SEO dhe optimizimi i faqeve web", "Reklamat në Google dhe Meta Ads", "Email marketing dhe automation", "Analitika me Google Analytics 4"]',
 'shqip', 4, 14, NULL,
 'Njohuri bazike të kompjuterit dhe internetit.',
 54.99, 1, 39, 'intermediate', 6, NULL, NULL,
 1748736000, NULL, 1, 1, 0, 'active', NULL,
 'marketing digjital, SEO, social media, google analytics',
 'Kurs gjithëpërfshirës i Marketingut Digjital.',
 0),

-- 11. Photoshop Design (PAID)
(11, 'Dizajn Grafik me Adobe Photoshop',
 'Nga fillestar tek profesionist: retushimi i fotove, dizajni i posterëve dhe UI elements.',
 '<p>Adobe Photoshop është mjeti standard i industrisë për dizajn grafik. Ky kurs ju çon nga interfejsi bazik deri tek teknikat avancuara të manipulimit të imazheve.</p>',
 '["Mjedisi i punës në Photoshop", "Layerët dhe blending modes", "Retushimi profesional i fotove", "Dizajni i materialeve të shtypura", "Eksportimi për web dhe print"]',
 'shqip', 5, NULL, NULL,
 'Nuk kërkohet eksperiencë paraprake me Photoshop.',
 49.99, 0, 0, 'beginner', 3, NULL, NULL,
 1748736000, NULL, 1, 0, 0, 'active', NULL,
 'photoshop, dizajn grafik, adobe, foto retuskim',
 'Kurs i plotë i Adobe Photoshop për dizajnerë.',
 0),

-- 12. JavaScript Modern (PAID)
(12, 'JavaScript Modern - ES6+ dhe React Hyrje',
 'Mësoni JavaScript modern dhe hyjni në botën e React.js me projekte praktike.',
 '<p>JavaScript është gjuha e frontentit të webut. Ky kurs mbulon ES6+, async/await, modules dhe hyrjen në React.js duke ndërtuar aplikacione interaktive.</p>',
 '["Sintaksa moderne ES6+: let/const, arrow functions", "Promises dhe async/await", "Modulet JavaScript", "Hyrje në React.js dhe JSX", "State management me React Hooks"]',
 'shqip', 1, 7, NULL,
 'Njohuri bazike HTML/CSS. Njohuri elementare programimi.',
 44.99, 1, 34, 'intermediate', 2, NULL, NULL,
 1748736000, NULL, 1, 0, 0, 'active', NULL,
 'javascript, ES6, React, frontend, web',
 'Kurs i JavaScript Modern dhe React.js.',
 0),

-- 13. Machine Learning (PAID, advanced)
(13, 'Machine Learning me Python dhe Scikit-Learn',
 'Algoritmika e ML, modelet prediktive dhe analiza e të dhënave me Python.',
 '<p>Machine Learning po transformon çdo industri. Ky kurs mbulon algoritmet kryesore të ML: regresion, klasifikim, clustering dhe rrjetet neuronale bazike, gjithçka me Python.</p>',
 '["Paradigmat e Machine Learning", "Algoritmet e mbikëqyrura: Linear/Logistic Regression, Decision Trees", "Algoritmet e pambikëqyrura: K-Means, PCA", "Validimi i modeleve dhe overfitting", "Hyrje në Deep Learning me TensorFlow"]',
 'shqip', 1, NULL, NULL,
 'Python i mesëm. Statistikë dhe algjebrë lineare bazike.',
 79.99, 0, 0, 'advanced', 2, NULL, NULL,
 1748736000, NULL, 1, 0, 0, 'active', NULL,
 'machine learning, python, scikit-learn, deep learning, AI',
 'Kurs i avancuar i Machine Learning me Python.',
 0),

-- 14. Cybersecurity (PAID)
(14, 'Siguria Kompjuterike - Bazat dhe Etika',
 'Konceptet kryesore të sigurisë kibernetike, kriptografia dhe mbrojtja e sistemeve.',
 '<p>Siguria kibernetike është njëra nga karrierat me rritje më të shpejtë. Ky kurs mbulon konceptet themelore të sigurisë, kriptografinë, testimin e penetrimit etik dhe mbrojtjen e rrjeteve.</p>',
 '["Konceptet themelore: CIA triad, threats, vulnerabilities", "Kriptografia simetrike dhe asimetrike", "Siguria e rrjetave kompjuterike", "Testimi etik i penetrimit (Ethical Hacking)", "Menaxhimi i incidenteve dhe forensics"]',
 'shqip', 1, 9, NULL,
 'Njohuri bazike të rrjetave. Njohuri elementare Linux.',
 59.99, 0, 0, 'intermediate', 3, NULL, NULL,
 1748736000, NULL, 1, 0, 0, 'active', NULL,
 'siguri kompjuterike, cybersecurity, kriptografi, ethical hacking',
 'Kurs i Sigurisë Kompjuterike me fokus etik.',
 0),

-- 15. Business English (FREE)
(15, 'Anglisht për Biznes dhe Teknologji',
 'Zhvilloni shkathtësinë e komunikimit profesional në anglisht për kontekste akademike dhe biznesore.',
 '<p>Anglishtja profesionale është esenciale në mjedisin global të punës. Ky kurs fokusohet në komunikimin e shkruar dhe gojor për kontekste biznesi dhe teknologjie.</p>',
 '["Email-et dhe korrespondenca profesionale", "Prezantimet në anglisht", "Terminologjia teknike angleze", "Intervistat e punës në anglisht", "Raportimi dhe dokumentacioni teknik"]',
 'shqip', 6, 16, NULL,
 'Njohuri bazike të anglishtes (A2 nivel minimum).',
 0, 0, 0, 'beginner', 5, NULL, NULL,
 1748736000, NULL, 1, 0, 0, 'active', NULL,
 'anglisht, business english, komunikim profesional, teknologji',
 'Anglisht profesionale për biznes dhe teknologji.',
 1);

-- ------------------------------------------------------------
-- 4. Sections  (3 per course)
-- ------------------------------------------------------------
INSERT INTO `section` (`id`,`title`,`course_id`,`order`) VALUES
-- Course 1: Python
(1, 'Bazat e Python',                  1, 1),
(2, 'Struktura e Kontrollit',          1, 2),
(3, 'Funksionet dhe Modulet',          1, 3),
-- Course 2: PHP & MySQL
(4, 'Hyrje në PHP',                    2, 1),
(5, 'Bazat e MySQL',                   2, 2),
(6, 'Projekti Final Web App',          2, 3),
-- Course 3: SQL
(7, 'SELECT dhe Filtrimet',            3, 1),
(8, 'JOINs dhe Nënqueriet',            3, 2),
(9, 'Optimizimi dhe Administrimi',     3, 3),
-- Course 4: Discrete Math
(10,'Logjika dhe Bashkësite',          4, 1),
(11,'Grafet dhe Pemët',               4, 2),
(12,'Kombinatorika dhe Probabiliteti', 4, 3),
-- Course 5: Statistics R
(13,'Hyrje në R dhe RStudio',          5, 1),
(14,'Statistika Deskriptive',          5, 2),
(15,'Modelet Statistikore',            5, 3),
-- Course 6: Linear Algebra
(16,'Vektorët dhe Hapësirat',          6, 1),
(17,'Matricat dhe Transformimet',      6, 2),
(18,'Vlerat Eigen dhe Aplikime',       6, 3),
-- Course 7: Physics
(19,'Kinematika',                      7, 1),
(20,'Dinamika dhe Ligjet e Newtonit',  7, 2),
(21,'Energjia dhe Termodinamika',      7, 3),
-- Course 8: Chemistry
(22,'Struktura Molekulare',            8, 1),
(23,'Grupet Funksionale',              8, 2),
(24,'Reaksionet Organike',             8, 3),
-- Course 9: Business
(25,'Teoritë e Menaxhimit',            9, 1),
(26,'Lidershipi Strategjik',           9, 2),
(27,'Menaxhimi i Projekteve',          9, 3),
-- Course 10: Digital Marketing
(28,'Bazat e Marketingut Digjital',   10, 1),
(29,'SEO dhe Paguesa Reklamat',       10, 2),
(30,'Analitika dhe KPI',              10, 3),
-- Course 11: Photoshop
(31,'Mjedisi i Punës',                11, 1),
(32,'Layerët dhe Mjetet',             11, 2),
(33,'Projektet Praktike',             11, 3),
-- Course 12: JavaScript
(34,'ES6+ Sintaksa Moderne',          12, 1),
(35,'Async JavaScript',               12, 2),
(36,'Hyrje në React',                 12, 3),
-- Course 13: ML
(37,'Çfarë është ML',                 13, 1),
(38,'Algoritmet e Mbikëqyrura',       13, 2),
(39,'Algoritmet e Pambikëqyrura',     13, 3),
-- Course 14: Security
(40,'Konceptet Themelore',            14, 1),
(41,'Kriptografia',                   14, 2),
(42,'Testimi Etik',                   14, 3),
-- Course 15: English
(43,'Komunikimi i Shkruar',           15, 1),
(44,'Prezantimi dhe Diskutimi',       15, 2),
(45,'Terminologjia Profesionale',     15, 3);

-- ------------------------------------------------------------
-- 5. Lessons  (4 per section, video/youtube, duration 00:45:00)
-- video_url: rfscVS0vtbw = freeCodeCamp Python (public, demo)
-- ------------------------------------------------------------
INSERT INTO `lesson`
  (`id`,`title`,`duration`,`course_id`,`section_id`,`video_type`,`video_url`,`date_added`,`last_modified`,`lesson_type`,`attachment`,`attachment_type`,`summary`,`order`)
VALUES
-- Section 1 (course 1)
(1,  'Instalimi i Python dhe VS Code',      '00:45:00', 1,1,'youtube','rfscVS0vtbw',1735689600,NULL,'video',NULL,NULL,'Instalojmë Python dhe konfigurojmë mjedisin e punës.',1),
(2,  'Variablat dhe Tipet e të Dhënave',    '00:50:00', 1,1,'youtube','rfscVS0vtbw',1735689600,NULL,'video',NULL,NULL,'Kuptojmë integer, float, string dhe boolean.',2),
(3,  'Operatorët Aritmetikë dhe Logjikë',   '00:40:00', 1,1,'youtube','rfscVS0vtbw',1735689600,NULL,'video',NULL,NULL,'Shprehjet aritmetike dhe operatorët krahasimi.',3),
(4,  'Input/Output dhe Formatimi',          '00:35:00', 1,1,'youtube','rfscVS0vtbw',1735689600,NULL,'video',NULL,NULL,'Leximi i të dhënave nga perdoruesi dhe formatimi i output.',4),
-- Section 2 (course 1)
(5,  'Kushtet if-elif-else',                '00:45:00', 1,2,'youtube','rfscVS0vtbw',1735689600,NULL,'video',NULL,NULL,'Struktura e vendimmarrjes në Python.',1),
(6,  'Ciklat for dhe while',                '00:50:00', 1,2,'youtube','rfscVS0vtbw',1735689600,NULL,'video',NULL,NULL,'Iterimi dhe ciklat e kontrolluara.',2),
(7,  'Listat dhe Tuple',                    '00:45:00', 1,2,'youtube','rfscVS0vtbw',1735689600,NULL,'video',NULL,NULL,'Strukturat e të dhënave sekuenciale.',3),
(8,  'Fjalorët dhe Bashkësite',             '00:40:00', 1,2,'youtube','rfscVS0vtbw',1735689600,NULL,'video',NULL,NULL,'Dictionary dhe Set në Python.',4),
-- Section 3 (course 1)
(9,  'Definimi dhe Thirrja e Funksioneve',  '00:50:00', 1,3,'youtube','rfscVS0vtbw',1735689600,NULL,'video',NULL,NULL,'Funksionet, parametrat dhe return values.',1),
(10, 'Lambda dhe Higher-Order Functions',   '00:45:00', 1,3,'youtube','rfscVS0vtbw',1735689600,NULL,'video',NULL,NULL,'Funksionet anonime dhe map/filter/reduce.',2),
(11, 'Modulet dhe Libraria Standard',       '00:40:00', 1,3,'youtube','rfscVS0vtbw',1735689600,NULL,'video',NULL,NULL,'Importimi i moduleve dhe libraria standarde e Python.',3),
(12, 'Projekti: Kalkulatori dhe Loja',      '01:00:00', 1,3,'youtube','rfscVS0vtbw',1735689600,NULL,'video',NULL,NULL,'Ndërtojmë dy projekte mini për të konsoliduar njohuritë.',4),
-- Section 4 (course 2)
(13, 'PHP: Sintaksa Bazike',               '00:45:00', 2,4,'youtube','rfscVS0vtbw',1738368000,NULL,'video',NULL,NULL,'Variablat, tipet dhe operatorët në PHP.',1),
(14, 'Formulët HTML dhe POST/GET',         '00:50:00', 2,4,'youtube','rfscVS0vtbw',1738368000,NULL,'video',NULL,NULL,'Dërgimi dhe marrja e të dhënave me PHP.',2),
(15, 'Sesionet dhe Cookies',               '00:40:00', 2,4,'youtube','rfscVS0vtbw',1738368000,NULL,'video',NULL,NULL,'Menaxhimi i gjendjes me Sessions dhe Cookies.',3),
(16, 'OOP me PHP',                         '00:55:00', 2,4,'youtube','rfscVS0vtbw',1738368000,NULL,'video',NULL,NULL,'Klasat, objektet dhe trashëgimia në PHP.',4),
-- Section 5 (course 2)
(17, 'Lidhja me MySQL nga PHP',            '00:45:00', 2,5,'youtube','rfscVS0vtbw',1738368000,NULL,'video',NULL,NULL,'PDO dhe MySQLi për lidhje të sigurt me databazën.',1),
(18, 'CRUD Operacionet',                   '00:55:00', 2,5,'youtube','rfscVS0vtbw',1738368000,NULL,'video',NULL,NULL,'Create, Read, Update, Delete me PHP+MySQL.',2),
(19, 'Siguria: SQL Injection Prevention',  '00:40:00', 2,5,'youtube','rfscVS0vtbw',1738368000,NULL,'video',NULL,NULL,'Mbrojtja nga sulmet SQL Injection.',3),
(20, 'Fjalëkalimet dhe Autentifikimi',     '00:45:00', 2,5,'youtube','rfscVS0vtbw',1738368000,NULL,'video',NULL,NULL,'password_hash(), bcrypt dhe sistemet e loginit.',4),
-- Section 6 (course 2)
(21, 'Dizajni i Bazës së të Dhënave',     '00:50:00', 2,6,'youtube','rfscVS0vtbw',1738368000,NULL,'video',NULL,NULL,'Entity-Relationship diagramet dhe normalizimi.',1),
(22, 'Ndërtimi i Sistemit të Blogut',      '01:15:00', 2,6,'youtube','rfscVS0vtbw',1738368000,NULL,'video',NULL,NULL,'Projekt i plotë: blog me login, postime dhe komente.',2),
(23, 'Deployment në Server',               '00:40:00', 2,6,'youtube','rfscVS0vtbw',1738368000,NULL,'video',NULL,NULL,'Ngarkimi i projektit në hosting.',3),
(24, 'Testimi dhe Debugging',              '00:35:00', 2,6,'youtube','rfscVS0vtbw',1738368000,NULL,'video',NULL,NULL,'Metodat e testimit dhe gjurmimit të gabimeve.',4),
-- Section 7 (course 3)
(25, 'SELECT dhe Filtrimet WHERE',         '00:45:00', 3,7,'youtube','HXV3zeQKqGY',1738368000,NULL,'video',NULL,NULL,'Queries bazike SELECT me kushte WHERE.',1),
(26, 'ORDER BY dhe GROUP BY',             '00:40:00', 3,7,'youtube','HXV3zeQKqGY',1738368000,NULL,'video',NULL,NULL,'Renditja dhe grupimi i të dhënave.',2),
(27, 'Funksionet Agregate',               '00:35:00', 3,7,'youtube','HXV3zeQKqGY',1738368000,NULL,'video',NULL,NULL,'COUNT, SUM, AVG, MIN, MAX.',3),
(28, 'HAVING dhe Filtrimet e Grupeve',    '00:40:00', 3,7,'youtube','HXV3zeQKqGY',1738368000,NULL,'video',NULL,NULL,'Filtrimi i rezultateve të grupuara.',4),
-- Section 8 (course 3)
(29, 'INNER JOIN dhe Llojet e Tjera',     '00:50:00', 3,8,'youtube','HXV3zeQKqGY',1738368000,NULL,'video',NULL,NULL,'Bashkimi i tabelave me JOIN.',1),
(30, 'Subqueries dhe CTE',               '00:45:00', 3,8,'youtube','HXV3zeQKqGY',1738368000,NULL,'video',NULL,NULL,'Nënqueriet dhe Common Table Expressions.',2),
(31, 'Views dhe Stored Procedures',      '00:40:00', 3,8,'youtube','HXV3zeQKqGY',1738368000,NULL,'video',NULL,NULL,'Krijimi i views dhe procedurave të ruajtura.',3),
(32, 'Triggers dhe Events',              '00:40:00', 3,8,'youtube','HXV3zeQKqGY',1738368000,NULL,'video',NULL,NULL,'Automatizimi me triggers dhe event scheduler.',4),
-- Section 9 (course 3)
(33, 'Indexet dhe Performanca',           '00:45:00', 3,9,'youtube','HXV3zeQKqGY',1738368000,NULL,'video',NULL,NULL,'Optimizimi i queries me indekse.',1),
(34, 'Backup dhe Recovery',              '00:35:00', 3,9,'youtube','HXV3zeQKqGY',1738368000,NULL,'video',NULL,NULL,'Strategjitë e backup dhe rikuperimit.',2),
(35, 'Transaksionet dhe Integriteti',    '00:40:00', 3,9,'youtube','HXV3zeQKqGY',1738368000,NULL,'video',NULL,NULL,'ACID, transaksionet dhe foreign keys.',3),
(36, 'Dizajni i Bazës: Projekt Final',  '01:00:00', 3,9,'youtube','HXV3zeQKqGY',1738368000,NULL,'video',NULL,NULL,'Dizajnimi i plotë i një baze të dhënash për sistem real.',4),
-- Sections 10-12 (course 4: Discrete Math) - simplified
(37, 'Logjika Propozicionale',           '00:45:00', 4,10,'youtube','rfscVS0vtbw',1740787200,NULL,'video',NULL,NULL,'Operatorët logjikë dhe tabelat e së vërtetës.',1),
(38, 'Logjika e Parë Rendit',            '00:50:00', 4,10,'youtube','rfscVS0vtbw',1740787200,NULL,'video',NULL,NULL,'Kuantifikatorët dhe predikat.',2),
(39, 'Bashkësite dhe Operacionet',       '00:40:00', 4,10,'youtube','rfscVS0vtbw',1740787200,NULL,'video',NULL,NULL,'Union, intersection, difference dhe komplement.',3),
(40, 'Marrëdhëniet dhe Funksionet',      '00:45:00', 4,10,'youtube','rfscVS0vtbw',1740787200,NULL,'video',NULL,NULL,'Funksionet injektive, surjektive dhe bijektive.',4),
(41, 'Hyrje në Teoria e Grafeve',        '00:50:00', 4,11,'youtube','rfscVS0vtbw',1740787200,NULL,'video',NULL,NULL,'Grafet, nyjat, skajet dhe vetitë.',1),
(42, 'Pemët dhe Algoritmet',             '00:45:00', 4,11,'youtube','rfscVS0vtbw',1740787200,NULL,'video',NULL,NULL,'Pemët gjenealogji, BFS dhe DFS.',2),
(43, 'Grafet e Peshuar',                '00:40:00', 4,11,'youtube','rfscVS0vtbw',1740787200,NULL,'video',NULL,NULL,'Algoritmet Dijkstra dhe Prim.',3),
(44, 'Grafet Planare dhe Euleriane',     '00:45:00', 4,11,'youtube','rfscVS0vtbw',1740787200,NULL,'video',NULL,NULL,'Teorema e Eulerit dhe grafet planare.',4),
(45, 'Parimi i Shtimit dhe Shumëzimit', '00:40:00', 4,12,'youtube','rfscVS0vtbw',1740787200,NULL,'video',NULL,NULL,'Rregullat bazike të numërimit.',1),
(46, 'Permutacionet dhe Kombinimet',    '00:45:00', 4,12,'youtube','rfscVS0vtbw',1740787200,NULL,'video',NULL,NULL,'Formula e permutacioneve dhe kombinimeve.',2),
(47, 'Parimi i Pigeonhole',             '00:35:00', 4,12,'youtube','rfscVS0vtbw',1740787200,NULL,'video',NULL,NULL,'Aplikime të parimit të Pigeonhole.',3),
(48, 'Probabiliteti Diskret',           '00:50:00', 4,12,'youtube','rfscVS0vtbw',1740787200,NULL,'video',NULL,NULL,'Ngjarjet, probabiliteti dhe teorema Bayes.',4),
-- Sections 13-15 (course 5: Statistics R)
(49, 'Instalimi RStudio dhe Bazat',     '00:40:00', 5,13,'youtube','rfscVS0vtbw',1740787200,NULL,'video',NULL,NULL,'Konfigurimi i mjedisit R dhe RStudio.',1),
(50, 'Vektorët dhe Data Frames',        '00:45:00', 5,13,'youtube','rfscVS0vtbw',1740787200,NULL,'video',NULL,NULL,'Strukturat kryesore të të dhënave në R.',2),
(51, 'Importimi i të Dhënave',          '00:35:00', 5,13,'youtube','rfscVS0vtbw',1740787200,NULL,'video',NULL,NULL,'Leximi i CSV, Excel dhe JSON në R.',3),
(52, 'Manipulimi me dplyr',             '00:50:00', 5,13,'youtube','rfscVS0vtbw',1740787200,NULL,'video',NULL,NULL,'filter(), select(), mutate(), group_by().',4),
(53, 'Matjet Qendrore dhe Shpërhapjes', '00:45:00', 5,14,'youtube','rfscVS0vtbw',1740787200,NULL,'video',NULL,NULL,'Mesatarja, mediana, devijimi standard.',1),
(54, 'Histogramet dhe Boxplots',        '00:40:00', 5,14,'youtube','rfscVS0vtbw',1740787200,NULL,'video',NULL,NULL,'Vizualizimi i shpërndarjeve.',2),
(55, 'Shpërndarjet Probabilitare',      '00:45:00', 5,14,'youtube','rfscVS0vtbw',1740787200,NULL,'video',NULL,NULL,'Normal, binomial, Poisson distributions.',3),
(56, 'Testimi i Hipotezave',            '00:55:00', 5,14,'youtube','rfscVS0vtbw',1740787200,NULL,'video',NULL,NULL,'T-test, Chi-square dhe ANOVA.',4),
(57, 'Regresioni Linear',              '00:50:00', 5,15,'youtube','rfscVS0vtbw',1740787200,NULL,'video',NULL,NULL,'Modelimi linear dhe diagnostika.',1),
(58, 'Regresioni Logjistik',           '00:50:00', 5,15,'youtube','rfscVS0vtbw',1740787200,NULL,'video',NULL,NULL,'Klasifikimi binar me regresion logjistik.',2),
(59, 'Vizualizimi Avancuar ggplot2',   '00:55:00', 5,15,'youtube','rfscVS0vtbw',1740787200,NULL,'video',NULL,NULL,'Grafike profesionale me ggplot2.',3),
(60, 'Raportet me R Markdown',         '00:45:00', 5,15,'youtube','rfscVS0vtbw',1740787200,NULL,'video',NULL,NULL,'Dokumentimi dhe raportimi automatik.',4),
-- Sections 16-18 (course 6-8): abbreviated for brevity
(61, 'Vektorët në Rn',                 '00:50:00', 6,16,'youtube','rfscVS0vtbw',1743465600,NULL,'video',NULL,NULL,'Vektorët, gjatësia dhe produkti skalab.',1),
(62, 'Hapësirat Vektoriale',           '00:45:00', 6,16,'youtube','rfscVS0vtbw',1743465600,NULL,'video',NULL,NULL,'Bazat dhe dimensioni.',2),
(63, 'Produkti Skalar dhe Ortogonaliteti','00:45:00',6,16,'youtube','rfscVS0vtbw',1743465600,NULL,'video',NULL,NULL,'Këndi midis vektorëve.',3),
(64, 'Projektimi Ortogonal',           '00:40:00', 6,16,'youtube','rfscVS0vtbw',1743465600,NULL,'video',NULL,NULL,'Procesi i Gram-Schmidt.',4),
(65, 'Mbledhja dhe Shumëzimi i Matricave','00:50:00',6,17,'youtube','rfscVS0vtbw',1743465600,NULL,'video',NULL,NULL,'Operacionet bazike me matrica.',1),
(66, 'Determinantët',                  '00:45:00', 6,17,'youtube','rfscVS0vtbw',1743465600,NULL,'video',NULL,NULL,'Llogaritja dhe interpretimi i determinantit.',2),
(67, 'Inversi i Matricave',            '00:40:00', 6,17,'youtube','rfscVS0vtbw',1743465600,NULL,'video',NULL,NULL,'Matricat e inverteshme dhe metoda e Gaussit.',3),
(68, 'Transformimet Lineare',          '00:50:00', 6,17,'youtube','rfscVS0vtbw',1743465600,NULL,'video',NULL,NULL,'Rrotacioni, reflektimi dhe shkallëzimi.',4),
(69, 'Vlerat Eigenvalue',              '00:55:00', 6,18,'youtube','rfscVS0vtbw',1743465600,NULL,'video',NULL,NULL,'Definimi dhe llogaritja e eigenvalues.',1),
(70, 'Vektorët Eigenvector',           '00:50:00', 6,18,'youtube','rfscVS0vtbw',1743465600,NULL,'video',NULL,NULL,'Gjetja e eigenvectorëve.',2),
(71, 'Diagonalizimi i Matricave',      '00:45:00', 6,18,'youtube','rfscVS0vtbw',1743465600,NULL,'video',NULL,NULL,'PCA dhe kompresimi i të dhënave.',3),
(72, 'SVD dhe Aplikime ML',            '01:00:00', 6,18,'youtube','rfscVS0vtbw',1743465600,NULL,'video',NULL,NULL,'Singular Value Decomposition.',4),
-- Course 7: Physics
(73, 'Lëvizja në një Dimension',       '00:45:00', 7,19,'youtube','rfscVS0vtbw',1743465600,NULL,'video',NULL,NULL,'Pozicioni, shpejtësia dhe nxitimi.',1),
(74, 'Lëvizja në Dy Dimensione',      '00:50:00', 7,19,'youtube','rfscVS0vtbw',1743465600,NULL,'video',NULL,NULL,'Hedhja e trupit dhe lëvizja e rrotullimit.',2),
(75, 'Lëvizja Rrethore',             '00:40:00', 7,19,'youtube','rfscVS0vtbw',1743465600,NULL,'video',NULL,NULL,'Nxitimi centripetal dhe perioda.',3),
(76, 'Grafike Kinematike',            '00:35:00', 7,19,'youtube','rfscVS0vtbw',1743465600,NULL,'video',NULL,NULL,'Interpretimi i grafikeve x-t dhe v-t.',4),
(77, 'Ligji i Parë i Newtonit',       '00:40:00', 7,20,'youtube','rfscVS0vtbw',1743465600,NULL,'video',NULL,NULL,'Inercja dhe ekuilibri.',1),
(78, 'Ligji i Dytë: F = ma',         '00:50:00', 7,20,'youtube','rfscVS0vtbw',1743465600,NULL,'video',NULL,NULL,'Forca, masa dhe nxitimi.',2),
(79, 'Ligji i Tretë dhe Forca e Fërkimit','00:45:00',7,20,'youtube','rfscVS0vtbw',1743465600,NULL,'video',NULL,NULL,'Çiftet e forcave dhe fërkimi kinetik.',3),
(80, 'Gravita dhe Pesha',             '00:40:00', 7,20,'youtube','rfscVS0vtbw',1743465600,NULL,'video',NULL,NULL,'Ligji i gravit universale.',4),
(81, 'Puna dhe Energjia Kinetike',    '00:45:00', 7,21,'youtube','rfscVS0vtbw',1743465600,NULL,'video',NULL,NULL,'Teorema punë-energji.',1),
(82, 'Energjia Potenciale',           '00:40:00', 7,21,'youtube','rfscVS0vtbw',1743465600,NULL,'video',NULL,NULL,'Energia potenciale gravitacionale dhe elastike.',2),
(83, 'Ligji Parë i Termodinamikës',   '00:50:00', 7,21,'youtube','rfscVS0vtbw',1743465600,NULL,'video',NULL,NULL,'Nxehtësia, puna dhe energjia brendëshme.',3),
(84, 'Entropia dhe Ligji i Dytë',     '00:45:00', 7,21,'youtube','rfscVS0vtbw',1743465600,NULL,'video',NULL,NULL,'Proceset e kthyeshme dhe entropia.',4),
-- Course 8-15: 12 lessons each (sections 22-45)
(85, 'Nomenklatura IUPAC',            '00:45:00', 8,22,'youtube','rfscVS0vtbw',1746057600,NULL,'video',NULL,NULL,'Emërtimi i komponimeve organike.',1),
(86, 'Hibridizimi sp3 sp2 sp',        '00:50:00', 8,22,'youtube','rfscVS0vtbw',1746057600,NULL,'video',NULL,NULL,'Geometria molekulare dhe hibridizimi.',2),
(87, 'Izomeria Strukturore',          '00:40:00', 8,22,'youtube','rfscVS0vtbw',1746057600,NULL,'video',NULL,NULL,'Izomerët dhe dallimet e tyre.',3),
(88, 'Izomeria Stereo',               '00:45:00', 8,22,'youtube','rfscVS0vtbw',1746057600,NULL,'video',NULL,NULL,'Enantiomerët dhe diastereomerët.',4),
(89, 'Alkolet dhe Eteret',            '00:45:00', 8,23,'youtube','rfscVS0vtbw',1746057600,NULL,'video',NULL,NULL,'Vetitë dhe reaksionet e alkooleve.',1),
(90, 'Aldehidet dhe Ketonet',         '00:50:00', 8,23,'youtube','rfscVS0vtbw',1746057600,NULL,'video',NULL,NULL,'Grupi karbonil dhe reaktiviteti.',2),
(91, 'Acidet Karboksilike',           '00:40:00', 8,23,'youtube','rfscVS0vtbw',1746057600,NULL,'video',NULL,NULL,'Aciditeti dhe derivativët.',3),
(92, 'Aminat',                        '00:40:00', 8,23,'youtube','rfscVS0vtbw',1746057600,NULL,'video',NULL,NULL,'Baziciteti dhe reaksionet e aminave.',4),
(93, 'Reaksioni i Zëvendësimit SN1',  '00:50:00', 8,24,'youtube','rfscVS0vtbw',1746057600,NULL,'video',NULL,NULL,'Mekanizmat e zëvendësimit nukleofil.',1),
(94, 'Reaksioni SN2 dhe E2',          '00:45:00', 8,24,'youtube','rfscVS0vtbw',1746057600,NULL,'video',NULL,NULL,'Eliminimi dhe faktorët ndikues.',2),
(95, 'Addimi elektrofil',             '00:45:00', 8,24,'youtube','rfscVS0vtbw',1746057600,NULL,'video',NULL,NULL,'Reaksioni Markovnikov.',3),
(96, 'Sinteza Organike Bazike',       '01:00:00', 8,24,'youtube','rfscVS0vtbw',1746057600,NULL,'video',NULL,NULL,'Planifikimi i sintezave organike.',4),
-- Course 9: Business (sections 25-27)
(97, 'Teoria Klasike e Menaxhimit',   '00:45:00', 9,25,'youtube','rfscVS0vtbw',1746057600,NULL,'video',NULL,NULL,'Taylor, Fayol dhe menaxhimi shkencor.',1),
(98, 'Teoria e Sistemeve',            '00:40:00', 9,25,'youtube','rfscVS0vtbw',1746057600,NULL,'video',NULL,NULL,'Qasja sistemike ndaj organizatave.',2),
(99, 'Kultura Organizative',          '00:50:00', 9,25,'youtube','rfscVS0vtbw',1746057600,NULL,'video',NULL,NULL,'Vlerat, normat dhe sjellja organizative.',3),
(100,'Ndryshimi Organizacional',      '00:45:00', 9,25,'youtube','rfscVS0vtbw',1746057600,NULL,'video',NULL,NULL,'Menaxhimi i ndryshimit dhe rezistenca.',4),
(101,'Stilet e Lidershipit',          '00:50:00', 9,26,'youtube','rfscVS0vtbw',1746057600,NULL,'video',NULL,NULL,'Transaksional, transformacional dhe servant.',1),
(102,'Motivimi: Maslow dhe Herzberg', '00:45:00', 9,26,'youtube','rfscVS0vtbw',1746057600,NULL,'video',NULL,NULL,'Teoritë e motivimit dhe zbatimi.',2),
(103,'Vendimmarrja Strategjike',      '00:45:00', 9,26,'youtube','rfscVS0vtbw',1746057600,NULL,'video',NULL,NULL,'Analiza SWOT dhe matricat strategjike.',3),
(104,'Planifikimi i Riskut',          '00:40:00', 9,26,'youtube','rfscVS0vtbw',1746057600,NULL,'video',NULL,NULL,'Identifikimi dhe mitigimi i riskut.',4),
(105,'Metodologjia PMI',              '00:50:00', 9,27,'youtube','rfscVS0vtbw',1746057600,NULL,'video',NULL,NULL,'PMBOK dhe cikli i jetës së projektit.',1),
(106,'Metodologjia Agile/Scrum',      '00:55:00', 9,27,'youtube','rfscVS0vtbw',1746057600,NULL,'video',NULL,NULL,'Sprints, backlog dhe retrospektivë.',2),
(107,'Gantt Chartet dhe MS Project', '00:45:00', 9,27,'youtube','rfscVS0vtbw',1746057600,NULL,'video',NULL,NULL,'Planifikimi dhe monitorimi vizual.',3),
(108,'Raportet e Statusit',           '00:35:00', 9,27,'youtube','rfscVS0vtbw',1746057600,NULL,'video',NULL,NULL,'Komunikimi i progresit tek stakeholderët.',4),
-- Course 10: Digital Marketing (sections 28-30)
(109,'Çfarë është Marketing Digjital','00:40:00',10,28,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Overview i ekosistemit digjital.',1),
(110,'Buyer Persona dhe Target Audience','00:45:00',10,28,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Definimi i audiencës target.',2),
(111,'Content Marketing',             '00:50:00',10,28,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Strategjia e krijimit të përmbajtjes.',3),
(112,'Social Media Marketing',        '00:55:00',10,28,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Facebook, Instagram, LinkedIn, TikTok.',4),
(113,'Bazat e SEO On-Page',           '00:50:00',10,29,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Meta tags, keywords dhe struktura e faqes.',1),
(114,'SEO Off-Page dhe Backlinks',    '00:45:00',10,29,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Link building dhe autoritetit domain.',2),
(115,'Google Ads dhe PPC',            '00:55:00',10,29,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Kampanjat Search dhe Display.',3),
(116,'Email Marketing me Mailchimp',  '00:45:00',10,29,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Ndërtimi i listave dhe automatizimet.',4),
(117,'Google Analytics 4 - Bazat',   '00:50:00',10,30,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Konfigurimi dhe raportimi.',1),
(118,'KPI dhe Metrikat Kryesore',     '00:45:00',10,30,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'CTR, CPC, ROAS, CAC, CLV.',2),
(119,'A/B Testing',                   '00:40:00',10,30,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Eksperimentimi dhe optimizimi.',3),
(120,'Strategjia Gjithëpërfshirëse',  '01:00:00',10,30,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Integrimi i të gjitha kanaleve.',4),
-- Course 11: Photoshop (sections 31-33)
(121,'Interfejsi dhe Toolbox-i',      '00:40:00',11,31,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Njohja me mjetin.',1),
(122,'Workspace dhe Panelet',         '00:35:00',11,31,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Konfigurimi i mjedisit të punës.',2),
(123,'Selection Tools',               '00:45:00',11,31,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Marquee, Lasso dhe Quick Selection.',3),
(124,'Pen Tool',                      '00:55:00',11,31,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Rrugët dhe selekcioni me Pen.',4),
(125,'Layerët dhe Hierarkia',         '00:45:00',11,32,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Organizimi i layers.',1),
(126,'Blending Modes',                '00:50:00',11,32,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Mënyrat e bashkimit të layers.',2),
(127,'Layer Masks dhe Smart Objects','00:50:00',11,32,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Maskimet jo-destruktive.',3),
(128,'Adjustments dhe Filters',       '00:45:00',11,32,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Korrektimi i ngjyrave.',4),
(129,'Retuskim Portretesh',           '00:55:00',11,33,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Heqja e papërsosmërive.',1),
(130,'Dizajni i Posterit',            '01:00:00',11,33,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Poster akademik nga zero.',2),
(131,'Eksportimi dhe Formatët',       '00:35:00',11,33,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'JPEG, PNG, PDF dhe web.',3),
(132,'Projekt Final: Brand Identity', '01:15:00',11,33,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Logo, biznes kartë dhe header.',4),
-- Course 12: JavaScript (sections 34-36)
(133,'let const dhe Scope',           '00:40:00',12,34,'youtube','W6NZfCO5SIk',1748736000,NULL,'video',NULL,NULL,'Bllok-scope-i dhe hoisting.',1),
(134,'Arrow Functions',               '00:45:00',12,34,'youtube','W6NZfCO5SIk',1748736000,NULL,'video',NULL,NULL,'Sintaksa e shkurtuar e funksioneve.',2),
(135,'Destructuring dhe Spread',      '00:50:00',12,34,'youtube','W6NZfCO5SIk',1748736000,NULL,'video',NULL,NULL,'Dekonstruktimi i arrays dhe objects.',3),
(136,'Template Literals dhe Modules', '00:40:00',12,34,'youtube','W6NZfCO5SIk',1748736000,NULL,'video',NULL,NULL,'Strings me interpolim dhe ES modules.',4),
(137,'Callbacks dhe Promise',         '00:50:00',12,35,'youtube','W6NZfCO5SIk',1748736000,NULL,'video',NULL,NULL,'Programimi asinkron me callbacks.',1),
(138,'async/await',                   '00:45:00',12,35,'youtube','W6NZfCO5SIk',1748736000,NULL,'video',NULL,NULL,'Sintaksa moderne e async.',2),
(139,'Fetch API dhe REST',            '00:50:00',12,35,'youtube','W6NZfCO5SIk',1748736000,NULL,'video',NULL,NULL,'Thirrjet HTTP dhe REST APIs.',3),
(140,'Error Handling',                '00:35:00',12,35,'youtube','W6NZfCO5SIk',1748736000,NULL,'video',NULL,NULL,'try/catch dhe error propagation.',4),
(141,'React: Components dhe JSX',     '00:55:00',12,36,'youtube','W6NZfCO5SIk',1748736000,NULL,'video',NULL,NULL,'Komponentët dhe sintaksa JSX.',1),
(142,'Props dhe State',               '00:50:00',12,36,'youtube','W6NZfCO5SIk',1748736000,NULL,'video',NULL,NULL,'Transmetimi i të dhënave.',2),
(143,'useEffect dhe Lifecycle',       '00:50:00',12,36,'youtube','W6NZfCO5SIk',1748736000,NULL,'video',NULL,NULL,'Efektet anësore në React.',3),
(144,'Projekt: Todo App me React',    '01:15:00',12,36,'youtube','W6NZfCO5SIk',1748736000,NULL,'video',NULL,NULL,'Aplikacion i plotë Todo List.',4),
-- Course 13: ML (sections 37-39)
(145,'Çfarë është ML dhe AI',         '00:50:00',13,37,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Supervised, unsupervised, reinforcement.',1),
(146,'Numpy dhe Pandas',              '00:55:00',13,37,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Manipulimi i të dhënave me Python.',2),
(147,'Exploratory Data Analysis',     '00:50:00',13,37,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Statistika deskriptive dhe vizualizimi.',3),
(148,'Feature Engineering',           '00:55:00',13,37,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Krijimi dhe selektimi i veçorive.',4),
(149,'Linear Regression',             '01:00:00',13,38,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Modelimi i marrëdhënieve lineare.',1),
(150,'Logistic Regression',           '00:55:00',13,38,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Klasifikimi binar.',2),
(151,'Decision Trees dhe Random Forest','01:00:00',13,38,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Algoritmet tree-based.',3),
(152,'SVM dhe Cross-Validation',      '00:55:00',13,38,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Support Vector Machines.',4),
(153,'K-Means Clustering',            '00:50:00',13,39,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Grupimi i të dhënave pa etiketa.',1),
(154,'PCA dhe Reduktimi i Dimensionit','00:55:00',13,39,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Principal Component Analysis.',2),
(155,'Hyrje në Neural Networks',      '01:00:00',13,39,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Perceptronët dhe backpropagation.',3),
(156,'Keras dhe TensorFlow Basics',   '01:05:00',13,39,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Ndërtimi i rrjetit të parë neural.',4),
-- Course 14: Security (sections 40-42)
(157,'CIA Triad dhe Threats',         '00:45:00',14,40,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Konfidencialiteti, integriteti, disponueshmëria.',1),
(158,'Llojet e Sulmeve Kibernetike',  '00:50:00',14,40,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Malware, phishing, MITM, DDoS.',2),
(159,'Siguria e Rrjetave',            '00:50:00',14,40,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Firewalls, IDS/IPS dhe VPN.',3),
(160,'OWASP Top 10',                  '00:55:00',14,40,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Dobësitë kryesore të aplikacioneve web.',4),
(161,'Kriptografia Simetrike',        '00:50:00',14,41,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'AES dhe algoritmet me çelës simetrik.',1),
(162,'Kriptografia Asimetrike',       '00:55:00',14,41,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'RSA, PKI dhe certifikatat.',2),
(163,'Hash Functions dhe Integrimi',  '00:40:00',14,41,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'SHA-256, MD5 dhe nënshkrimet dixhitale.',3),
(164,'TLS/SSL dhe HTTPS',             '00:45:00',14,41,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Komunikimi i kriptuar në web.',4),
(165,'Reconnaissance dhe OSINT',      '00:55:00',14,42,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Mbledhja e informacionit publik.',1),
(166,'Scanning me Nmap',              '01:00:00',14,42,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Port scanning dhe service enumeration.',2),
(167,'Exploitation me Metasploit',    '01:00:00',14,42,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Penetration testing framework.',3),
(168,'Raportet e Penetrimit',         '00:45:00',14,42,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Dokumentimi i gjetjeve.',4),
-- Course 15: English (sections 43-45)
(169,'Email-et Profesionale',         '00:45:00',15,43,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Struktura e email-it formal.',1),
(170,'Raportimi Teknik',              '00:50:00',15,43,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Shkrimi i raporteve teknike.',2),
(171,'CV dhe Cover Letter',           '00:45:00',15,43,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Dokumentet e aplikimit për punë.',3),
(172,'LinkedIn Profili',              '00:35:00',15,43,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Ndërtimi i profilit profesional.',4),
(173,'Prezantimi Akademik',           '00:50:00',15,44,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Struktura e prezantimit të mirë.',1),
(174,'Diskutimi dhe Debati',          '00:45:00',15,44,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Arumentimi dhe kundërarumentimi.',2),
(175,'Q&A Sessions',                  '00:40:00',15,44,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Pyetje dhe përgjigje efektive.',3),
(176,'Intervista e Punës',            '00:55:00',15,44,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Praktikim i intervistave.',4),
(177,'Terminologjia IT në Anglisht',  '00:45:00',15,45,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Fjalori teknik i IT.',1),
(178,'Terminologjia e Biznesit',      '00:45:00',15,45,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Termat e biznesit dhe financës.',2),
(179,'Akademiku: Citimet dhe Burimi', '00:40:00',15,45,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'APA, MLA dhe citimet akademike.',3),
(180,'Projekt Final: Prezantim',      '01:00:00',15,45,'youtube','rfscVS0vtbw',1748736000,NULL,'video',NULL,NULL,'Prezantim i plotë 10 minutësh.',4);

-- ------------------------------------------------------------
-- 6. Enrollments
-- ------------------------------------------------------------
INSERT INTO `enrol` (`id`,`user_id`,`course_id`,`date_added`,`last_modified`) VALUES
(1,  7,  1, 1740787200, NULL),
(2,  7,  4, 1740787200, NULL),
(3,  7,  2, 1743465600, NULL),
(4,  8,  1, 1740787200, NULL),
(5,  8,  5, 1743465600, NULL),
(6,  8,  9, 1746057600, NULL),
(7,  9,  3, 1743465600, NULL),
(8,  9,  4, 1743465600, NULL),
(9,  9, 12, 1746057600, NULL),
(10, 10, 1, 1746057600, NULL),
(11, 10, 7, 1746057600, NULL),
(12, 10,15, 1748736000, NULL),
(13, 11, 2, 1746057600, NULL),
(14, 11, 3, 1746057600, NULL),
(15, 11,13, 1748736000, NULL),
(16, 12, 4, 1746057600, NULL),
(17, 12, 6, 1746057600, NULL),
(18, 12, 9, 1748736000, NULL),
(19, 13, 5, 1748736000, NULL),
(20, 13,10, 1748736000, NULL),
(21, 14, 1, 1748736000, NULL),
(22, 14,14, 1748736000, NULL);

-- ------------------------------------------------------------
-- 7. Payments (for paid enrollments)
-- ------------------------------------------------------------
INSERT INTO `payment` (`id`,`user_id`,`payment_type`,`course_id`,`amount`,`date_added`,`last_modified`,`admin_revenue`,`instructor_revenue`,`instructor_payment_status`) VALUES
(1,  7,  'stripe',  2, 29.00, 1743465600, NULL, '10.44', '18.56', 0),
(2,  8,  'stripe',  5, 24.00, 1743465600, NULL,  '8.64', '15.36', 0),
(3,  8,  'paypal',  9, 34.00, 1746057600, NULL, '12.24', '21.76', 0),
(4,  9,  'stripe',  3, 29.99, 1743465600, NULL, '10.80', '19.19', 0),
(5,  9,  'stripe', 12, 34.00, 1746057600, NULL, '12.24', '21.76', 0),
(6, 11,  'stripe',  2, 29.00, 1746057600, NULL, '10.44', '18.56', 0),
(7, 11,  'paypal',  3, 29.99, 1746057600, NULL, '10.80', '19.19', 0),
(8, 11,  'stripe', 13, 79.99, 1748736000, NULL, '28.80', '51.19', 0),
(9, 12,  'stripe',  9, 34.00, 1748736000, NULL, '12.24', '21.76', 0),
(10,13,  'stripe',  5, 24.00, 1748736000, NULL,  '8.64', '15.36', 0),
(11,13,  'paypal', 10, 39.00, 1748736000, NULL, '14.04', '24.96', 0),
(12,14,  'stripe', 14, 59.99, 1748736000, NULL, '21.60', '38.39', 0);

-- ------------------------------------------------------------
-- 8. Ratings  (courses 1-10 get 3-5 reviews each)
-- ------------------------------------------------------------
INSERT INTO `rating` (`id`,`rating`,`user_id`,`ratable_id`,`ratable_type`,`date_added`,`last_modified`,`review`) VALUES
-- Course 1
(1,  5, 7,  1, 'course', 1743465600, NULL, 'Kurs fantastic! Mësova Python nga zero brenda katër javësh. Profesori e shpjegon çdo gjë shumë qartë.'),
(2,  5, 8,  1, 'course', 1743465600, NULL, 'Material i shkëlqyer, ushtrimet praktike janë të mrekullueshme. E rekomandoj fort!'),
(3,  4,10,  1, 'course', 1746057600, NULL, 'Kurs i mirë për fillestarë. Do të doja pak më shumë projekte praktike.'),
(4, 14,21,  1, 'course', 1748736000, NULL, 'E papritur sa mirë është kjo platformë. Kursi i Python është i nivelit universitar.'),
-- Course 2
(5,  5, 7,  2, 'course', 1746057600, NULL, 'Tani di të bëj faqe web dinamike. PHP dhe MySQL janë bërë hobi im!'),
(6,  4,11,  2, 'course', 1748736000, NULL, 'Kurs shumë praktik. Projekti final ishte sfidues por mësova shumë.'),
-- Course 3
(7,  5, 9,  3, 'course', 1746057600, NULL, 'SQL nuk ishte kurrë kaq i qartë. Shembujt janë shumë realë dhe të dobishëm.'),
(8,  5,11,  3, 'course', 1748736000, NULL, 'Pas këtij kursi, punëdhënësi im u habitur nga njohuritë e mia SQL. Faleminderit!'),
-- Course 4
(9,  5,12,  4, 'course', 1748736000, NULL, 'Matematika Diskrete ishe djalli për mua, por kursi e bëri kaq të kuptueshme!'),
(10, 4, 9,  4, 'course', 1746057600, NULL, 'Material i plotë. Grafet dhe logjika janë shpjeguar shumë bukur.'),
-- Course 5
(11, 5, 8,  5, 'course', 1746057600, NULL, 'R dhe ggplot2 janë bukurisht të shpjeguara. Tani bëj analiza statistikore vetë.'),
(12, 4,13,  5, 'course', 1748736000, NULL, 'Kurs i mirëmenduar. Modelet statistikore ishin sfidë por u arrita.'),
-- Course 9
(13, 5, 8,  9, 'course', 1748736000, NULL, 'Menaxhimi i biznesit ishte kaq abstrakt, por tani kuptoj çdo gjë nga praktika.'),
(14, 4,12,  9, 'course', 1748736000, NULL, 'Lidershipi strategjik - tema ime e preferuar! Kurs i shkëlqyer.'),
-- Course 10
(15, 5,13, 10, 'course', 1748736000, NULL, 'Njohuritë e Google Analytics dhe SEO janë applicueshme direkt. 5 yje pa hezitim!'),
-- Instructor ratings
(16, 5, 7,  2, 'instructor', 1746057600, NULL, 'Prof. Artan shpjegon me durim dhe qartësi të jashtëzakonshme.'),
(17, 5, 9,  3, 'instructor', 1746057600, NULL, 'Dr. Besarta është shumë profesionale dhe e aksesueshme.'),
(18, 5, 8,  4, 'instructor', 1743465600, NULL, 'Prof. Driton ka talent të rrallë pedagogjik.'),
(19, 5,13,  6, 'instructor', 1748736000, NULL, 'Prof. Mentor e bën çdo mësim interesant dhe praktik.');

-- ------------------------------------------------------------
-- 9. Update Frontend Settings
-- ------------------------------------------------------------
UPDATE `frontend_settings` SET `value` = 'Mëso. Zhvillohu. Shkelq.' WHERE `key` = 'banner_title';
UPDATE `frontend_settings` SET `value` = 'Platforma akademike e Fakultetit — kurse nga profesorë ekspertë, akses i pakufizuar 24/7.' WHERE `key` = 'banner_sub_title';

-- ------------------------------------------------------------
-- 10. Update System Settings
-- ------------------------------------------------------------
UPDATE `settings` SET `value` = 'Akademia' WHERE `key` = 'system_name';
UPDATE `settings` SET `value` = 'Akademia' WHERE `key` = 'system_title';
UPDATE `settings` SET `value` = 'Akademia - Platforma Akademike' WHERE `key` = 'slogan';

SET FOREIGN_KEY_CHECKS = 1;
COMMIT;
