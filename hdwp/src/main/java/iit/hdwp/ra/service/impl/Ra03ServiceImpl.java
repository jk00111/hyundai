package iit.hdwp.ra.service.impl;

import java.util.List;

import iit.hdwp.ra.dao.Ra03DAO;
import iit.hdwp.ra.service.Ra03Service;
import iit.hdwp.ra.vo.Ra03VO;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Ra03ServiceImpl extends EgovAbstractServiceImpl implements Ra03Service {
	
	@Autowired
    private Ra03DAO Ra03dao;
	
	@Override
	public List<Ra03VO> resultSearchList(EgovMap map) {
		return Ra03dao.resultSearchList(map);
	
	}
	
	@Override
	public List<Ra03VO> resultSearchListMain(EgovMap map) {
		return Ra03dao.resultSearchListMain(map);
	
	}
	
	@Override
	public int reqConfmDateUpdate(EgovMap map) {
		return  Ra03dao.reqConfmDateUpdate(map);
	}
}
