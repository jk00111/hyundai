package iit.hdLims.cm.service.impl;

import iit.hdLims.cm.dao.Cm20DAO;
import iit.hdLims.cm.service.Cm20Service;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;

@Service
public class Cm20ServiceImpl extends EgovAbstractServiceImpl implements Cm20Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Cm20DAO cm20DAO;
}
