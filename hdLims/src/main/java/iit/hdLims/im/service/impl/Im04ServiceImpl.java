package iit.hdLims.im.service.impl;

import java.util.List;

import iit.hdLims.im.dao.Im04DAO;
import iit.hdLims.im.service.Im04Service;
import iit.hdLims.im.vo.Im01VO;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Im04ServiceImpl extends EgovAbstractServiceImpl implements Im04Service {
	@Autowired
	private Im04DAO im04DAO;
	
	@Override
	public int chckRstSave(EgovMap map) {
			return im04DAO.chckRstSave(map);		
	}
	
	@Override
	public int chckSave(EgovMap map) {
			return im04DAO.chckSave(map);		
	}
	
	@Override
	public int chckDelete(EgovMap map) {
			return im04DAO.chckDelete(map);		
	}
	@Override
	public int chckRstDelete(EgovMap map) {
			return im04DAO.chckRstDelete(map);		
	}
	
	@Override
	public int chckApprSave(EgovMap map) {
			return im04DAO.chckApprSave(map);		
	}
	
	@Override
	public int chckModify(EgovMap map) {
			return im04DAO.chckModify(map);		
	}
	
//	@Override
//	public int chckRstModify(EgovMap map) {
//		if(map.get("delGridData03") != null)
//			return im04DAO.delGridData03(map); 
//		if(map.get("addGridData03") != null)
//			return im04DAO.addGridData03(map);
//		if(map.get("updateGridData03") != null)
//			return im04DAO.updateGridData03(map);
//	
//		return 0;
//	}
	
	@Override
	public int chckRstModify(EgovMap map) {
		if(map.get("delGridData03") != null)
			return im04DAO.allGridData03(map); 
		if(map.get("addGridData03") != null)
			return im04DAO.allGridData03(map);
		if(map.get("updateGridData03") != null)
			return im04DAO.allGridData03(map);
	
		return 0;
	}
	
	@Override
	public List<Im01VO> chckSelect(EgovMap egovMap) throws Exception {
		return im04DAO.chckSelect(egovMap);
	}
	
	@Override
	public List<Im01VO> chckRstSelect(EgovMap egovMap) throws Exception {
		return im04DAO.chckRstSelect(egovMap);
	}
}
