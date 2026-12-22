package iit.hdwp.ap.service.impl;

import iit.hdwp.ap.dao.Ap04DAO;
import iit.hdwp.ap.service.Ap04Service;
import iit.hdwp.ap.vo.ApprVO;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Ap04ServiceImpl extends EgovAbstractServiceImpl implements Ap04Service {

	@Autowired
	private Ap04DAO ap04DAO;

	@Override
	public List<ApprVO> selectListApprReject(EgovMap egovMap) throws Exception {
		return ap04DAO.selectListApprReject(egovMap);
	}

	@Override
	public Integer delAppr(EgovMap egovMap) {
		Integer retVal = 0;
		try{
			ap04DAO.deleteAppr(egovMap);
			retVal = 1;
		}catch(Exception e){
			System.out.println(e.getMessage());
			retVal = 2;
		}
		return retVal;
	}
}
