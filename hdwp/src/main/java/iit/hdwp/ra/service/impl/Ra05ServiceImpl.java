package iit.hdwp.ra.service.impl;

import java.util.List;

import iit.hdwp.ra.dao.Ra05DAO;
import iit.hdwp.ra.service.Ra05Service;
import iit.hdwp.ra.vo.Ra05VO;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Ra05ServiceImpl extends EgovAbstractServiceImpl implements Ra05Service {

	@Autowired
    private Ra05DAO ra05dao;

	@Override
	public List<Ra05VO> totalSelect(EgovMap egovMap) throws Exception {
		return ra05dao.totalSelect(egovMap);
	}

}
