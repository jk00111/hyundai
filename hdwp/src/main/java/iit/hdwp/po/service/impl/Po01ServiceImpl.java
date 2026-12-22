package iit.hdwp.po.service.impl;

import java.util.List;

import iit.hdwp.po.dao.Po01DAO;
import iit.hdwp.po.service.Po01Service;
import iit.hdwp.po.vo.Po01VO;
import iit.hdwp.po.vo.Po01HistVO;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Po01ServiceImpl extends EgovAbstractServiceImpl implements Po01Service {
	
	@Autowired
    private Po01DAO Po01dao;

	@Override
	public List<Po01VO> selectFarmFishList(EgovMap map) {
		return Po01dao.selectFarmFishList(map);
	}
	
	@Override
	public List<Po01VO> selectFarmStatisticList(EgovMap map) {
		return Po01dao.selectFarmStatisticList(map);
	}

	@Override
	public List<Po01HistVO> selectFarmFishHistList(EgovMap map) {
		return Po01dao.selectFarmFishHistList(map);
	}
	
	@Override
	public List<Po01HistVO> parmFishResult(EgovMap map) {
		return Po01dao.parmFishResult(map);
	}
	
	@Override
	public int farmFishSave(EgovMap map) {
		return Po01dao.farmFishSave(map);
	}
	
	@Override
	public int updateFarmFishHistStop(EgovMap map) {
		return Po01dao.updateFarmFishHistStop(map);
	}
	
	@Override
	public int updateFarmFishHistStart(EgovMap map) {
		return Po01dao.updateFarmFishHistStart(map);
	}
	
	@Override
	public Po01HistVO farmFishLastHist(EgovMap egovMap) throws Exception {
		return Po01dao.farmFishLastHist(egovMap);
	}
	
	@Override
	public int farmFishModify(EgovMap map) {
		return Po01dao.farmFishModify(map);
	}
	
	@Override
	public int farmFishDelete(EgovMap map) {
		return Po01dao.farmFishDelete(map);
	}
	
	@Override
	public Po01VO farmFishDtl(EgovMap egovMap) throws Exception {
		return Po01dao.farmFishDtl(egovMap);
	}
	
	@Override
	public int farmDelete(EgovMap map) {
		return Po01dao.farmDelete(map);
	}
}
