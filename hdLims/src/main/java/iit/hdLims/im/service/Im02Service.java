package iit.hdLims.im.service;

import iit.hdLims.im.vo.Im01VO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Im02Service {

	public int repaSave(EgovMap map);
	
	public int repaDelete(EgovMap map);
	
	public List<Im01VO> repaSelect(EgovMap egovMap) throws Exception;
}
