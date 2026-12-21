package iit.hdLims.sm.service.impl;

import iit.hdLims.sm.dao.Sm10DAO;
import iit.hdLims.sm.service.Sm10Service;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;

@Service
public class Sm10ServiceImpl extends EgovAbstractServiceImpl implements Sm10Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Sm10DAO sm10DAO;
}
