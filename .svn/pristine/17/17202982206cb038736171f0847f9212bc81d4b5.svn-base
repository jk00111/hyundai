package iit.hdLims.im.service.impl;

import java.util.List;

import iit.hdLims.im.dao.Im02DAO;
import iit.hdLims.im.service.Im02Service;
import iit.hdLims.im.vo.Im01VO;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Im02ServiceImpl extends EgovAbstractServiceImpl implements Im02Service {
	@Autowired
	private Im02DAO im02DAO;
	
	@Override
	public int repaSave(EgovMap map) {
		return im02DAO.repaSave(map);
	}
	
	@Override
	public int repaDelete(EgovMap map) {
		return im02DAO.repaDelete(map);
	}
	
	
	@Override
	public List<Im01VO> repaSelect(EgovMap egovMap) throws Exception {
		return im02DAO.repaSelect(egovMap);
	}
}
