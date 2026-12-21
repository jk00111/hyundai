package iit.hdLims.rs.service.impl;

import iit.hdLims.rs.dao.Rs09DAO;
import iit.hdLims.rs.service.Rs09Service;

import org.apache.commons.jexl2.UnifiedJEXL.Exception;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Rs09ServiceImpl extends EgovAbstractServiceImpl implements Rs09Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Rs09DAO rs09DAO;

	@Override
	public int confirmCmplRsRfsdChck(EgovMap map) throws Exception {
		return rs09DAO.confirmCmplRsRfsdChck(map);
	}
}
