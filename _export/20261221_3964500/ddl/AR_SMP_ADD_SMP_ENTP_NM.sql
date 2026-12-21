-- 시료정보 그리드 업체명(SMP_ENTP_NM) 컬럼 추가용 DDL
-- 관련 커밋: 3964500 시료정보 그리드에 업체명(SMP_ENTP_NM) 컬럼 추가
-- 소스 배포 전에 DB에 먼저 적용해야 한다. (미적용 시 시료 조회·저장 SQL이 ORA-00904로 실패)

ALTER TABLE AR_SMP ADD (SMP_ENTP_NM VARCHAR2(200));

COMMENT ON COLUMN AR_SMP.SMP_ENTP_NM IS '시료 업체명';
