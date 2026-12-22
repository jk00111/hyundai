package iit.hdwp.qa.service.impl;

import java.util.List;

import iit.hdwp.cm.dao.Cm07DAO;
import iit.hdwp.cm.dao.Cm11DAO;
import iit.hdwp.qa.dao.Qa01DAO;
import iit.hdwp.qa.service.Qa01Service;
import iit.hdwp.qa.vo.QnaVO;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Qa01ServiceImpl extends EgovAbstractServiceImpl implements Qa01Service {

	@Autowired
	private Qa01DAO qa01DAO;

	@Autowired
	private Cm07DAO cm07DAO;

	@Autowired
	private Cm11DAO cm11DAO;

	@Override
	public QnaVO selectQna(EgovMap egovMap) throws Exception {
		return qa01DAO.selectQna(egovMap);
	}

	@Override
	public List<QnaVO> selectListQna(EgovMap egovMap) throws Exception {
		return qa01DAO.selectListQna(egovMap);
	}

	@Override
	public QnaVO saveQna(EgovMap egovMap) throws Exception {
		//alert Id 저장
		egovMap.put("alertId", cm07DAO.alertInfoSave(egovMap));
		//결재 라인 저장
		egovMap.put("apprId", cm11DAO.apprLineDtlSave(egovMap));
		return qa01DAO.saveQna(egovMap);
	}

	@Override
	public Integer updateAnswerUser(EgovMap egovMap) throws Exception {
		Integer reuslt = 0;
		try{
			qa01DAO.updateAnswerUser(egovMap);
			reuslt = 1;
		}catch(Exception e){
			reuslt = 2;
		}
		return reuslt;
	}

	@Override
	public int deleteQna(EgovMap egovMap) throws Exception {
		//alert Id 삭제
		cm07DAO.alertCntInfoConfmDtUpdate(egovMap);
		//결재 라인 삭제
		cm11DAO.apprLineDtlAllDelete(egovMap);
		return qa01DAO.deleteQna(egovMap);
	}

}
