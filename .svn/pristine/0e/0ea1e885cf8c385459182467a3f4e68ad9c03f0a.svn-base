package iit.hdLims.mg.service.impl;

import java.util.List;

import iit.hdLims.mg.dao.Mg04DAO;
import iit.hdLims.mg.service.Mg04Service;
import iit.hdLims.mg.vo.Mg01VO;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Mg04ServiceImpl extends EgovAbstractServiceImpl implements Mg04Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Mg04DAO mg04DAO;

	@Override
	public int edmnSave(EgovMap map) {
		return mg04DAO.edmnSave(map);
	}

	@Override
	public int edmnModify(EgovMap map) {
		return mg04DAO.edmnModify(map);
	}

	@Override
	public int gmEdmnApprSave(EgovMap map) throws Exception {
		/*승인*/
		int apprId = mg04DAO.gmEdmnApprSave(map); //apprLine
		mg04DAO.gmEdmnApprDtlSave(map); //apprLineDtl
		mg04DAO.gmEdmnApprDtlPosSave(map); //nowPos
		mg04DAO.gmEdmnApprIdSave(map); //table apprId update

		return apprId;
	}

	@Override
	public int gmEdmnApprDtlSave(EgovMap map) throws Exception {
		return mg04DAO.gmEdmnApprDtlSave(map);
	}

	@Override
	public int gmEdmnApprDtlPosSave(EgovMap map) throws Exception {
		return mg04DAO.gmEdmnApprDtlPosSave(map);
	}

	@Override
	public int gmEdmnApprIdSave(EgovMap map) throws Exception {
		return mg04DAO.gmEdmnApprIdSave(map);
	}


	@Override
	public int edmnUserSave(EgovMap map) {
		if(map.get("delGridData03") != null)
			return mg04DAO.allGridData03(map);
		if(map.get("addGridData03") != null)
			return mg04DAO.allGridData03(map);
		if(map.get("updateGridData03") != null)
			return mg04DAO.allGridData03(map);

		return 0;
	}

	@Override
	public List<Mg01VO> gmEdmnSelect(EgovMap egovMap) throws Exception {
		return mg04DAO.gmEdmnSelect(egovMap);
	}

	@Override
	public List<Mg01VO> gmEdmnUserSelect(EgovMap egovMap) throws Exception {
		return mg04DAO.gmEdmnUserSelect(egovMap);
	}

	@Override
	public List<Mg01VO> posiitonSelect(EgovMap egovMap) throws Exception {
		return mg04DAO.posiitonSelect(egovMap);
	}

	@Override
	public List<Mg01VO> posiitonSelectEdu(EgovMap egovMap) throws Exception {
		return mg04DAO.posiitonSelectEdu(egovMap);
	}

	@Override
	public List<Mg01VO> apprNameList(EgovMap egovMap) throws Exception {
		return mg04DAO.apprNameList(egovMap);
	}

	@Override
	public int edmnDel(EgovMap egovMap) throws Exception {
		mg04DAO.edmnDelSub(egovMap);
		int value = mg04DAO.edmnDelMain(egovMap);
		return value;
	}
}
