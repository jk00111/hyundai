package iit.hdLims.sm.service.impl;

import iit.hdLims.sm.dao.Sm08DAO;
import iit.hdLims.sm.service.Sm08Service;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;

@Service
public class Sm08ServiceImpl extends EgovAbstractServiceImpl implements Sm08Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Sm08DAO sm08DAO;
}
