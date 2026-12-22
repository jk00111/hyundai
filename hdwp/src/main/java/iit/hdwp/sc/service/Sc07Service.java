package iit.hdwp.sc.service;

import iit.hdwp.sc.vo.Sc07VO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;


public interface Sc07Service {

	public List<Sc07VO> scAtrCount(EgovMap egovMap) throws Exception;

}
