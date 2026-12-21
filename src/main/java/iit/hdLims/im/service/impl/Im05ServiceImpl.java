package iit.hdLims.im.service.impl;

import java.util.List;

import iit.hdLims.im.dao.Im05DAO;
import iit.hdLims.im.service.Im05Service;
import iit.hdLims.im.vo.Im01VO;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Im05ServiceImpl extends EgovAbstractServiceImpl implements Im05Service {
	@Autowired
	private Im05DAO im05DAO;
	
	@Override
	public List<Im01VO> chckApprSelect(EgovMap egovMap) throws Exception {
		return im05DAO.chckApprSelect(egovMap);
	}
	
	@Override
	public int skilChckApprSave(EgovMap map) {
			return im05DAO.skilChckApprSave(map);		
	}
}
