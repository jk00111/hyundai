package iit.hdLims.ar.service.impl;

import java.util.List;

import iit.hdLims.ar.dao.Ar08DAO;
import iit.hdLims.ar.service.Ar08Service;
import iit.hdLims.ar.vo.Ar08VO;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Ar08ServiceImpl extends EgovAbstractServiceImpl implements Ar08Service {
	@Autowired
	private Ar08DAO ar08DAO;

	@Override
	public List<Ar08VO> selectListSmpDsus(EgovMap egovMap) throws Exception {
		return ar08DAO.selectListSmpDsus(egovMap);
	}

	@Override
	public List<Ar08VO> smpBarcode(EgovMap egovMap) throws Exception {
		return ar08DAO.smpBarcode(egovMap);
	}

	@Override
	public int arSmpDsusSave(EgovMap map) {
		return ar08DAO.arSmpDsusSave(map);
	}
}
