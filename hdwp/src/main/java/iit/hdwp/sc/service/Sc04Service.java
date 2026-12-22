package iit.hdwp.sc.service;

import iit.hdwp.sc.vo.Sc04VO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;


public interface Sc04Service {

	public List<Sc04VO> selectTprtMsrList(EgovMap map) throws Exception;

	public Sc04VO selectSc0401IDetail(EgovMap map) throws Exception;

	public int sc0401ISave(EgovMap map) throws Exception;

	public List<Sc04VO> selectSc0401IDetailList(EgovMap map) throws Exception;

	public boolean sc0401ICheckSave(EgovMap map) throws Exception;

}
