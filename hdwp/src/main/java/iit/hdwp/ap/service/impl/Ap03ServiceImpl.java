package iit.hdwp.ap.service.impl;

import java.util.List;

import iit.hdwp.ap.dao.Ap01DAO;
import iit.hdwp.ap.dao.Ap03DAO;
import iit.hdwp.ap.service.Ap03Service;
import iit.hdwp.ap.vo.ApprVO;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Ap03ServiceImpl extends EgovAbstractServiceImpl implements Ap03Service {

	@Autowired
	private Ap03DAO ap03DAO;

	@Override
	public List<ApprVO> selectListApprEnd(EgovMap egovMap) throws Exception {
		return ap03DAO.selectListApprEnd(egovMap);
	}
}
