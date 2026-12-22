package iit.hdLims.ar.service;

import iit.hdLims.ar.vo.ArReqCmtVO;
import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Ar12Service {

	public ArReqCmtVO selectReqCmt(EgovMap egovMap) throws Exception;

	public void saveReqCmt(EgovMap egovMap) throws Exception;

	public void saveReqCmtAppr(EgovMap egovMap) throws Exception;

	public void updateInputReqSum(EgovMap egovMap) throws Exception;

	public void rejectInputReqSum(EgovMap egovMap) throws Exception;

	public String selectRsfcSe(EgovMap egovMap) throws Exception;

}
