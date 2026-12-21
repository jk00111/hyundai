package iit.hdLims.im.service.impl;

import java.util.List;

import iit.hdLims.im.dao.Im03DAO;
import iit.hdLims.im.service.Im03Service;
import iit.hdLims.im.vo.Im01VO;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Im03ServiceImpl extends EgovAbstractServiceImpl implements Im03Service {
	@Autowired
	private Im03DAO im03DAO;
	
	@Override
	public int pofrSave(EgovMap map) {
		return im03DAO.pofrSave(map);
	}
	@Override
	public List<Im01VO> pofrSelect(EgovMap egovMap) throws Exception {
		return im03DAO.pofrSelect(egovMap);
	}
}
