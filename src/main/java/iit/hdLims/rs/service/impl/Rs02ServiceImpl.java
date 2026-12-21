package iit.hdLims.rs.service.impl;

import iit.hdLims.rs.dao.Rs02DAO;
import iit.hdLims.rs.service.Rs02Service;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;

@Service
public class Rs02ServiceImpl extends EgovAbstractServiceImpl implements Rs02Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Rs02DAO rs02DAO;
}
