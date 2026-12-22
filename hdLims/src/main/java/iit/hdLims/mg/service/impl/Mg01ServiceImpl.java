package iit.hdLims.mg.service.impl;

import java.util.List;

import iit.hdLims.mg.dao.Mg01DAO;
import iit.hdLims.mg.service.Mg01Service;
import iit.hdLims.mg.vo.Mg01VO;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Mg01ServiceImpl extends EgovAbstractServiceImpl implements Mg01Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Mg01DAO mg01DAO;

	@Override
	public List<Mg01VO> labUserSelect(EgovMap egovMap) throws Exception {
		return mg01DAO.labUserSelect(egovMap);
	}
	//경력
	@Override
	public List<Mg01VO> crqfSelect(EgovMap egovMap) throws Exception {
		return mg01DAO.crqfSelect(egovMap);
	}
	//자격증
	@Override
	public List<Mg01VO> careSelect(EgovMap egovMap) throws Exception {
		return mg01DAO.careSelect(egovMap);
	}

	//숙련도
	@Override
	public List<Mg01VO> gmCmskSelectMaster(EgovMap egovMap) throws Exception {
		return mg01DAO.gmCmskSelectMaster(egovMap);
	}

	//교육
	@Override
	public List<Mg01VO> gmEdmnSelectMaster(EgovMap egovMap) throws Exception {
		return mg01DAO.gmEdmnSelectMaster(egovMap);
	}

	//직무기술서
	@Override
	public List<Mg01VO> rsfcDtlSelectMaster(EgovMap egovMap) throws Exception {
		return mg01DAO.rsfcDtlSelectMaster(egovMap);
	}

	@Override
	public List<Mg01VO> selectRsfcData(EgovMap egovMap) throws Exception {
		return mg01DAO.selectRsfcData(egovMap);
	}

	@Override
	public Mg01VO mgLabUserRsfcSelectMaster(EgovMap egovMap) throws Exception {
		return mg01DAO.mgLabUserRsfcSelectMaster(egovMap);
	}

	@Override
	public int rscrInfoSave(EgovMap map) {
		return mg01DAO.rscrInfoSave(map);
	}

	@Override
	public int mgLabUserRsfcDtlVrscUpdate(EgovMap map) {
		return mg01DAO.mgLabUserRsfcDtlVrscUpdate(map);
	}

	@Override
	public int crqfSave(EgovMap map) {
		if(map.get("delGridData01") != null)
			return mg01DAO.allGridData01(map);
		if(map.get("addGridData01") != null)
			return mg01DAO.allGridData01(map);
		if(map.get("updateGridData01") != null)
			return mg01DAO.allGridData01(map);

		return 0;
	}
	@Override
	public int careSave(EgovMap map) {
		if(map.get("delGridData02") != null)
			return mg01DAO.allGridData02(map);
		if(map.get("addGridData02") != null)
			return mg01DAO.allGridData02(map);
		if(map.get("updateGridData02") != null)
			return mg01DAO.allGridData02(map);

		return 0;
	}
	@Override
	public String getCurrentMenuOfAuditYn(EgovMap map) throws Exception {
		return mg01DAO.getCurrentMenuOfAuditYn(map);
	}
}
