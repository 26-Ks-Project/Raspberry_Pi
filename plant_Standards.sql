USE smartfarm;

/* -- 기존 테이블이 있다면 초기화
DROP TABLE IF EXISTS plant_standards; */

-- 적정 데이터(기준값) 테이블 생성
CREATE TABLE plant_standards (
    plant_id INT AUTO_INCREMENT PRIMARY KEY,
    plant_name VARCHAR(50) NOT NULL COMMENT '식물명',
    target_temp_min FLOAT NOT NULL COMMENT '최소 적정 온도',
    target_temp_max FLOAT NOT NULL COMMENT '최대 적정 온도',
    target_humid_min FLOAT NOT NULL COMMENT '최소 적정 대기 습도',
    target_humid_max FLOAT NOT NULL COMMENT '최대 적정 대기 습도',
    target_moist_min FLOAT NOT NULL COMMENT '최소 적정 토양 수분 (생존 하한선)',
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '최근 기준 수정 시간'
);

-- 스위트 바질의 생장 적정 데이터
INSERT INTO plant_standards
    (plant_name, target_temp_min, target_temp_max, target_humid_min, target_humid_max, target_moist_min)
VALUES ('Sweet Basil', 20.0, 30.0, 50.0, 70.0, 50.0);

-- 시스템 확장(신규 작물 등록)을 위한 INSERT 쿼리 템플릿
/*INSERT INTO plant_standards
    (plant_name, target_temp_min, target_temp_max, target_humid_min, target_humid_max, target_moist_min)
VALUES ('식물명', 최소온도, 최대온도, 최소습도, 최대습도, 최소토양수분);*/

-- 생성된 데이터 확인
SELECT * FROM plant_standards;

SELECT * FROM plant_Standards
WHERE plant_name = 'Sweet Basil';