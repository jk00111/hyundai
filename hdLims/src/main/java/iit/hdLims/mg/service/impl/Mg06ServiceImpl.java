package iit.hdLims.mg.service.impl;

import java.util.List;

import iit.hdLims.mg.dao.Mg06DAO;
import iit.hdLims.mg.service.Mg06Service;
import iit.hdLims.mg.vo.Mg01VO;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Mg06ServiceImpl extends EgovAbstractServiceImpl implements Mg06Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Mg06DAO mg06DAO;

	@Override
	public int rscrRsfcSave(EgovMap map) {
		return mg06DAO.rscrRsfcSave(map);
	}

	@Override
	public int rscrRsfcSaveModify(EgovMap map) {
		return mg06DAO.rscrRsfcSaveModify(map);
	}

	@Override
	public int labUserRsfcDtlSave(EgovMap map) {
		return mg06DAO.labUserRsfcDtlSave(map);
	}

	@Override
	public int labUserRsfcDtlSaveModify(EgovMap map) {
		return mg06DAO.labUserRsfcDtlSaveModify(map);
	}

	@Override
	public List<Mg01VO> rscrRsfcSelect(EgovMap egovMap) throws Exception {
		return mg06DAO.rscrRsfcSelect(egovMap);
	}

	@Override
	public List<Mg01VO> userRsfcDtlSelectList(EgovMap egovMap) throws Exception {
		return mg06DAO.userRsfcDtlSelectList(egovMap);
	}

	@Override
	public Mg01VO mgLabUserRsfcDtlSelect(EgovMap egovMap) throws Exception {
		return mg06DAO.mgLabUserRsfcDtlSelect(egovMap);
	}

	@Override
	public int mgRsfcApprSave(EgovMap map) {
		return mg06DAO.mgRsfcApprSave(map);
	}

	@Override
	public int mgRsfcApprDtlSave(EgovMap map) {
		return mg06DAO.mgRsfcApprDtlSave(map);
	}

	@Override
	public int mgRsfcApprDtlPosSave(EgovMap map) {
		return mg06DAO.mgRsfcApprDtlPosSave(map);
	}

	@Override
	public int mgRsfcApprIdSave(EgovMap map) {
		return mg06DAO.mgRsfcApprIdSave(map);
	}

	@Override
	public int docFileSave(EgovMap map) {
		if(map.get("delGridData01") != null)
			return mg06DAO.allGridData01(map);
		if(map.get("addGridData01") != null)
			return mg06DAO.allGridData01(map);
		if(map.get("updateGridData01") != null)
			return mg06DAO.allGridData01(map);

		return 0;
	}

	@Override
	public List<Mg01VO> userFileAddList(EgovMap egovMap) throws Exception {
		return mg06DAO.userFileAddList(egovMap);
	}

	@Override
	public int rscrRsfcDelete(EgovMap map) {
		return mg06DAO.rscrRsfcDelete(map);
	}
}
