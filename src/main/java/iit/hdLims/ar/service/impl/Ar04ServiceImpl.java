package iit.hdLims.ar.service.impl;

import iit.hdLims.ar.dao.Ar04DAO;
import iit.hdLims.ar.service.Ar04Service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;

@Service
public class Ar04ServiceImpl extends EgovAbstractServiceImpl implements Ar04Service {
	@Autowired
	private Ar04DAO ar04DAO;
}
