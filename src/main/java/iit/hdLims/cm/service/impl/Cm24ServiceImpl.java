package iit.hdLims.cm.service.impl;

import iit.hdLims.cm.dao.Cm24DAO;
import iit.hdLims.cm.service.Cm24Service;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;

@Service
public class Cm24ServiceImpl extends EgovAbstractServiceImpl implements Cm24Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Cm24DAO cm24DAO;
}
