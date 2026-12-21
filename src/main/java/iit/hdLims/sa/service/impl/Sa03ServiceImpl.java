package iit.hdLims.sa.service.impl;

import java.util.List;

import iit.hdLims.sa.dao.Sa03DAO;
import iit.hdLims.sa.service.Sa03Service;
import iit.hdLims.sa.vo.Sa01VO;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Sa03ServiceImpl extends EgovAbstractServiceImpl implements Sa03Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Sa03DAO sa03DAO;

	@Override
	public List<Sa01VO> highRiskCount(EgovMap egovMap) throws Exception {
		return sa03DAO.highRiskCount(egovMap);
	}

}
