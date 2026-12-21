package iit.hdLims.ar.dao;

import iit.hdLims.ar.vo.ArItmVO;
import iit.hdLims.ar.vo.ArReqVO;
import iit.hdLims.ar.vo.ArSmpVO;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Ar09DAO extends EgovAbstractMapper {

	/**
	 * @Method selectListArReq
	 * @Date 2016. 5. 10.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 결과입력 의뢰 목록 조회
	 * @return List<ArReqVO>
	 */
	public List<ArReqVO> selectListInputReq(EgovMap map) throws Exception {
		return selectList("ar09.selectListInputReq", map);
	}

	/**
	 * @Method selectListArSmp
	 * @Date 2016. 5. 10.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 결과입력 의뢰 시료 정보 조회
	 * @return List<ArSmpVO>
	 */
	public List<ArSmpVO> selectListInputSmp(EgovMap map) throws Exception {
		return selectList("ar09.selectListInputSmp", map);
	}

	/**
	 * @Method selectListArItm
	 * @Date 2016. 4. 29.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 결과입력 의뢰 시료 시험항목 조회
	 * @return List<ArSmpVO>
	 */
	public List<ArItmVO> selectListInputItm(EgovMap map) throws Exception {
		return selectList("ar09.selectListInputItm", map);
	}

	/**
	 * @Method selectListItmReptit
	 * @Date 2016. 5. 11.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 반복실험결과 목록 조회
	 * @return List<ArItmVO>
	 */
	public List<ArItmVO> selectListItmReptit(EgovMap map) throws Exception {
		return selectList("ar09.selectListItmReptit", map);
	}

	/**
	 * @Method saveResultInputItm
	 * @Date 2016. 5. 12.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 결과입력저장
	 * @return void
	 */
	public void updateRstInt(EgovMap egovMap) {
		update("ar09.updateRstInt", egovMap);
	}


	/**
	 * @Method updateRstIntItmCheck
	 * @Date 2016. 5. 18.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 결과입력 항목 확인
	 * @return void
	 */
	public void updateRstIntItmCheck(EgovMap egovMap) {
		update("ar09.updateRstIntItmCheck", egovMap);
	}

	/**
	 * @Method selectRstIntJdgCnt
	 * @Date 2016. 5. 18.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 시험항목 판정 완료 건수 확인
	 * @return Integer
	 */
	public Integer selectRstIntJdgCnt(EgovMap egovMap) {
		return selectOne("ar09.selectRstIntJdgCnt", egovMap);
	}

	/**
	 * @Method selectRstCnfmCnt
	 * @Date 2016. 5. 16.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 결과 미확인 건수 확인
	 * @return Integer
	 */
	public Integer selectRstCnfmCnt(EgovMap egovMap) {
		return selectOne("ar09.selectRstCnfmCnt", egovMap);
	}


	/**
	 * @Method insertRstInputAppr
	 * @Date 2016. 5. 16.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 결과입력 결재
	 * @return void
	 */
	public Integer insertRstInputAppr(EgovMap egovMap) {
		insert("ar09.insertRstInputAppr", egovMap);
		insert("ar09.insertRstInputApprDtl", egovMap);

		Integer apprId = (Integer) egovMap.get("apprId");

		return apprId;
	}

	/**
	 * @Method insertItmReptit
	 * @Date 2016. 5. 16.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 반복실험결과 저장(저장시 해당 결과입력 시험항목 수정)
	 * @return void
	 */
	public void insertItmReptit(EgovMap egovMap) {
		delete("ar09.deleteItmReptit", egovMap);
		insert("ar09.insertItmReptit", egovMap);
		update("ar09.updateInputItmReptit", egovMap);
	}

	/**
	 * @Method updateSmpJdg
	 * @Date 2016. 5. 17.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 시료판정
	 * 해당 시료의 시험항목중 판정이 끝나지 않은 항목이 있으면 NULL
	 * 해당 시료의 시험항목중 판정이 모두 적합이면 적합이고 아니면 부적합
	 * @return void
	 */
	public void updateSmpJdg(EgovMap egovMap){
		update("ar09.updateSmpJdg", egovMap);
	}

	/**
	 * @Method updateRstIntReJect
	 * @Date 2016. 5. 18.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 결과입력 반려
	 * @return void
	 */
	public void updateRstIntReJect(EgovMap egovMap){
		update("ar09.updateRstIntReJect", egovMap);
	}

	/**
	 * @Method selectListRstIntStats
	 * @Date 2016. 5. 18.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 결과입력 담당자별 진행상황
	 * @return List<ArItmVO>
	 */
	public List<ArItmVO> selectListRstIntStats(EgovMap egovMap) {
		return selectList("ar09.selectListRstIntStats", egovMap);
	}

	/**
	 * @Method selectRstReJectCnt
	 * @Date 2016. 5. 18.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 결과입력 반려 완료 체크
	 * @return Integer
	 */
	public Integer selectRstReJectCnt(EgovMap egovMap) {
		return selectOne("ar09.selectRstReJectCnt", egovMap);
	}

	/**
	 * @Method selectRstIntSmpJdgCnt
	 * @Date 2022. 4. 5.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 부적합 시료가 있는지 조회
	 * @return Integer
	 */
	public Integer selectRstIntSmpJdgCnt(EgovMap egovMap) {
		return selectOne("ar09.selectRstIntSmpJdgCnt", egovMap);
	}

	/**
	 * @Method selectManagtCmtCnt
	 * @Date 2022. 4. 5.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 조치사항 입력 안됐는지 조회
	 * @return Integer
	 */
	public Integer selectManagtCmtCnt(EgovMap egovMap) {
		return selectOne("ar09.selectManagtCmtCnt", egovMap);
	}
}
