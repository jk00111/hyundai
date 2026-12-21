package iit.hdLims.cm.service.impl;

import iit.hdLims.cm.dao.Cm22DAO;
import iit.hdLims.cm.service.Cm22Service;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;

@Service
public class Cm22ServiceImpl extends EgovAbstractServiceImpl implements Cm22Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Cm22DAO cm22DAO;
}
