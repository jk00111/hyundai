package iit.hdLims.mn.dao;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;
import iit.hdLims.ar.vo.ArReqVO;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Map;

@Repository
public class MnDAO extends EgovAbstractMapper {

	//메뉴 리스트
	public List<Map<String, Object>> selectAllMenuList(EgovMap egovMap) throws Exception {
		return selectList("mn.selectListAllMenu", egovMap);
	}

    //대리자 수정
    public void updateSubst(EgovMap param) {
        update("mn.updateSubst", param);
    }

	//구매요청 결재 건수 조회
	public Integer selectOmCnfmReqCnt(EgovMap map) throws Exception {
		return selectOne("mn.selectOmCnfmReqCnt", map);
	}

	//균주 결재 건수 조회
	public Integer selecStrinCnfmReqCnt(EgovMap map) throws Exception {
		return selectOne("mn.selecStrinCnfmReqCnt", map);
	}

	//배지 결재 건수 조회
	public Integer selectMdumCnfmReqCnt(EgovMap map) throws Exception {
		return selectOne("mn.selectMdumCnfmReqCnt", map);
	}

	//표준품중간점검 결재 건수 조회
	public Integer selectRfsdCnfmReqCnt(EgovMap map) throws Exception {
		return selectOne("mn.selectRfsdCnfmReqCnt", map);
	}

	//의뢰대기(건)
	public Integer selectReqIngCnt(EgovMap map) throws Exception {
		return selectOne("mn.selectReqIngCnt", map);
	}

	//실험배정(건)
	public Integer selectReqCastCnt(EgovMap map) throws Exception {
		return selectOne("mn.selectReqCastCnt", map);
	}

	//실험항목승인-기책(건)
	public Integer selectItmSkilApprCnt(EgovMap map) throws Exception {
		return selectOne("mn.selectItmSkilApprCnt", map);
	}

	//실험항목승인-품책(건)
	public Integer selectItmQultApprCnt(EgovMap map) throws Exception {
		return selectOne("mn.selectItmQultApprCnt", map);
	}

	//결과입력(건)
	public Integer selectRstIntCnt(EgovMap map) throws Exception {
		return selectOne("mn.selectRstIntCnt", map);
	}

	//결과취합(건)
	public Integer selectRstSumCnt(EgovMap map) throws Exception {
		return selectOne("mn.selectRstSumCnt", map);
	}

	//실험결과승인(건)
	public Integer selectRstApprCnt(EgovMap map) throws Exception {
		return selectOne("mn.selectRstApprCnt", map);
	}

	//비교숙련도 결재건수
	public Integer selectApprCmsk(EgovMap map) throws Exception {
		return selectOne("mn.selectApprCmsk", map);
	}

	//교육관리 결재건수
	public Integer selectApprEdmn(EgovMap map) throws Exception {
		return selectOne("mn.selectApprEdmn", map);
	}

	//직무관리 결재건수
	public Integer selectApprRsfc(EgovMap map) throws Exception {
		return selectOne("mn.selectApprRsfc", map);
	}

	//장비관리 결재건수
	public Integer selectApprIntm(EgovMap map) throws Exception {
		return selectOne("mn.selectApprIntm", map);
	}

	//당일 의뢰대기현황 건수
	public Integer selectTodayReqCnt(EgovMap map) throws Exception {
		return selectOne("mn.selectTodayReqCnt", map);
	}

	//당일 분석진행현황 건수
	public Integer selectAnalysisCnt(EgovMap map) throws Exception {
		return selectOne("mn.selectAnalysisCnt", map);
	}

	//당일 결과지연 건수
	public Integer selectRstLazyCnt(EgovMap map) throws Exception {
		return selectOne("mn.selectRstLazyCnt", map);
	}

	//당일 성적서 발송 건수
	public Integer selectTodayReqCompletCnt(EgovMap map) throws Exception {
		return selectOne("mn.selectTodayReqCompletCnt", map);
	}

	//장비중간점검(건)
	public Integer selectIntmChckCnt(EgovMap map) throws Exception {
		return selectOne("mn.selectIntmChckCnt", map);
	}

	//분석결재반려(건)
	public Integer selectAnalysisRjtCnt(EgovMap map) throws Exception {
		return selectOne("mn.selectAnalysisRjtCnt", map);
	}

	//분석결재완료 카운트
	public Integer selectPopList(EgovMap map) throws Exception {
		return selectOne("mn.selectPopList", map);
	}

	//분석결재완료 목록
	public List<ArReqVO> selectPopListDtl(EgovMap map) throws Exception{
		return selectList("mn.selectPopListDtl", map);
	}

	//분석결재완료 팝업 다시보지않기
	public Integer donePopHidingTodayInArItm(EgovMap map) throws Exception {
		return update("mn.donePopHidingTodayInArItm", map);
	}

	//기안일자 3일 지난 목록 팝업 다시보지않기
	public Integer donePopHidingTodayInArReq(EgovMap map) throws Exception {
		return update("mn.donePopHidingTodayInArReq", map);
	}

	public List<ArReqVO> selectMainPopBecauseThreedaysPastDueDate(EgovMap map) {
		return selectList("mn.selectMainPopBecauseThreedaysPastDueDate", map);
	}

    // 업무 대행 종료
    public void endSubst(EgovMap param) {
        update("mn.endSubst", param);
    }

}
