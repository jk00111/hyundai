package iit.hdLims.ar.service;

import iit.hdLims.ar.vo.Ar07VO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Ar07Service {

	public List<Ar07VO> selectEntpPop(EgovMap egovMap) throws Exception;  
	
	public int estSave(EgovMap egovMap) throws Exception;
	
	public List<Ar07VO> estSelect(EgovMap egovMap) throws Exception;

	public int estItemSave(EgovMap egovMap) throws Exception;
	
	public int estFeeSave(EgovMap egovMap) throws Exception;
	
	public int arEstDelete(EgovMap egovMap) throws Exception;
	
	public int estModify(EgovMap egovMap) throws Exception;
	
	public int estItemModify(EgovMap egovMap) throws Exception;
	
	public int estFeeModify(EgovMap egovMap) throws Exception;
	
	public List<Ar07VO> selectestItem(EgovMap egovMap) throws Exception;
	
	public List<Ar07VO> selectestFee(EgovMap egovMap) throws Exception;
}
