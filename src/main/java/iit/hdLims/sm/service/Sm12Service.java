package iit.hdLims.sm.service;

import iit.hdLims.sm.vo.Sm12VO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Sm12Service {
	public void insertHist(EgovMap param, String reqYn, String smpYn, String itmYn, String DelYn, Integer etc) throws Exception;

	public List<Sm12VO> selectListAudittrail(EgovMap egovMap) throws Exception;

	public int auditTrail(EgovMap map) throws Exception;
}
