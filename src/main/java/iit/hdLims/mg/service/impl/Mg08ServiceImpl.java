package iit.hdLims.mg.service.impl;

import java.util.List;

import iit.hdLims.mg.dao.Mg08DAO;
import iit.hdLims.mg.service.Mg08Service;
import iit.hdLims.mg.vo.Mg01VO;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Mg08ServiceImpl extends EgovAbstractServiceImpl implements Mg08Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Mg08DAO mg08DAO;
	
	@Override
	public List<Mg01VO> rsfcMstSelect(EgovMap egovMap) throws Exception {
		return mg08DAO.rsfcMstSelect(egovMap);			
	}
	
	@Override
	public List<Mg01VO> rsfcDtlSelect(EgovMap egovMap) throws Exception {
		return mg08DAO.rsfcDtlSelect(egovMap);			
	}
	
	@Override
	public int rsfcDtlSave(EgovMap map) {
		return mg08DAO.rsfcDtlSave(map);
	}
}
