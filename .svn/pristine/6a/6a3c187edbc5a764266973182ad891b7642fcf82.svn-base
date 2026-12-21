package iit.hdLims.ar.service.impl;

import iit.hdLims.ar.dao.Ar01DAO;
import iit.hdLims.ar.dao.Ar12DAO;
import iit.hdLims.ar.dao.Ar13DAO;
import iit.hdLims.ar.service.Ar13Service;
import iit.hdLims.ar.vo.ArApprVO;
import iit.hdLims.ar.vo.ArReqVO;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Ar13ServiceImpl extends EgovAbstractServiceImpl implements Ar13Service {

	@Autowired
	private Ar01DAO ar01DAO;

	@Autowired
	private Ar12DAO ar12DAO;

	@Autowired
	private Ar13DAO ar13DAO;

	@Override
	public List<ArReqVO> selectListApprReq(EgovMap egovMap) throws Exception {
		return ar13DAO.selectListApprReq(egovMap);
	}

	@Override
	public List<ArApprVO> selectListRstApprDtl(EgovMap egovMap) throws Exception {
		return ar13DAO.selectListRstApprDtl(egovMap);
	}

	@Override
	public int updateRstAppr(EgovMap egovMap) throws Exception {
		if(egovMap.get("apprNo") == null && egovMap.get("apprDtlCount") == null)
			return 0;

		int apprNo = Integer.parseInt(egovMap.get("apprNo").toString());
		int apprDtlCount = Integer.parseInt(egovMap.get("apprDtlCount").toString());
		//결재순서확인
		int sApprNo = ar12DAO.selectApprDtlNo(egovMap);
		int value = 0;

		if(apprNo == sApprNo) {
			ar12DAO.updateRstApprDtl(egovMap);

	    	if(apprNo == apprDtlCount){ //소장 결재
	    		ar12DAO.updateRstAppr(egovMap);
	    		egovMap.put("reqState","L09090");
	    		ar01DAO.updateReqState(egovMap);
	    		//팝업 노출여부 Y
	    		ar13DAO.updatePopCnfmYn(egovMap);
	    	}else{
	    		egovMap.put("apprNo", apprNo+1);
	    		ar12DAO.updateRstApprDtlNext(egovMap);
	    	}
	    	value = 1;
		}
		return value;
	}

	@Override
	public void updateRstAllAppr(EgovMap egovMap) throws Exception {
		//apprNo 다시 가져오기
		List<EgovMap> apprNoLst = ar13DAO.selectApprDtlNoList(egovMap);

		egovMap.remove("list");
		egovMap.put("list", apprNoLst);

		ar13DAO.updateRstAllApprDtl(egovMap);
		ar13DAO.updateRstAllApprDtlNext(egovMap);
		ar13DAO.updateRstAllApprEnd(egovMap);
		ar13DAO.updateRstAllState(egovMap);
		//성적서발행완료 처리된 목록만 추출
		List<EgovMap> reqLst = ar13DAO.selectReqStateLst(egovMap);
		egovMap.remove("list");
		if(reqLst.size() > 0){
			egovMap.put("list", reqLst);
			//팝업노출여부 Y
			ar13DAO.updateRstAllPopCnfmYn(egovMap);
		}
	}
}
