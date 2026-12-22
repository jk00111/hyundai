package iit.hdwp.sc.service;

import java.util.List;

import iit.hdwp.sc.vo.Sc05VO;
import egovframework.rte.psl.dataaccess.util.EgovMap;


public interface Sc05Service {

	public Sc05VO selectSc0501IDetail(EgovMap map) throws Exception;

	public List<Sc05VO> selectAtpMsrList(EgovMap map) throws Exception;

	public List<Sc05VO> selectSc0501IDetailList(EgovMap map) throws Exception;

	public Sc05VO selectSpecVal(EgovMap map) throws Exception;

	public int sc0501ISave(EgovMap map) throws Exception;

	public boolean sc0501ICheckSave(EgovMap map) throws Exception;

}
