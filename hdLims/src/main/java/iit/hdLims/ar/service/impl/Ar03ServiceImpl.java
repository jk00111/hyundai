package iit.hdLims.ar.service.impl;

import iit.hdLims.ar.dao.Ar01DAO;
import iit.hdLims.ar.dao.Ar03DAO;
import iit.hdLims.ar.service.Ar03Service;
import iit.hdLims.ar.vo.ArReqVO;
import iit.hdLims.util.CommonUtil;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Ar03ServiceImpl extends EgovAbstractServiceImpl implements Ar03Service {

	@Autowired
	private Ar03DAO ar03DAO;

	@Autowired
	private Ar01DAO ar01DAO;

	@Override
	public ArReqVO saveReqLabSkilCheck(ArReqVO arReqVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(arReqVO);
		egovMap.put("labState", "L10002");
		ar03DAO.updateLabState(egovMap);

		String labState = ar03DAO.selectSkilState(egovMap);
		if("L10002".equals(labState)){

			ar03DAO.updateLabExmntDate(egovMap);

			arReqVO.setReqState("L09030");
			egovMap.put("reqState", "L09030");
			ar01DAO.updateReqState(egovMap);
		}

		return arReqVO;
	}

	@Override
	public ArReqVO saveReqLabSkilDel(ArReqVO arReqVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(arReqVO);
		ar03DAO.saveReqLabSkilDel(egovMap);
		//egovMap.put("labState", "L10002");
		//ar03DAO.updateLabState(egovMap);

		//String labState = ar03DAO.selectSkilState(egovMap);
		//if("L10002".equals(labState)){

		//	ar03DAO.updateLabExmntDate(egovMap);

		//	arReqVO.setReqState("L09030");
		//	egovMap.put("reqState", "L09030");
		//	ar01DAO.updateReqState(egovMap);
		//}

		return arReqVO;
	}

	@Override
	public ArReqVO approvalQult(ArReqVO arReqVO) throws Exception {
		arReqVO.setReqState("L09050");
		EgovMap egovMap = CommonUtil.voToEgovMap(arReqVO);
		egovMap.put("labState", "L10003");
		ar03DAO.updateLabState(egovMap);
		ar01DAO.updateReqState(egovMap);
		return arReqVO;
	}

	@Override
	public ArReqVO cancleQult(ArReqVO arReqVO) throws Exception {
		arReqVO.setReqState("L09021");
		EgovMap egovMap = CommonUtil.voToEgovMap(arReqVO);
		egovMap.put("labState", "L10001");
		ar03DAO.updateLabState(egovMap);
		ar01DAO.updateReqState(egovMap);
		return arReqVO;
	}
}
