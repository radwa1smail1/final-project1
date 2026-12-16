create database HajjUmrahDB;


USE HajjUmrahDB;
GO
--اول تحليل نعرف منه عدد الحجاج والمعتمرين في كل سنه ونقارن بين الحج و العمره

-- 1. Total Pilgrims
SELECT COUNT(*) AS Total_Pilgrims
FROM Pilgrims;

-- 2. Total Countries
SELECT COUNT(*) AS Total_Countries
FROM Countries;

-- 3. Total Seasons
SELECT COUNT(*) AS Total_Seasons
FROM Seasons;

-- 4. Average Age
SELECT AVG(age) AS Average_Age
FROM Pilgrims;

-- 5. Average Stay Days
SELECT AVG(CAST(stay_days AS FLOAT)) AS Average_Stay_Days
FROM Pilgrims;

--تاني تحليل هانحسب عدد الحجاج و المعتمرين في كل سنه مع توضيح نوع الرحله
SELECT
    Seasons.year,
    Seasons.pilgrimage_type,
    COUNT(Pilgrims.pilgrim_id) AS Total_Pilgrims
FROM Pilgrims
INNER JOIN Seasons
    ON Pilgrims.season_id = Seasons.season_id
GROUP BY
    Seasons.year,
    Seasons.pilgrimage_type
ORDER BY
    Seasons.year,
    Seasons.pilgrimage_type;

    --تالت تحليل نعرف منه عدد الحجاج و المعتمرين من كل دوله وبنحدد الترتيب يكون تنازلي من اكتر دوله لاقل دوله

    SELECT
    Countries.country_name,
    COUNT(Pilgrims.pilgrim_id) AS Total_Pilgrims
FROM Pilgrims
INNER JOIN Countries
    ON Pilgrims.country_id = Countries.country_id
GROUP BY
    Countries.country_name
ORDER BY
    Total_Pilgrims DESC;

    --التحليل الرابع هانشوف توزيع الحجاج و المعتمرين حسب النوع 
SELECT
    gender,
    COUNT(pilgrim_id) AS Total_Pilgrims
FROM Pilgrims
GROUP BY gender
ORDER BY Total_Pilgrims DESC;

--التحليل الخامس عايزين نعرف توزيع المعتمرين والحجاج حسب الفئات العمريه 

SELECT
    CASE
        WHEN age < 20 THEN 'Under 20'
        WHEN age < 30 THEN '20-29'
        WHEN age < 40 THEN '30-39'
        WHEN age < 50 THEN '40-49'
        WHEN age < 60 THEN '50-59'
        ELSE '60+'
    END AS Age_Group,
    COUNT(pilgrim_id) AS Total_Pilgrims
FROM Pilgrims
WHERE age IS NOT NULL
GROUP BY
    CASE
        WHEN age < 20 THEN 'Under 20'
        WHEN age < 30 THEN '20-29'
        WHEN age < 40 THEN '30-39'
        WHEN age < 50 THEN '40-49'
        WHEN age < 60 THEN '50-59'
        ELSE '60+'
    END
ORDER BY Age_Group;

--التحليل السادس هانعرف الحجاج و المعتمرين بيوصلوا باستخدام انهي وسيله نقل 

SELECT
    arrival_mode,
    COUNT(pilgrim_id) AS Total_Pilgrims
FROM Pilgrims
GROUP BY arrival_mode
ORDER BY Total_Pilgrims DESC;

--التحليل السابع هانقارن بين متوسط مده الاقامه للحجاج والمعتمرين 

SELECT
    Seasons.pilgrimage_type,
    AVG(CAST(Pilgrims.stay_days AS FLOAT)) AS Average_Stay_Days
FROM Pilgrims
INNER JOIN Seasons
    ON Pilgrims.season_id = Seasons.season_id
GROUP BY
    Seasons.pilgrimage_type;

    --التحليل التامن هانعرف ايه اكتر اماكن الاقامه الي الحجاج و المعتمرين بيستخدموها 
    SELECT
    accommodation_type,
    COUNT(booking_id) AS Total_Bookings
FROM Accommodation
GROUP BY accommodation_type
ORDER BY Total_Bookings DESC;

--التحليل التاسع عايزين نعرف منه متوسط عدد الليالي لكل نوع اقامه 

SELECT
    accommodation_type,
    AVG(nights) AS Average_Nights
FROM Accommodation
GROUP BY accommodation_type
ORDER BY Average_Nights DESC;

--التحليل العاشر هانعرف منه متوسط التقييم للخدمات 

SELECT
    service_type,
    COUNT(service_id) AS Total_Service_Records,
    AVG(rating) AS Average_Rating
FROM Services
GROUP BY service_type
ORDER BY Average_Rating DESC;

--  التحليل ال11 هانعرف كل موقع تمت زيارته كام مره وايه اكتر المواقع زياره وايه اقلها زيارة

SELECT
    Sites.site_en,
    Sites.site_ar,
    COUNT(Site_Visits.visit_id) AS Total_Visits
FROM Site_Visits
INNER JOIN Sites
    ON Site_Visits.site_id = Sites.site_id
GROUP BY
    Sites.site_en,
    Sites.site_ar
ORDER BY Total_Visits DESC;


--التحليل ال12 هانعرف منه متوسط وقت الانتظار في كل موقع علشان نفهم المواقع الي فيها وقت انتظار اطول 

SELECT
    Sites.site_en,
    Sites.site_ar,
    AVG(Site_Visits.waiting_minutes) AS Average_Waiting_Minutes
FROM Site_Visits
INNER JOIN Sites
    ON Site_Visits.site_id = Sites.site_id
GROUP BY
    Sites.site_en,
    Sites.site_ar
ORDER BY Average_Waiting_Minutes DESC;

--التحليل13 هانشوف هل متوسط وقت الانتظار مختلف بين الحجاج والمعتمرين 

SELECT
    Seasons.pilgrimage_type,
    AVG(Site_Visits.waiting_minutes) AS Average_Waiting_Minutes
FROM Site_Visits
INNER JOIN Pilgrims
    ON Site_Visits.pilgrim_id = Pilgrims.pilgrim_id
INNER JOIN Seasons
    ON Pilgrims.season_id = Seasons.season_id
GROUP BY
    Seasons.pilgrimage_type
ORDER BY Average_Waiting_Minutes DESC;

--التحليل 14 هانربط فيه جدول الخدمات بجدول الحجاج والمعتمرين علشان نعرف هل تقييم الخدمات مختلف بين الحج والعمرة 

SELECT
    Seasons.pilgrimage_type,
    COUNT(Services.service_id) AS Total_Service_Records,
    AVG(Services.rating) AS Average_Rating
FROM Services
INNER JOIN Pilgrims
    ON Services.pilgrim_id = Pilgrims.pilgrim_id
INNER JOIN Seasons
    ON Pilgrims.season_id = Seasons.season_id
GROUP BY
    Seasons.pilgrimage_type
ORDER BY Average_Rating DESC;

--التحليل 15 هانشوف هل تقييم خدمه النقل مثلا مختلف عند الحجاج عن المعتمرين وهل تقييم الطعام مختلف 

SELECT
    Seasons.pilgrimage_type,
    Services.service_type,
    COUNT(Services.service_id) AS Total_Records,
    AVG(Services.rating) AS Average_Rating
FROM Services
INNER JOIN Pilgrims
    ON Services.pilgrim_id = Pilgrims.pilgrim_id
INNER JOIN Seasons
    ON Pilgrims.season_id = Seasons.season_id
GROUP BY
    Seasons.pilgrimage_type,
    Services.service_type
ORDER BY
    Services.service_type,
    Average_Rating DESC;

    --التحليل 16 مطلوب  هنحلل وسائل النقل حسب السنه ونوع الرحله

    SELECT
    Seasons.year,
    Seasons.pilgrimage_type,
    Pilgrims.arrival_mode,
    COUNT(Pilgrims.pilgrim_id) AS Total_Pilgrims
FROM Pilgrims
INNER JOIN Seasons
    ON Pilgrims.season_id = Seasons.season_id
GROUP BY
    Seasons.year,
    Seasons.pilgrimage_type,
    Pilgrims.arrival_mode
ORDER BY
    Seasons.year,
    Seasons.pilgrimage_type,
    Total_Pilgrims DESC;

  

  --التحليل17 والاخير هانقارن التركيبه العمريه والنوع بين الحجاج والمعتمرين 

  SELECT
    Seasons.pilgrimage_type,
    Pilgrims.gender,
    CASE
        WHEN Pilgrims.age < 20 THEN 'Under 20'
        WHEN Pilgrims.age < 30 THEN '20-29'
        WHEN Pilgrims.age < 40 THEN '30-39'
        WHEN Pilgrims.age < 50 THEN '40-49'
        WHEN Pilgrims.age < 60 THEN '50-59'
        WHEN Pilgrims.age >= 60 THEN '60+'
        ELSE 'Unknown'
    END AS Age_Group,
    COUNT(Pilgrims.pilgrim_id) AS Total_Pilgrims
FROM Pilgrims
INNER JOIN Seasons
    ON Pilgrims.season_id = Seasons.season_id
GROUP BY
    Seasons.pilgrimage_type,
    Pilgrims.gender,
    CASE
        WHEN Pilgrims.age < 20 THEN 'Under 20'
        WHEN Pilgrims.age < 30 THEN '20-29'
        WHEN Pilgrims.age < 40 THEN '30-39'
        WHEN Pilgrims.age < 50 THEN '40-49'
        WHEN Pilgrims.age < 60 THEN '50-59'
        WHEN Pilgrims.age >= 60 THEN '60+'
        ELSE 'Unknown'
    END
ORDER BY
    Seasons.pilgrimage_type,
    Age_Group,
    Pilgrims.gender;
