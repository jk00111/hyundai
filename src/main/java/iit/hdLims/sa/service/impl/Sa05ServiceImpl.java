package iit.hdLims.sa.service.impl;

import java.util.List;

import iit.hdLims.sa.dao.Sa05DAO;
import iit.hdLims.sa.service.Sa05Service;
import iit.hdLims.sa.vo.Sa01VO;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Sa05ServiceImpl extends EgovAbstractServiceImpl implements Sa05Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Sa05DAO sa05DAO;

	@Override
	public List<Sa01VO> specLogSelect(EgovMap egovMap) throws Exception {
		return sa05DAO.specLogSelect(egovMap);
	}
}
