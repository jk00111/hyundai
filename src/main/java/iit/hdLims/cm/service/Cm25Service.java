package iit.hdLims.cm.service;

import iit.hdLims.cm.vo.FarmFishVO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Cm25Service {

	public List<FarmFishVO> selectListFarmFish(EgovMap egovMap) throws Exception;

}
