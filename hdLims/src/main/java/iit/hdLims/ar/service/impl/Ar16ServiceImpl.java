package iit.hdLims.ar.service.impl;

import java.util.List;

import iit.hdLims.ar.dao.Ar16DAO;
import iit.hdLims.ar.service.Ar16Service;
import iit.hdLims.ar.vo.ArItmVO;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Ar16ServiceImpl extends EgovAbstractServiceImpl implements Ar16Service {

	@Autowired
	private Ar16DAO ar16DAO;

	@Override
	public List<ArItmVO> totalSelect(EgovMap egovMap) throws Exception {
		return ar16DAO.totalSelect(egovMap);
	}

	@Override
	public List<ArItmVO> ar16SmpBarcode(EgovMap egovMap) throws Exception {
		return ar16DAO.ar16SmpBarcode(egovMap);
	}


}
