package iit.hdwp.sm.service;

import iit.hdwp.sm.vo.Sm06VO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;


public interface Sm06Service {

	public int useLogSave(EgovMap egovMap) throws Exception;

	public List<Sm06VO> selectWpUseLog(EgovMap map) throws Exception;
}
