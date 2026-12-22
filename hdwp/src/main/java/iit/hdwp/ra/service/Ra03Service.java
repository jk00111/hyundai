package iit.hdwp.ra.service;

import iit.hdwp.ra.vo.Ra03VO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;


public interface Ra03Service {

	public List<Ra03VO> resultSearchList(EgovMap map);
	
	public List<Ra03VO> resultSearchListMain(EgovMap map);
	
	public int reqConfmDateUpdate(EgovMap map);
}
