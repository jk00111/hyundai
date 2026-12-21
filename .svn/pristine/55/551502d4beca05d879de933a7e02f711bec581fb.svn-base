package iit.hdLims.sa.service.impl;

import java.util.List;

import iit.hdLims.sa.dao.Sa06DAO;
import iit.hdLims.sa.service.Sa06Service;
import iit.hdLims.sa.vo.Sa01VO;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Sa06ServiceImpl extends EgovAbstractServiceImpl implements Sa06Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Sa06DAO sa06DAO;

	@Override
	public List<Sa01VO> jumHotissueCount(EgovMap egovMap) throws Exception {
		return sa06DAO.jumHotissueCount(egovMap);
	}

	@Override
	public List<Sa01VO> jumHotissueCount2(EgovMap egovMap) throws Exception {
		return sa06DAO.jumHotissueCount2(egovMap);
	}

	@Override
	public List<Sa01VO> jumHotissueCount3(EgovMap egovMap) throws Exception {
		return sa06DAO.jumHotissueCount3(egovMap);
	}
}
