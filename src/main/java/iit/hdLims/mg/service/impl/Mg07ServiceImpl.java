package iit.hdLims.mg.service.impl;

import java.util.List;

import iit.hdLims.mg.dao.Mg07DAO;
import iit.hdLims.mg.service.Mg07Service;
import iit.hdLims.mg.vo.Mg01VO;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Mg07ServiceImpl extends EgovAbstractServiceImpl implements Mg07Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Mg07DAO mg07DAO;
	
	@Override
	public List<Mg01VO> mgRscrRsfcSelectAppr(EgovMap egovMap) throws Exception {
		return mg07DAO.mgRscrRsfcSelectAppr(egovMap);			
	}
	
	@Override
	public List<Mg01VO> mgRscrRsfcSelectApprOutY(EgovMap egovMap) throws Exception {
		return mg07DAO.mgRscrRsfcSelectApprOutY(egovMap);			
	}
	
	@Override
	public int mgRsfcApprUpdate(EgovMap map) {
		return mg07DAO.mgRsfcApprUpdate(map);
	}
	
	@Override
	public int mgRsfcApprUpdateOutY(EgovMap map) {
		return mg07DAO.mgRsfcApprUpdateOutY(map);
	}
	
	@Override
	public int mgRsfcApprCplUpdate(EgovMap map) {
		return mg07DAO.mgRsfcApprCplUpdate(map);
	}
	
	@Override
	public int mgRsfcApprBack2(EgovMap map) {
		return mg07DAO.mgRsfcApprBack2(map);
	}
	@Override
	public int mgRsfcApprBack(EgovMap map) {
		return mg07DAO.mgRsfcApprBack(map);
	}
}
