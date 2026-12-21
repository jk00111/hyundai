package iit.hdLims.cm.service.impl;

import iit.hdLims.cm.dao.Cm16DAO;
import iit.hdLims.cm.service.Cm16Service;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;

@Service
public class Cm16ServiceImpl extends EgovAbstractServiceImpl implements Cm16Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Cm16DAO cm16DAO;
}
