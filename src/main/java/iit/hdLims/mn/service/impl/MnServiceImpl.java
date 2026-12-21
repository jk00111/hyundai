package iit.hdLims.mn.service.impl;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;
import iit.hdLims.ar.vo.ArReqVO;
import iit.hdLims.mn.dao.MnDAO;
import iit.hdLims.mn.service.MnService;
import iit.hdLims.mn.vo.UserInfoVO;
import iit.hdLims.util.CommonUtil;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;

@Service
public class MnServiceImpl extends EgovAbstractServiceImpl implements MnService {

	private static final Logger log = LogManager.getLogger();

	@Autowired
    private MnDAO mnDAO;

	@Override
	public List<Map<String, Object>> selectAllMenuList(EgovMap egovMap) throws Exception {
		return mnDAO.selectAllMenuList(egovMap);
	}

    @Override
    public UserInfoVO updateSubst(UserInfoVO vo) {
        EgovMap param = CommonUtil.voToEgovMap(vo);
        mnDAO.updateSubst(param);
        return vo;
    }

	@Override
	public EgovMap getMainCounts(EgovMap map) throws Exception {
		EgovMap countMap = new EgovMap();
		countMap.put("omCnfmReqCnt", mnDAO.selectOmCnfmReqCnt(map)); //구매요청 결재(건)
		countMap.put("strinCnfmReqCnt", mnDAO.selecStrinCnfmReqCnt(map)); //균주 결재(건)
		countMap.put("mdumCnfmReqCnt", mnDAO.selectMdumCnfmReqCnt(map));  //배지 결재(건)
		countMap.put("rfsdCnfmReqCnt", mnDAO.selectRfsdCnfmReqCnt(map));  //표준품중간점검 결재(건)
		countMap.put("reqIngCnt", mnDAO.selectReqIngCnt(map)); //의뢰대기(건)
		countMap.put("reqCastCnt", mnDAO.selectReqCastCnt(map)); //실험배정(건)
		countMap.put("itmSkilApprCnt", mnDAO.selectItmSkilApprCnt(map)); //실험항목승인-기책(건)
		countMap.put("itmQultApprCnt", mnDAO.selectItmQultApprCnt(map)); //실험항목승인-품책(건)
		countMap.put("rstIntCnt", mnDAO.selectRstIntCnt(map)); //결과입력(건)
		countMap.put("rstSumCnt", mnDAO.selectRstSumCnt(map)); //결과취합(건)
		countMap.put("rstApprCnt", mnDAO.selectRstApprCnt(map)); //실험결과승인(건)

		countMap.put("cmskApprCnt", mnDAO.selectApprCmsk(map)); //비교숙련도 결재(건)
		countMap.put("edmnApprCnt", mnDAO.selectApprEdmn(map)); //교육관리 결재(건)
		countMap.put("rsfcApprCnt", mnDAO.selectApprRsfc(map)); //직무관리(건)
		countMap.put("intmApprCnt", mnDAO.selectApprIntm(map)); //장비관리 결재(건)

		countMap.put("todayReqCnt", mnDAO.selectTodayReqCnt(map)); //당일 의뢰대기현황(건)
		countMap.put("analysisCnt", mnDAO.selectAnalysisCnt(map)); //당일 분석진행현황(건)
		countMap.put("rstLazyCnt", mnDAO.selectRstLazyCnt(map)); //당일 결과지연(건)
		countMap.put("todayReqCompletCnt", mnDAO.selectTodayReqCompletCnt(map)); //당일 성적서 발송(건)

		countMap.put("intmChckCnt", mnDAO.selectIntmChckCnt(map)); //장비중간점검(건)
		countMap.put("analysisRjtCnt", mnDAO.selectAnalysisRjtCnt(map)); //분석결재반려(건)
		return countMap;
	}

	@Override
	public int selectPopList(EgovMap map) throws Exception{
		int result = 0;
		result += mnDAO.selectPopList(map);
		return result;
	}

	@Override
	public List<ArReqVO> selectPopListDtl(EgovMap map) throws Exception{
		return mnDAO.selectPopListDtl(map);
	}

	@Override
	public int donePopHidingTodayInArItm(EgovMap map) throws Exception{
		int result = 0;
		result += mnDAO.donePopHidingTodayInArItm(map);
		return result;
	}

	@Override
	public int donePopHidingTodayInArReq(EgovMap map) throws Exception{
		int result = 0;
		result += mnDAO.donePopHidingTodayInArReq(map);
		return result;
	}

	@Override
	public List<ArReqVO> selectMainPopBecauseThreedaysPastDueDate(EgovMap map)
			throws Exception {
		return mnDAO.selectMainPopBecauseThreedaysPastDueDate(map);
	}

    @Override
    public UserInfoVO endSubst(UserInfoVO vo) {
        EgovMap param = CommonUtil.voToEgovMap(vo);
        mnDAO.endSubst(param);
        return vo;
    }
}
