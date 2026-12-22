package iit.hdLims.sl.service.impl;

import java.util.List;

import iit.hdLims.sl.dao.Sl05DAO;
import iit.hdLims.sl.service.Sl05Service;
import iit.hdLims.sl.vo.Sl03VO;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Sl05ServiceImpl extends EgovAbstractServiceImpl implements Sl05Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Sl05DAO sl05DAO;
	
	@Override
	public int saveSlTestMthItem(EgovMap map) throws Exception  {
		return sl05DAO.saveSlTestMthItem(map);
		
	}
	
	@Override
	public List<Sl03VO> slTestMthSelectItm(EgovMap egovMap) throws Exception {
		return sl05DAO.slTestMthSelectItm(egovMap);
	}
}
