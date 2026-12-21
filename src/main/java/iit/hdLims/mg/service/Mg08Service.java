package iit.hdLims.mg.service;

import iit.hdLims.mg.vo.Mg01VO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Mg08Service {
	
	public List<Mg01VO> rsfcMstSelect(EgovMap egovMap) throws Exception;
	
	public int rsfcDtlSave(EgovMap map)throws Exception;
	
	public List<Mg01VO> rsfcDtlSelect(EgovMap egovMap) throws Exception;

}
