package iit.hdLims.om.service.impl;

import iit.hdLims.om.dao.Om11DAO;
import iit.hdLims.om.service.Om11Service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;

@Service
public class Om11ServiceImpl extends EgovAbstractServiceImpl implements Om11Service {
	@Autowired
	private Om11DAO om11DAO;
}
