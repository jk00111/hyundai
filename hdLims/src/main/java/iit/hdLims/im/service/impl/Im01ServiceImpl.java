package iit.hdLims.im.service.impl;

import java.util.List;

import iit.hdLims.im.dao.Im01DAO;
import iit.hdLims.im.service.Im01Service;
import iit.hdLims.im.vo.Im01VO;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Im01ServiceImpl extends EgovAbstractServiceImpl implements Im01Service {
	@Autowired
	private Im01DAO im01DAO;
	
	@Override
	public int intmSave(EgovMap map) {
		return im01DAO.intmSave(map);
	}
	
	@Override
	public List<Im01VO> intmSelect(EgovMap egovMap) throws Exception {
		return im01DAO.intmSelect(egovMap);
	}
	
	@Override
	public Im01VO fileSeqSelect(EgovMap egovMap) throws Exception {
		return im01DAO.fileSeqSelect(egovMap);
	}
}
