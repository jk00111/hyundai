package iit.hdLims.sl.service.impl;

import iit.hdLims.sl.dao.Sl08DAO;
import iit.hdLims.sl.service.Sl08Service;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;

@Service
public class Sl08ServiceImpl extends EgovAbstractServiceImpl implements Sl08Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Sl08DAO sl08DAO;
}
