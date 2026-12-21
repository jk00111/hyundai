package iit.hdLims.ar.service.impl;

import iit.hdLims.ar.dao.Ar10DAO;
import iit.hdLims.ar.service.Ar10Service;
import iit.hdLims.ar.vo.ArItmVO;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Ar10ServiceImpl extends EgovAbstractServiceImpl implements Ar10Service {

	@Autowired
	private Ar10DAO ar10DAO;

	@Override
	public List<ArItmVO> selectListInputItmGrp(EgovMap egovMap) throws Exception {
		return ar10DAO.selectListInputItmGrp(egovMap);
	}

	@Override
	public List<ArItmVO> selectListInputSmpItm(EgovMap egovMap) throws Exception {
		return ar10DAO.selectListInputSmpItm(egovMap);
	}
}
