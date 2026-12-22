package iit.hdLims.dc.service.impl;

import iit.hdLims.dc.dao.Dc03DAO;
import iit.hdLims.dc.service.Dc03Service;

import org.apache.commons.jexl2.UnifiedJEXL.Exception;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Dc03ServiceImpl extends EgovAbstractServiceImpl implements Dc03Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Dc03DAO dc03DAO;

	@Override
	public int dc0301Mcnfm(EgovMap map) throws Exception {
		return dc03DAO.dc0301Mcnfm(map);
	}
}
