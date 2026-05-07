import time
import pymysql
# import Adafruit_DHT 등 기존 센서 라이브러리 (생략)

# 1. MySQL 데이터베이스 연결 설정
# 라즈베리파이에서 접속할 DB 정보를 입력합니다.
conn = pymysql.connect(
    host='172.30.1.5',    # DB가 다른 컴퓨터에 있다면 해당 IP 주소 입력
    user='root',         # MySQL 계정 이름
    password='root',   # MySQL 비밀번호
    db='smartfarm',      # 사용할 데이터베이스 이름
    charset='utf8'
)
cursor = conn.cursor()

def insert_sensor_log(temp, humid, moist):
    """측정된 센서 값을 DB에 삽입하는 함수"""
    try:
        # DB에 데이터를 넣는 SQL 쿼리문 (%s 자리에 변수가 들어갑니다)
        sql = """
            INSERT INTO sensor_logs (temperature, humidity, soil_moisture)
            VALUES (%s, %s, %s)
        """
        # 쿼리 실행 및 저장(commit)
        cursor.execute(sql, (temp, humid, moist))
        conn.commit()
        print(f"[DB 저장 완료] 온도: {temp}°C, 습도: {humid}%, 토양 수분: {moist}%")
    
    except Exception as e:
        print(f"[DB 저장 에러] {e}")
        conn.rollback() # 에러 발생 시 원상 복구

def control_and_log_smartfarm():
    """메인 무한 루프: 측정 -> 제어 -> DB 저장"""
    while True:
        # 1. 센서 값 읽어오기 (가상의 함수)
        # curr_temp, curr_humid, curr_moist = read_sensors()
        
        # 임시 테스트용 가상 데이터
        curr_temp = 25.5
        curr_humid = 60.0
        curr_moist = 45.0
        
        # 2. 기기 제어 로직 (앞선 답변의 펌프/팬 가동 로직)
        # ... (생략) ...

        # 3. DB에 현재 상태 누적 저장하기 (새로 추가된 핵심 부분!)
        insert_sensor_log(curr_temp, curr_humid, curr_moist)

        # 4. 다음 측정까지 대기 (예: 10분 = 600초)
        time.sleep(600) 

if __name__ == '__main__':
    try:
        control_and_log_smartfarm()
    except KeyboardInterrupt:
        # 프로그램이 종료될 때 DB 연결을 깔끔하게 닫아줍니다.
        print("프로그램을 종료합니다.")
        conn.close()