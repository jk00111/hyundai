package iit.hdLims.ar.service.impl;

import java.util.List;

import iit.hdLims.ar.dao.Ar07DAO;
import iit.hdLims.ar.service.Ar07Service;
import iit.hdLims.ar.vo.Ar07VO;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Ar07ServiceImpl extends EgovAbstractServiceImpl implements Ar07Service {
	@Autowired
	private Ar07DAO ar07DAO;
	
	@Override
	public List<Ar07VO> selectEntpPop(EgovMap egovMap) throws Exception {
		return ar07DAO.selectEntpPop(egovMap);
	}
	
	@Override
	public int estSave(EgovMap map) {
		return ar07DAO.estSave(map);
	}
	
	@Override
	public int estItemSave(EgovMap map) {
		return ar07DAO.estItemSave(map);
	}
	
	@Override
	public int estFeeSave(EgovMap map) {
		return ar07DAO.estFeeSave(map);
	}
	
	@Override
	public int arEstDelete(EgovMap map) {
		return ar07DAO.arEstDelete(map);
	}
	
	@Override
	public int estModify(EgovMap map) {
		return ar07DAO.estModify(map);
	}
	
	@Override
	public int estItemModify(EgovMap map) {
		if(map.get("delGridData") != null)
			return ar07DAO.delGridData(map);
		if(map.get("addGridData") != null)
			return ar07DAO.addGridData(map);
		if(map.get("updateGridData") != null)
			return ar07DAO.updateGridData(map);
	//	return ar07DAO.estItemModify(map);
		return 0;
	}
	
	@Override
	public int estFeeModify(EgovMap map) {
		if(map.get("delGridData03") != null)
			return ar07DAO.delGridData03(map);
		if(map.get("addGridData03") != null)
			return ar07DAO.addGridData03(map);
		if(map.get("updateGridData03") != null)
			return ar07DAO.updateGridData03(map);
	
		return 0;
	}
	
	
	@Override
	public List<Ar07VO> estSelect(EgovMap egovMap) throws Exception {
		return ar07DAO.estSelect(egovMap);
	}
	
	@Override
	public List<Ar07VO> selectestItem(EgovMap egovMap) throws Exception {
		return ar07DAO.selectestItem(egovMap);
	}
	
	@Override
	public List<Ar07VO> selectestFee(EgovMap egovMap) throws Exception {
		return ar07DAO.selectestFee(egovMap);
	}
}
