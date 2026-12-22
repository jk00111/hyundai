package iit.hdwp.ap.service.impl;

import java.util.List;

import iit.hdwp.ap.dao.Ap01DAO;
import iit.hdwp.ap.dao.Ap02DAO;
import iit.hdwp.ap.service.Ap02Service;
import iit.hdwp.ap.vo.ApprVO;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Ap02ServiceImpl extends EgovAbstractServiceImpl implements Ap02Service {

	@Autowired
	private Ap02DAO ap02DAO;

	@Override
	public List<ApprVO> selectListApprIng(EgovMap egovMap) throws Exception {
		return ap02DAO.selectListApprIng(egovMap);
	}

}
