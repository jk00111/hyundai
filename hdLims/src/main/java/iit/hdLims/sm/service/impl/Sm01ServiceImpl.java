package iit.hdLims.sm.service.impl;

import iit.hdLims.sm.dao.Sm01DAO;
import iit.hdLims.sm.service.Sm01Service;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;

@Service
public class Sm01ServiceImpl extends EgovAbstractServiceImpl implements Sm01Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Sm01DAO sm01DAO;
}
