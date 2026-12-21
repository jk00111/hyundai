package iit.hdLims.sl.service.impl;

import iit.hdLims.sl.dao.Sl01DAO;
import iit.hdLims.sl.service.Sl01Service;

import java.util.List;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Sl01ServiceImpl extends EgovAbstractServiceImpl implements Sl01Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Sl01DAO sl01DAO;

	@Override
	public List<EgovMap> selectListKdPrdlstCl(EgovMap egovMap) throws Exception {
		return sl01DAO.selectListKdPrdlstCl(egovMap);
	}

	@Override
	public void savePrdlst(EgovMap egovMap) throws Exception {
		List<EgovMap> addList = (List<EgovMap>) egovMap.get("addList");
		List<EgovMap> editList = (List<EgovMap>) egovMap.get("editList");
		if(addList.size() > 0){
			sl01DAO.insertPrdlsts(egovMap);
		}
		if(editList.size() > 0){
			sl01DAO.updatePrdlsts(egovMap);
		}
	}
}
