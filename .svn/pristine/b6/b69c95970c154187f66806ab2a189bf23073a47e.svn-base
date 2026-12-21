package iit.hdLims.ar.service.impl;

import iit.hdLims.ar.dao.Ar06DAO;
import iit.hdLims.ar.service.Ar06Service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Ar06ServiceImpl extends EgovAbstractServiceImpl implements Ar06Service {
	@Autowired
	private Ar06DAO ar06DAO;
	
	@Override
	public int itmFeeSave(EgovMap map) {
		return ar06DAO.itmFeeSave(map);
	}
}
