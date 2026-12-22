package iit.hdLims.mg.service.impl;

import java.util.List;

import iit.hdLims.mg.dao.Mg02DAO;
import iit.hdLims.mg.service.Mg02Service;
import iit.hdLims.mg.vo.Mg01VO;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Mg02ServiceImpl extends EgovAbstractServiceImpl implements Mg02Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Mg02DAO mg02DAO;

	@Override
	public int cmskSave(EgovMap map) {
		return mg02DAO.cmskSave(map);
	}

	@Override
	public int cmskModify(EgovMap map) {
		return mg02DAO.cmskModify(map);
	}

	@Override
	public int cmskDel(EgovMap map) {
		return mg02DAO.cmskDel(map);
	}

	@Override
	public int gmCmskApprSave(EgovMap map) {
		return mg02DAO.gmCmskApprSave(map);
	}

	@Override
	public int gmCmskApprDtlSave(EgovMap map) {
		return mg02DAO.gmCmskApprDtlSave(map);
	}

	@Override
	public int gmCmskApprDtlPosSave(EgovMap map) {
		return mg02DAO.gmCmskApprDtlPosSave(map);
	}

	@Override
	public int gmCmskApprIdSave(EgovMap map) {
		return mg02DAO.gmCmskApprIdSave(map);
	}


	@Override
	public int cmskUserSave(EgovMap map) {
		if(map.get("delGridData03") != null)
			return mg02DAO.allGridData03(map);
		if(map.get("addGridData03") != null)
			return mg02DAO.allGridData03(map);
		if(map.get("updateGridData03") != null)
			return mg02DAO.allGridData03(map);

		return 0;
	}

	@Override
	public List<Mg01VO> gmCmskSelect(EgovMap egovMap) throws Exception {
		return mg02DAO.gmCmskSelect(egovMap);
	}

	@Override
	public List<Mg01VO> gmCmskUserSelect(EgovMap egovMap) throws Exception {
		return mg02DAO.gmCmskUserSelect(egovMap);
	}

}
