package iit.hdLims.sm.service;

import iit.hdLims.sm.vo.Sm07VO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Sm07Service {

	public int entpSave(EgovMap egovMap) throws Exception;
	
	public List<Sm07VO> entpSelect(EgovMap egovMap) throws Exception;  
}
