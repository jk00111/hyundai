package iit.hdLims.sm.service.impl;

import java.util.List;

import iit.hdLims.sm.dao.Sm04DAO;
import iit.hdLims.sm.service.Sm04Service;
import iit.hdLims.sm.vo.Sm04VO;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Sm04ServiceImpl extends EgovAbstractServiceImpl implements Sm04Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Sm04DAO sm04DAO;
	
	@Override
	public List<Sm04VO> selectComCode(EgovMap egovMap) throws Exception {
		return sm04DAO.selectComCode(egovMap);
	}
	
	@Override
	public List<Sm04VO> selectComCodeDtl(EgovMap egovMap) throws Exception {
		return sm04DAO.selectComCodeDtl(egovMap);
	}
	
	@Override
	public void comCodeSave(EgovMap egovMap) throws Exception {
		List<EgovMap> addList = (List<EgovMap>) egovMap.get("addList");
		List<EgovMap> editList = (List<EgovMap>) egovMap.get("editList");
		if(addList.size() > 0){
			sm04DAO.insertComCode(egovMap);
		}
		if(editList.size() > 0){
			sm04DAO.updateComCode(egovMap);
		}
	}
	
	@Override
	public void comCodeDtlSave(EgovMap egovMap) throws Exception {
		List<EgovMap> addList = (List<EgovMap>) egovMap.get("addList");
		List<EgovMap> editList = (List<EgovMap>) egovMap.get("editList");
		if(addList.size() > 0){
			sm04DAO.insertComCodeDtl(egovMap);
		}
		if(editList.size() > 0){
			sm04DAO.updateComCodeDtl(egovMap);
		}
	}

}
