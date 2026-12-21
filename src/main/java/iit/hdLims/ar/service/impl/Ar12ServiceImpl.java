package iit.hdLims.ar.service.impl;

import iit.hdLims.ar.dao.Ar01DAO;
import iit.hdLims.ar.dao.Ar09DAO;
import iit.hdLims.ar.dao.Ar12DAO;
import iit.hdLims.ar.dao.Ar13DAO;
import iit.hdLims.ar.service.Ar12Service;
import iit.hdLims.ar.vo.ArReqCmtVO;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Ar12ServiceImpl extends EgovAbstractServiceImpl implements Ar12Service {

	@Autowired
	private Ar01DAO ar01DAO;

	@Autowired
	private Ar09DAO ar09DAO;

	@Autowired
	private Ar12DAO ar12DAO;

	@Autowired
	private Ar13DAO ar13DAO;

	@Override
	public ArReqCmtVO selectReqCmt(EgovMap egovMap) throws Exception {
		return ar12DAO.selectReqCmt(egovMap);
	}

	@Override
	public void saveReqCmt(EgovMap egovMap) throws Exception {
		ar12DAO.saveReqCmt(egovMap);
	}

	@Override
	public void saveReqCmtAppr(EgovMap egovMap) throws Exception {
		ar12DAO.saveReqCmt(egovMap);

		/* 코멘트 분류 취합:1, 최종승인(품책,소장):2, 웹포탈분석결과:4, 반려:5, 단순조회:7 */
	    Integer cmtSe = Integer.parseInt((String)egovMap.get("cmtSe")) ;
	    switch(cmtSe){
	    case 1:
	    	updateInputReqSum(egovMap);
	    	break;
	    case 7:
	    	if(egovMap.get("apprNo") != null && egovMap.get("apprDtlCount") != null) {
	    		int apprNo = Integer.parseInt(egovMap.get("apprNo").toString());
	    		int apprDtlCount = Integer.parseInt(egovMap.get("apprDtlCount").toString());
	    		//결재순서확인
	    		int sApprNo = ar12DAO.selectApprDtlNo(egovMap);
	    		if(apprNo == sApprNo) {
	    			ar12DAO.updateRstApprDtl(egovMap);
	    	    	if(apprNo == apprDtlCount){ //소장 결재
	    	    		ar12DAO.updateRstAppr(egovMap);
	    	    		egovMap.put("reqState","L09090");
	    	    		ar01DAO.updateReqState(egovMap);
	    	    		//팝업 노출여부 Y
	    	    		ar13DAO.updatePopCnfmYn(egovMap);
	    	    		//부적합 문자발송
	    	    		if(egovMap.get("reqJdg") != null && egovMap.get("reqJdg").equals("L11002"))
	    	    			ar12DAO.insertTbSysim500i(egovMap);
	    	    	}else{
	    	    		egovMap.put("apprNo", apprNo+1);
	    	    		ar12DAO.updateRstApprDtlNext(egovMap);
	    	    	}
	    		}
	    	}
	    	break;
	    case 5:
	    	rejectInputReqSum(egovMap);
	    	ar12DAO.rejectAppr(egovMap);
	    	break;
	    default:break;
	    }

	}

	@Override
	public void updateInputReqSum(EgovMap egovMap) throws Exception {
		Integer apprId = ar09DAO.insertRstInputAppr(egovMap);
		egovMap.put("apprId", apprId);
		egovMap.put("reqState", "L09080");
		ar01DAO.updateReqState(egovMap);
	}

	@Override
	public void rejectInputReqSum(EgovMap egovMap) throws Exception {
		ar12DAO.rejectInputReqItmSum(egovMap);
		ar12DAO.rejectInputReqSmpSum(egovMap);
		egovMap.put("reqState", "L09051");
		ar01DAO.updateReqState(egovMap);
	}

	@Override
	public String selectRsfcSe(EgovMap egovMap) throws Exception {
		return ar12DAO.selectRsfcSe(egovMap);
	}
}
