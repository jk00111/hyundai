package iit.hdLims.ar.service.impl;

import iit.hdLims.ar.dao.Ar15DAO;
import iit.hdLims.ar.service.Ar15Service;
import iit.hdLims.ar.vo.ArItmVO;
import iit.hdLims.ar.vo.ArReqVO;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Ar15ServiceImpl extends EgovAbstractServiceImpl implements Ar15Service {

	@Autowired
	private Ar15DAO ar15DAO;

	@Override
	public List<ArReqVO> selectListReqStatus(EgovMap egovMap) throws Exception {
		return ar15DAO.selectListReqStatus(egovMap);
	}

	@Override
	public void reqCopy(EgovMap egovMap) throws Exception {
		ar15DAO.reqCopy(egovMap);
	}

	@Override
	public void skillApprReturn(EgovMap egovMap) throws Exception {
		ar15DAO.skillApprReturnLine(egovMap);
		ar15DAO.skillApprReturnLineDtl(egovMap);
		ar15DAO.skillApprReturnReq(egovMap);
	}

	@Override
	public List<ArItmVO> selectListApprRgtDtl(EgovMap egovMap) throws Exception{
		return ar15DAO.selectListApprRgtDtl(egovMap);
	}
}
