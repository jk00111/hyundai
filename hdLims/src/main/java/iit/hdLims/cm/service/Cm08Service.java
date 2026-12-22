package iit.hdLims.cm.service;

import iit.hdLims.cm.vo.FarmPlantVO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Cm08Service {

	public List<FarmPlantVO> selectListFarmPlant(EgovMap egovMap) throws Exception;

}
