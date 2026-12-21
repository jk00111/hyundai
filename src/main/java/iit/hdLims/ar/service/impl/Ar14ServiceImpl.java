package iit.hdLims.ar.service.impl;

import java.util.List;

import iit.hdLims.ar.dao.Ar14DAO;
import iit.hdLims.ar.service.Ar14Service;
import iit.hdLims.ar.vo.ArReqVO;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Ar14ServiceImpl extends EgovAbstractServiceImpl implements Ar14Service {

	@Autowired
	private Ar14DAO ar14DAO;

	@Override
	public List<ArReqVO> selectListReqReport(EgovMap egovMap) throws Exception {
		return ar14DAO.selectListReqReport(egovMap);
	}

	@Override
	public int ar1401PSave(EgovMap egovMap) throws Exception {
		return ar14DAO.ar1401PSave(egovMap);
	}
}
