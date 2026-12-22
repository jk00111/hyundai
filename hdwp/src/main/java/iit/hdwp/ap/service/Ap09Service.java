package iit.hdwp.ap.service;

import iit.hdwp.ap.vo.ApprVO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;


public interface Ap09Service {

	public String selectAlertInfo(EgovMap map) throws Exception;

	public String selectSmsInfo(EgovMap map) throws Exception;

	public List<ApprVO> selectApprInfo(EgovMap map) throws Exception;

	public Integer saveApprState(EgovMap map);

}
