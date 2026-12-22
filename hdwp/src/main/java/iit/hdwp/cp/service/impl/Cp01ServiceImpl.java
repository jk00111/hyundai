package iit.hdwp.cp.service.impl;

import iit.hdwp.cm.dao.Cm07DAO;
import iit.hdwp.cp.dao.Cp01DAO;
import iit.hdwp.cp.service.Cp01Service;
import iit.hdwp.cp.vo.ComplainVO;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Cp01ServiceImpl extends EgovAbstractServiceImpl implements Cp01Service {

	@Autowired
	private Cp01DAO cp01DAO;

	@Autowired
	private Cm07DAO cm07DAO;

	@Override
	public ComplainVO selectComplain(EgovMap egovMap) throws Exception {
		return cp01DAO.selectComplain(egovMap);
	}

	@Override
	public List<ComplainVO> selectListComplain(EgovMap egovMap)
			throws Exception {
		return cp01DAO.selectListComplain(egovMap);
	}

	@Override
	public List<ComplainVO> complainCount(EgovMap egovMap)
			throws Exception {
		return cp01DAO.complainCount(egovMap);
	}

	@Override
	public ComplainVO saveComplain(EgovMap egovMap) throws Exception {
		//alert Id 저장
		egovMap.put("alertId", cm07DAO.alertInfoSave(egovMap));
		return cp01DAO.saveComplain(egovMap);
	}

	@Override
	public int deleteComplain(EgovMap egovMap) throws Exception {
		//알림
		cm07DAO.alertInfoAllDelete(egovMap);
		return cp01DAO.deleteComplain(egovMap);
	}

}
