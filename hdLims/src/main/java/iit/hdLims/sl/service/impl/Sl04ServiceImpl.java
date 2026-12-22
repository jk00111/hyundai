package iit.hdLims.sl.service.impl;

import iit.hdLims.sl.dao.Sl04DAO;
import iit.hdLims.sl.service.Sl04Service;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;

@Service
public class Sl04ServiceImpl extends EgovAbstractServiceImpl implements Sl04Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Sl04DAO sl04DAO;
}
