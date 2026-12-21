package iit.hdLims.sl.service;

import iit.hdLims.sl.vo.Sl03VO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Sl05Service {

	public int saveSlTestMthItem(EgovMap map)throws Exception;
	
	public List<Sl03VO> slTestMthSelectItm(EgovMap egovMap) throws Exception;
}
