package iit.hdLims.ar.service.impl;

import iit.hdLims.ar.dao.Ar01DAO;
import iit.hdLims.ar.dao.Ar03DAO;
import iit.hdLims.ar.dao.Ar09DAO;
import iit.hdLims.ar.service.Ar09Service;
import iit.hdLims.ar.vo.ArItmVO;
import iit.hdLims.ar.vo.ArReqVO;
import iit.hdLims.ar.vo.ArSmpVO;
import iit.hdLims.util.CommonUtil;

import java.util.List;

import org.apache.logging.log4j.util.Strings;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Ar09ServiceImpl extends EgovAbstractServiceImpl implements Ar09Service {

	@Autowired
	private Ar01DAO ar01DAO;

	@Autowired
	private Ar03DAO ar03DAO;

	@Autowired
	private Ar09DAO ar09DAO;

	@Override
	public List<ArReqVO> selectListInputReq(EgovMap egovMap) throws Exception {
		return ar09DAO.selectListInputReq(egovMap);
	}

	@Override
	public List<ArSmpVO> selectListInputSmp(EgovMap egovMap) throws Exception {
		return ar09DAO.selectListInputSmp(egovMap);
	}

	@Override
	public List<ArItmVO> selectListInputItm(EgovMap egovMap) throws Exception {
		return ar09DAO.selectListInputItm(egovMap);
	}

	@Override
	public List<ArItmVO> selectListItmReptit(EgovMap egovMap) throws Exception {
		return ar09DAO.selectListItmReptit(egovMap);
	}

	@Override
	public ArReqVO updateRstInt(ArReqVO arReqVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(arReqVO);
		ar09DAO.updateRstInt(egovMap);
		arReqVO.setMessage("SUCESS");
		return arReqVO;
	}

	@Override
	public ArReqVO updateRstIntCheck(ArReqVO arReqVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(arReqVO);
		egovMap.put("userId",arReqVO.getChngId());
		Integer rstIntJdgCnt = ar09DAO.selectRstIntJdgCnt(egovMap);
		if(rstIntJdgCnt > 0){
			arReqVO.setMessage("NOT END ITMJDG");
			return arReqVO;
		}
		ar09DAO.updateRstIntItmCheck(egovMap);
		ar09DAO.updateSmpJdg(egovMap); //시료 판정
		/*부적합 시료가 하나라도 있을 때 분석의견 조치사항 입력안하면 결재안되도록 수정 220405*/
		//부적합 시료가 있는지 조회
		Integer rstIntSmpJdgCnt = ar09DAO.selectRstIntSmpJdgCnt(egovMap);
		//조치사항 입력 안됐는지 조회
		Integer managtCmtCnt = ar09DAO.selectManagtCmtCnt(egovMap);
		if(rstIntSmpJdgCnt > 0 && managtCmtCnt > 0){
			arReqVO.setMessage("NOT CMT");
			return arReqVO;
		}
		egovMap.put("rstCnfmYn", "Y");
		Integer rstCnfmCnt = ar09DAO.selectRstCnfmCnt(egovMap); //결과입력 결과확인 완료 체크
		String reqState = (Strings.isNotEmpty(arReqVO.getBrofcId()))?"L09070":"L09080";
		egovMap.put("reqState", reqState);
		arReqVO.setMessage("SUCESS");
		if(rstCnfmCnt != null && rstCnfmCnt == 0){
			arReqVO.setMessage("REQ_SUM");
			if(reqState.equals("L09080")){
				Integer apprId = ar09DAO.insertRstInputAppr(egovMap);
				egovMap.put("apprId", apprId);
				arReqVO.setMessage("REQ_APPR");
				//부적합건이 있는지 조회
			}
			ar01DAO.updateReqState(egovMap);

		}

		return arReqVO;
	}

	@Override
	public ArItmVO rstIntReJect(ArItmVO arItmVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(arItmVO);
		egovMap.put("userId",arItmVO.getChngId());
		egovMap.put("rstCnfmYn", "R");
		ar09DAO.updateRstIntReJect(egovMap); //해당의뢰의 시험항목(해당담당자건) 반려
		ar09DAO.updateSmpJdg(egovMap); //시료 판정
		arItmVO.setMessage("SUCESS");
		Integer rstCnfmCnt = ar09DAO.selectRstCnfmCnt(egovMap); //결과입력 결과확인 반려 완료 체크
		if(rstCnfmCnt != null && rstCnfmCnt == 0){
			egovMap.put("labState", "L10001");
			ar03DAO.updateLabState(egovMap);
			egovMap.put("reqState", "L09021");
			ar01DAO.updateReqState(egovMap);
			arItmVO.setMessage("ALL REJECT");
		}

		return arItmVO;
	}

	@Override
	public ArItmVO insertItmReptit(ArItmVO arItmVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(arItmVO);
		ar09DAO.insertItmReptit(egovMap);
		arItmVO.setMessage("SUCESS");
		return arItmVO;
	}

	@Override
	public List<ArItmVO> selectListRstIntStats(EgovMap egovMap) throws Exception {
		return ar09DAO.selectListRstIntStats(egovMap);
	}

}
