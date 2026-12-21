package iit.hdLims.om.service.impl;

import java.util.List;

import iit.hdLims.om.dao.Om07DAO;
import iit.hdLims.om.service.Om07Service;
import iit.hdLims.om.vo.Om07VO;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Om07ServiceImpl extends EgovAbstractServiceImpl implements Om07Service {
	@Autowired
	private Om07DAO om07DAO;

	@Override
	public List<Om07VO> selectOmMtlrIvtrList(EgovMap map) throws Exception {
		return om07DAO.selectOmMtlrIvtrList(map);
	}

	@Override
	public int updateOmMtlrIvtrInLst(EgovMap map) throws Exception {
		int value = 0;
		value = om07DAO.updateOmMtlrIvtrInLst(map);
		value = 1;
		return value;
	}
}
