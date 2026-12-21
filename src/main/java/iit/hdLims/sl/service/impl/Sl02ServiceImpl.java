package iit.hdLims.sl.service.impl;

import iit.hdLims.sl.dao.Sl02DAO;
import iit.hdLims.sl.service.Sl02Service;

import java.util.List;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Sl02ServiceImpl extends EgovAbstractServiceImpl implements Sl02Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Sl02DAO sl02DAO;

	@Override
	public List<EgovMap> selectListKdSpec(EgovMap egovMap) throws Exception {
		return sl02DAO.selectListKdSpec(egovMap);
	}

	@Override
	public void saveKdSpecs(EgovMap egovMap) throws Exception {
		List<EgovMap> addList = (List<EgovMap>) egovMap.get("addList");
		List<EgovMap> editList = (List<EgovMap>) egovMap.get("editList");
		if(addList.size() > 0){
			sl02DAO.insertKdSpecs(egovMap);
		}
		if(editList.size() > 0){
			sl02DAO.updateKdSpecs(egovMap);
		}
	}

	@Override
	public void deleteKdSpecs(EgovMap egovMap) throws Exception {
		sl02DAO.deleteKdSpecs(egovMap);
	}
}
