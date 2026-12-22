package iit.hdLims.mg.service;

import iit.hdLims.mg.vo.Mg01VO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Mg07Service {

	public List<Mg01VO> mgRscrRsfcSelectAppr(EgovMap egovMap) throws Exception;
	
	public List<Mg01VO> mgRscrRsfcSelectApprOutY(EgovMap egovMap) throws Exception;
	
	public int mgRsfcApprUpdate(EgovMap map)throws Exception;
	
	public int mgRsfcApprUpdateOutY(EgovMap map)throws Exception;
	
	public int mgRsfcApprCplUpdate(EgovMap map)throws Exception;
	
	public int mgRsfcApprBack2(EgovMap map)throws Exception;
	
	public int mgRsfcApprBack(EgovMap map)throws Exception;
}
