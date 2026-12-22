package iit.hdwp.ra.service.impl;

import java.util.List;

import iit.hdwp.ra.dao.Ra04DAO;
import iit.hdwp.ra.service.Ra04Service;
import iit.hdwp.ra.vo.ArReqCmtVO;
import iit.hdwp.ra.vo.Ra04VO;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Ra04ServiceImpl extends EgovAbstractServiceImpl implements Ra04Service {

	@Autowired
    private Ra04DAO ra04dao;

	@Override
	public List<Ra04VO> selectListReqRst(EgovMap map) throws Exception {
		return ra04dao.selectListReqRst(map);
	}

	@Override
	public List<EgovMap> selectListSmpRst(EgovMap map) throws Exception {
		return ra04dao.selectListSmpRst(map);
	}

	@Override
	public List<EgovMap> selectListItmRst(EgovMap map) throws Exception {
		return ra04dao.selectListItmRst(map);
	}

	@Override
	public List<EgovMap> selectListItmRst2(EgovMap map) throws Exception {
		return ra04dao.selectListItmRst2(map);
	}

	@Override
	public ArReqCmtVO selectReqCmt(EgovMap egovMap) throws Exception {
		return ra04dao.selectReqCmt(egovMap);
	}

	@Override
	public void updateReqCmt(EgovMap egovMap) throws Exception {
		ra04dao.updateReqCmt(egovMap);
	}
}
