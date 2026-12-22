package iit.hdwp.po.service;

import iit.hdwp.po.vo.Po01VO;
import iit.hdwp.po.vo.Po01HistVO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;


public interface Po01Service {
	
	public List<Po01VO> selectFarmFishList(EgovMap map);
	
	public List<Po01VO> selectFarmStatisticList(EgovMap map);
	
	public List<Po01HistVO> selectFarmFishHistList(EgovMap map);
	
	public List<Po01HistVO> parmFishResult(EgovMap map);
	
	public int farmFishSave(EgovMap map);
	
	public int updateFarmFishHistStop(EgovMap map);
	
	public int updateFarmFishHistStart(EgovMap map);
	
	public Po01HistVO farmFishLastHist(EgovMap egovMap) throws Exception;
	
	public int farmFishModify(EgovMap map);
	
	public int farmFishDelete(EgovMap map);

	public Po01VO farmFishDtl(EgovMap egovMap) throws Exception;
	
	public int farmDelete(EgovMap map);
}
