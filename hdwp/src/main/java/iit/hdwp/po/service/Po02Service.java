package iit.hdwp.po.service;

import iit.hdwp.po.vo.Po02VO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Po02Service {

	public List<Po02VO> selectFarmPlant(EgovMap map);
	
	public List<Po02VO> parmPlantResult(EgovMap map);
	
	public int farmPlantSave(EgovMap map);
	
	public Po02VO farmPlantDtl(EgovMap egovMap) throws Exception;

	public int farmPlantDelete(EgovMap map);
}
