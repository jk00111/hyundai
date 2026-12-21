package iit.hdLims.mg.service.impl;

import java.util.List;

import iit.hdLims.mg.dao.Mg03DAO;
import iit.hdLims.mg.service.Mg03Service;
import iit.hdLims.mg.vo.Mg01VO;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Mg03ServiceImpl extends EgovAbstractServiceImpl implements Mg03Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Mg03DAO mg03DAO;
	
	@Override
	public List<Mg01VO> gmCmskSelectAppr(EgovMap egovMap) throws Exception {
		return mg03DAO.gmCmskSelectAppr(egovMap);			
	}
	
	@Override
	public List<Mg01VO> gmCmskSelectApprOutY(EgovMap egovMap) throws Exception {
		return mg03DAO.gmCmskSelectApprOutY(egovMap);			
	}
	
	@Override
	public int gmCmskApprUpdate(EgovMap map) {
		return mg03DAO.gmCmskApprUpdate(map);
	}
	
	@Override
	public int gmCmskApprUpdateOutY(EgovMap map) {
		return mg03DAO.gmCmskApprUpdateOutY(map);
	}
	
	@Override
	public int gmCmskApprCplUpdate(EgovMap map) {
		return mg03DAO.gmCmskApprCplUpdate(map);
	}
	
	@Override
	public int gmCmskApprBack2(EgovMap map) {
		return mg03DAO.gmCmskApprBack2(map);
	}
	@Override
	public int gmCmskApprBack(EgovMap map) {
		return mg03DAO.gmCmskApprBack(map);
	}
}
