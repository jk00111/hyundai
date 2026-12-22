package iit.hdLims.ar.service.impl;

import java.util.List;

import iit.hdLims.ar.dao.Ar05DAO;
import iit.hdLims.ar.service.Ar05Service;
import iit.hdLims.ar.vo.ArReqVO;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Ar05ServiceImpl extends EgovAbstractServiceImpl implements Ar05Service {
	@Autowired
	private Ar05DAO ar05DAO;


	@Override
	public List<ArReqVO> selectListArSeqFee(EgovMap egovMap) throws Exception {
		return ar05DAO.selectListArSeqFee(egovMap);
	}

	@Override
	public List<ArReqVO> selectAccountList(EgovMap egovMap) throws Exception {
		return ar05DAO.selectAccountList(egovMap);
	}

	@Override
	public int updateArSeqFee(EgovMap map) {
		return ar05DAO.updateArSeqFee(map);
	}
}
