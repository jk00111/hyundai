package iit.hdLims.om.service.impl;

import java.util.List;

import iit.hdLims.om.dao.Om09DAO;
import iit.hdLims.om.service.Om09Service;
import iit.hdLims.om.vo.Om01VO;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Om09ServiceImpl extends EgovAbstractServiceImpl implements Om09Service {
	@Autowired
	private Om09DAO om09DAO;

	@Override
	public List<Om01VO> selectOmMtlrMstMonthLst(EgovMap map) throws Exception {
		return om09DAO.selectOmMtlrMstMonthLst(map);
	}
}
