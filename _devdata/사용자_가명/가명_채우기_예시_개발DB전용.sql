-- ============================================================
-- 개발 DB 전용. 운영 DB에서 실행하지 말 것.
-- 사용자 이름이 비어 있는 행에 가명을 순서대로 채우는 예시.
--
-- 테이블 이름(SM_USER), 컬럼(USER_NM), 조건(USER_NM IS NULL)은 예시다.
-- LIMS 화면은 사용자 이름을 SM_USER_VIEW(뷰)에서 읽으므로,
-- 이름이 비어 있는 원인이 SM_USER인지 그룹웨어 쪽 테이블(DRMONE_USER 등)인지
-- 먼저 확인하고 대상 테이블을 맞춰서 쓴다.
-- 이름은 50개라서 빈 행이 50개를 넘으면 넘는 행은 채워지지 않는다.
-- ============================================================

MERGE INTO SM_USER T
USING (
    SELECT U.USER_ID, N.NM
      FROM (SELECT USER_ID, ROW_NUMBER() OVER (ORDER BY USER_ID) AS RN
              FROM SM_USER
             WHERE USER_NM IS NULL) U
      JOIN (SELECT ROWNUM AS RN, COLUMN_VALUE AS NM
              FROM TABLE(SYS.ODCIVARCHAR2LIST(
                   '강민준','김서연','이도윤','박지우','최하준','정서윤','조시우','윤하은','장주원','임지호',
                   '한예준','오수아','서건우','신지안','권우진','황다은','안선우','송채원','전유준','홍지유',
                   '고연우','문소율','양정우','손예린','배승현','백수빈','허민재','유지민','남준서','심하린',
                   '노도현','하윤서','곽지환','성나은','차은우','주가은','우현우','구예은','민태윤','류서아',
                   '나시윤','진유나','지승우','엄채은','채민성','원다인','천재윤','방소연','공지훈','현아린'))) N
        ON U.RN = N.RN
) S
ON (T.USER_ID = S.USER_ID)
WHEN MATCHED THEN UPDATE SET T.USER_NM = S.NM;
