-- 데이터베이스 선택
USE smartfarm;

DROP TABLE IF EXISTS sensor_logs;

-- 적정 기준 테이블과 연동된 실시간 센서 로그 테이블
CREATE TABLE sensor_logs (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    plant_id INT NOT NULL COMMENT '연동된 식물 고유 번호 (plant_standards 테이블 참조)',
    device_id VARCHAR(50) NOT NULL COMMENT '기기 고유 식별자 (예: RASP_001)',
    measured_at DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '데이터 수집 시간',
    temperature FLOAT COMMENT '현재 대기 온도',
    humidity FLOAT COMMENT '현재 대기 습도',
    soil_moisture FLOAT COMMENT '현재 토양 수분',
    is_synced TINYINT(1) DEFAULT 0 COMMENT '서버 동기화 여부 (0: 미동기, 1: 완료)',
    
    -- [핵심] 외래키 설정: 두 테이블을 논리적으로 연결합니다.
    CONSTRAINT fk_plant_id FOREIGN KEY (plant_id) REFERENCES plant_standards(plant_id)
    ON DELETE CASCADE ON UPDATE CASCADE,
    
    -- 성능 최적화를 위한 인덱스
    INDEX idx_measured_at (measured_at),
    INDEX idx_is_synced (is_synced)
) COMMENT='적정 생장 기준과 연동된 실시간 센서 측정 로그';

-- 테스트 데이터(식물 번호 1번인 스위트 바질과 연동)
-- 주의: plant_standards에 데이터가 먼저 들어있어야 1번을 참조할 수 있습니다.
INSERT INTO sensor_logs (plant_id, device_id, temperature, humidity, soil_moisture)
VALUES (1, 'RASP_001', 25.0, 60.0, 60.0);

-- 연동 결과 확인 (JOIN 쿼리 예시)
-- 실제 프로그램 구동 시에는 아래와 같이 두 테이블을 합쳐서 비교하게 됩니다.
SELECT 
    L.measured_at, 
    S.plant_name, 
    L.temperature AS '현재 온도', 
    S.target_temp_min AS '최소 기준', 
    S.target_temp_max AS '최대 기준'
FROM sensor_logs L
JOIN plant_standards S ON L.plant_id = S.plant_id
ORDER BY L.measured_at DESC;