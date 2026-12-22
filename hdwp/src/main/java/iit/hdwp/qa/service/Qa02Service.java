package iit.hdwp.qa.service;

import iit.hdwp.qa.vo.AuintVO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;


public interface Qa02Service {

	public AuintVO selectAuint(EgovMap egovMap) throws Exception;

	public List<AuintVO> selectListAuint(EgovMap egovMap) throws Exception;

	public Integer saveAuint(EgovMap egovMap) throws Exception;
	
	public int auintDelete(EgovMap map) throws Exception;
}
