package iit.hdLims.sa.service.impl;

import java.util.List;

import iit.hdLims.sa.dao.Sa01DAO;
import iit.hdLims.sa.service.Sa01Service;
import iit.hdLims.sa.vo.Sa01VO;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Sa01ServiceImpl extends EgovAbstractServiceImpl implements Sa01Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Sa01DAO sa01DAO;

	@Override
	public List<Sa01VO> complainCount(EgovMap egovMap) throws Exception {
		return sa01DAO.complainCount(egovMap);
	}
}
