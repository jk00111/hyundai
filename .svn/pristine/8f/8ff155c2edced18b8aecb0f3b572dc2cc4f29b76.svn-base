package iit.hdLims.cm.service.impl;

import java.util.List;

import iit.hdLims.cm.dao.Cm07DAO;
import iit.hdLims.cm.service.Cm07Service;
import iit.hdLims.cm.vo.Cm07VO;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Cm07ServiceImpl extends EgovAbstractServiceImpl implements Cm07Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Cm07DAO cm07DAO;
	
	@Override
	public List<Cm07VO> selectBrandList(EgovMap map) {
		return cm07DAO.selectBrandList(map);
	}
}
