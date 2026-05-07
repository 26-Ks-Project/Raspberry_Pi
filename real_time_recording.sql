USE smartfarm;

CREATE TABLE IF NOT EXISTS sensor_logs (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    device_id VARCHAR(50) NOT NULL COMMENT '센서 또는 기기 고유 식별자',
    measured_at DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '데이터 측정 시간',
    temperature FLOAT COMMENT '현재 대기 온도',
    humidity FLOAT COMMENT '현재 대기 습도',
    soil_moisture FLOAT COMMENT '현재 토양 수분',
    is_synced TINYINT(1) DEFAULT 0 COMMENT '메인 서버 동기화 여부 (0: 미동기, 1: 동기화 완료)',
    
    -- 검색 및 동기화 작업 속도 향상을 위한 인덱스 추가
    INDEX idx_measured_at (measured_at),
    INDEX idx_is_synced (is_synced)
);

INSERT INTO sensor_logs (device_id, temperature, humidity, soil_moisture)
VALUES 
    ('RASP_001', 25.0, 60.0, 60.0),  -- 완벽한 상태
    ('RASP_001', 25.5, 58.0, 55.0),  -- 온도가 살짝 오르고 수분이 마름
    ('RASP_001', 26.2, 55.0, 50.0);  -- 환풍기나 펌프 가동이 필요한 상태