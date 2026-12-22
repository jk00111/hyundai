package iit.hdwp.in.service;

import iit.hdwp.in.vo.In04VO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;


public interface In04Service {

	public List<In04VO> selectEdcList(EgovMap map) throws Exception;

	public int edcSave(EgovMap map) throws Exception;
	
	public int edcOpenYnReSave(EgovMap map) throws Exception;

	public In04VO selectEdc(EgovMap egovMap) throws Exception;

	public In04VO selectEdcDtl(EgovMap egovMap) throws Exception;

	public int edcDelete(EgovMap map) throws Exception;
}
