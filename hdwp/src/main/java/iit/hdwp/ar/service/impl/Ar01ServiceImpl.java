package iit.hdwp.ar.service.impl;

import iit.hdwp.ar.dao.Ar01DAO;
import iit.hdwp.ar.service.Ar01Service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;

@Service
public class Ar01ServiceImpl extends EgovAbstractServiceImpl implements Ar01Service {

	@Autowired
	private Ar01DAO ar01DAO;


}
