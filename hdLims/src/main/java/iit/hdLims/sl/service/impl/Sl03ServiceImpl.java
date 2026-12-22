package iit.hdLims.sl.service.impl;

import java.util.List;

import iit.hdLims.sl.dao.Sl03DAO;
import iit.hdLims.sl.service.Sl03Service;
import iit.hdLims.sl.vo.Sl03VO;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Sl03ServiceImpl extends EgovAbstractServiceImpl implements Sl03Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Sl03DAO sl03DAO;
	
	@Override
	public int slTestMthSave(EgovMap map) {
		return sl03DAO.slTestMthSave(map);
	}
	
	@Override
	public List<Sl03VO> slTestMthSelect(EgovMap egovMap) throws Exception {
		return sl03DAO.slTestMthSelect(egovMap);
	}
}
