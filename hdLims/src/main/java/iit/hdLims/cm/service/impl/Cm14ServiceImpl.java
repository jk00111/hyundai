package iit.hdLims.cm.service.impl;

import iit.hdLims.cm.dao.Cm14DAO;
import iit.hdLims.cm.service.Cm14Service;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;

@Service
public class Cm14ServiceImpl extends EgovAbstractServiceImpl implements Cm14Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Cm14DAO cm14DAO;
}
