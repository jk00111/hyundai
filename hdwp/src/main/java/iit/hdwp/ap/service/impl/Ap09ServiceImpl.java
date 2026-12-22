package iit.hdwp.ap.service.impl;

import iit.hdwp.ap.dao.Ap09DAO;
import iit.hdwp.ap.service.Ap09Service;
import iit.hdwp.ap.vo.ApprVO;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Ap09ServiceImpl extends EgovAbstractServiceImpl implements Ap09Service {

	@Autowired
	private Ap09DAO ap09dao;

	@Override
	public String selectAlertInfo(EgovMap map) throws Exception {
		return ap09dao.selectArrayAlertInfo(map);
	}

	@Override
	public String selectSmsInfo(EgovMap map) throws Exception {
		return ap09dao.selectArraySmsInfo(map);
	}

	@Override
	public List<ApprVO> selectApprInfo(EgovMap map) throws Exception {
		return ap09dao.selectApprInfo(map);
	}

	@Override
	public Integer saveApprState(EgovMap map) {
		Integer returnVal = 0;
		try{
			ap09dao.saveApprState(map);
			returnVal = 1;
		}catch(Exception e){
			returnVal = 2;
		}
		return returnVal;
	}

}
