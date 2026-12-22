package iit.hdwp.ra.service.impl;

import iit.hdwp.ra.dao.Ra01DAO;
import iit.hdwp.ra.service.Ra01Service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Ra01ServiceImpl extends EgovAbstractServiceImpl implements Ra01Service {

	@Autowired
    private Ra01DAO Ra01dao;
	
	@Override
	public int vrtlReqSaveTemp(EgovMap map) {
			
			map.put("vrtlReqIdx", Ra01dao.avVrtlReqSaveTemp(map));
			int value = Ra01dao.vrtlReqSaveTemp(map);
		return value;
		
	}
	
	@Override
	public int avVrtlReqSaveTemp(EgovMap map) {
		return  Ra01dao.avVrtlReqSaveTemp(map);
	}
}
