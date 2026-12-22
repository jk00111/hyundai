package iit.hdwp.sc.service;

import iit.hdwp.sc.vo.Sc03VO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;


public interface Sc03Service {

	public List<Sc03VO> selectAcitMsrList(EgovMap map) throws Exception;

	public EgovMap selectSc0301IDetail(EgovMap map) throws Exception;

	public List<Sc03VO> selectSc0301IDetailList(EgovMap map) throws Exception;

	public List<Sc03VO> selectSc0301IBrandList(EgovMap map) throws Exception;

	public int sc0301ISave(EgovMap map) throws Exception;

	public boolean sc0301ICheckSave(EgovMap map) throws Exception;

}
