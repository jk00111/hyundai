package iit.hdwp.sc.service;

import egovframework.rte.psl.dataaccess.util.EgovMap;
import iit.hdwp.sc.vo.Sc08VO;

import java.util.List;


public interface Sc08Service {

	public Sc08VO selectSc0801IDetail(EgovMap map) throws Exception;

	public List<Sc08VO> selectPpmMsrList(EgovMap map) throws Exception;

	public List<Sc08VO> selectSc0801IDetailList(EgovMap map) throws Exception;

	public int sc0801ISave(EgovMap map) throws Exception;

	public boolean sc0801ICheckSave(EgovMap map) throws Exception;

}
