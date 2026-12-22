package iit.hdLims.cm.service.impl;

import java.util.List;

import iit.hdLims.cm.dao.Cm10DAO;
import iit.hdLims.cm.service.Cm10Service;
import iit.hdLims.cm.vo.TkawyVO;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Cm10ServiceImpl extends EgovAbstractServiceImpl implements Cm10Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Cm10DAO cm10DAO;
	
	@Override
	public List<TkawyVO> selectListkawy(EgovMap egovMap) throws Exception {
		return cm10DAO.selectListkawy(egovMap);
	}
}
