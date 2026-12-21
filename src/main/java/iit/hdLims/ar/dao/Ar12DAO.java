package iit.hdLims.ar.dao;

import iit.hdLims.ar.vo.ArReqCmtVO;
import iit.hdLims.util.CommonUtil;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Ar12DAO extends EgovAbstractMapper {

	/**
	 * @Method selectReqCmt
	 * @Date 2016. 5. 17.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 분석의견 조회
	 * @return ArReqCmtVO
	 */
	public ArReqCmtVO selectReqCmt(EgovMap egovMap){
		return (ArReqCmtVO) CommonUtil.mapToObject(selectOne("ar12.selectReqCmt", egovMap), ArReqCmtVO.class);
	}

	/**
	 * @Method saveReqCmt
	 * @Date 2016. 5. 17.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 분석의견 저장
	 * @return void
	 */
	public void saveReqCmt(EgovMap egovMap){
		update("ar12.saveReqCmt", egovMap);
	}

	/**
	 * @Method rejectInputReqSum
	 * @Date 2016. 5. 17.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 결과취합 반려(항목)
	 * @return void
	 */
	public void rejectInputReqItmSum(EgovMap egovMap){
		update("ar12.rejectInputReqItmSum", egovMap);
	}

	/**
	 * @Method rejectInputReqSmpSum
	 * @Date 2016. 5. 17.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 결과취합 반려(시료)
	 * @return void
	 */
	public void rejectInputReqSmpSum(EgovMap egovMap){
		update("ar12.rejectInputReqSmpSum", egovMap);
	}

	/**
	 * @Method rejectAppr
	 * @Date 2016. 5. 19.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 결과 결재 반려
	 * @return void
	 */
	public void rejectAppr(EgovMap egovMap){
		update("ar12.rejectInputReqApprDtl", egovMap);
		update("ar12.rejectInputReqAppr", egovMap);
	}

	/**
	 * @Method updateRstApprDtl
	 * @Date 2016. 5. 19.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 결재 현차수 승인
	 * @return void
	 */
	public void updateRstApprDtl(EgovMap egovMap) {
		update("ar12.updateRstApprDtl", egovMap);
	}

	/**
	 * @Method updateRstApprDtlNext
	 * @Date 2016. 5. 19.
	 * @Writter Administrator
	 * @EditHistory
	 * 결재 다음차수 수정
	 * @Discript
	 *
	 * @return void
	 */
	public void updateRstApprDtlNext(EgovMap egovMap) {
		update("ar12.updateRstApprDtlNext", egovMap);
	}

	/**
	 * @Method updateRstAppr
	 * @Date 2016. 5. 19.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 결재완료
	 * @return void
	 */
	public void updateRstAppr(EgovMap egovMap) throws Exception {
		update("ar12.updateRstAppr", egovMap);
	}

	public int selectApprDtlNo(EgovMap egovMap) throws Exception {
		return selectOne("ar12.selectApprDtlNo", egovMap);
	}
	/**
	 * 문자발송
	 */
	public int insertTbSysim500i(EgovMap egovMap) throws Exception {
		return insert("ar12.insertTbSysim500i", egovMap);
	}

	public String selectRsfcSe(EgovMap egovMap) throws Exception {
		return selectOne("ar12.selectRsfcSe", egovMap);
	}


}
