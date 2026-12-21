package iit.hdLims.sm.service.impl;

import java.util.List;

import iit.hdLims.sm.dao.Sm07DAO;
import iit.hdLims.sm.service.Sm07Service;
import iit.hdLims.sm.vo.Sm07VO;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Sm07ServiceImpl extends EgovAbstractServiceImpl implements Sm07Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Sm07DAO sm07DAO;
	
	@Override
	public int entpSave(EgovMap map) {
		return sm07DAO.entpSave(map);
	}
	@Override
	public List<Sm07VO> entpSelect(EgovMap egovMap) throws Exception {
		return sm07DAO.entpSelect(egovMap);
	}
}
