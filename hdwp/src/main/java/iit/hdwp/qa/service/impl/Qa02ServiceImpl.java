package iit.hdwp.qa.service.impl;

import java.util.List;

import iit.hdwp.qa.dao.Qa02DAO;
import iit.hdwp.qa.service.Qa02Service;
import iit.hdwp.qa.vo.AuintVO;
import iit.hdwp.qa.vo.QnaVO;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Qa02ServiceImpl extends EgovAbstractServiceImpl implements Qa02Service {

	@Autowired
	private Qa02DAO qa02DAO;

	@Override
	public AuintVO selectAuint(EgovMap egovMap) throws Exception {
		return qa02DAO.selectAuint(egovMap);
	}

	@Override
	public List<AuintVO> selectListAuint(EgovMap egovMap) throws Exception {
		return qa02DAO.selectListAuint(egovMap);
	}

	@Override
	public Integer saveAuint(EgovMap egovMap) throws Exception {
		return qa02DAO.saveAuint(egovMap);
	}

	@Override
	public int auintDelete(EgovMap map) throws Exception {
		return qa02DAO.auintDelete(map);
	}
}
