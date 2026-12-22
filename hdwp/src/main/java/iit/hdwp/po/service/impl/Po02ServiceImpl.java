package iit.hdwp.po.service.impl;

import java.util.List;

import iit.hdwp.po.dao.Po02DAO;
import iit.hdwp.po.service.Po02Service;
import iit.hdwp.po.vo.Po02VO;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Po02ServiceImpl extends EgovAbstractServiceImpl implements Po02Service {
	
	@Autowired
    private Po02DAO Po02dao;

	@Override
	public List<Po02VO> selectFarmPlant(EgovMap map) {
		return Po02dao.selectFarmPlant(map);
	
	}
	
	@Override
	public List<Po02VO> parmPlantResult(EgovMap map) {
		return Po02dao.parmPlantResult(map);
	
	}
	
	@Override
	public int farmPlantSave(EgovMap map) {
		return Po02dao.farmPlantSave(map);
	}
	
	@Override
	public Po02VO farmPlantDtl(EgovMap egovMap) throws Exception {
		return Po02dao.farmPlantDtl(egovMap);
	}
	
	@Override
	public int farmPlantDelete(EgovMap map) {
		return Po02dao.farmPlantDelete(map);
	}
}
