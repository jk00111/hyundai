package iit.hdwp.ap.service.impl;

import iit.hdwp.ap.dao.Ap01DAO;
import iit.hdwp.ap.service.Ap01Service;
import iit.hdwp.ap.vo.ApprVO;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Ap01ServiceImpl extends EgovAbstractServiceImpl implements Ap01Service {

	@Autowired
	private Ap01DAO ap01DAO;

	@Override
	public List<ApprVO> selectListSuspense(EgovMap egovMap) throws Exception {
		return ap01DAO.selectListSuspense(egovMap);
	}

}
