package iit.hdLims.sa.service.impl;

import java.util.List;

import iit.hdLims.sa.dao.Sa04DAO;
import iit.hdLims.sa.service.Sa04Service;
import iit.hdLims.sa.vo.Sa01VO;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Sa04ServiceImpl extends EgovAbstractServiceImpl implements Sa04Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Sa04DAO sa04DAO;

	@Override
	public List<Sa01VO> jumHighRiskCount(EgovMap egovMap) throws Exception {
		return sa04DAO.jumHighRiskCount(egovMap);
	}

	@Override
	public List<Sa01VO> jumHighRiskCount2(EgovMap egovMap) throws Exception {
		return sa04DAO.jumHighRiskCount2(egovMap);
	}

	@Override
	public List<Sa01VO> jumHighRiskCount3(EgovMap egovMap) throws Exception {
		return sa04DAO.jumHighRiskCount3(egovMap);
	}
}
