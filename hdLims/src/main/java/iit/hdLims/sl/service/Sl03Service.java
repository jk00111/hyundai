package iit.hdLims.sl.service;

import iit.hdLims.sl.vo.Sl03VO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Sl03Service {

	public int slTestMthSave(EgovMap map)throws Exception;
	
	public List<Sl03VO> slTestMthSelect(EgovMap egovMap) throws Exception;
}
