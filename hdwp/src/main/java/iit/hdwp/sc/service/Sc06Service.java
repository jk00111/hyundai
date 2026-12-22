package iit.hdwp.sc.service;

import iit.hdwp.sc.vo.Sc06VO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;


public interface Sc06Service {

	public List<Sc06VO> selectAtpSpecList(EgovMap map) throws Exception;

	public int sc0601CSave(EgovMap map) throws Exception;

}
