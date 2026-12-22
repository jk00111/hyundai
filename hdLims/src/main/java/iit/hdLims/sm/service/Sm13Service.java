package iit.hdLims.sm.service;

import java.util.List;

import iit.hdLims.ar.vo.ArReqVO;


import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Sm13Service {
	public ArReqVO selectArReq(EgovMap map) throws Exception;

	public List<ArReqVO> selectListReq(EgovMap egovMap) throws Exception;

	public ArReqVO saveArReq(EgovMap egovMap) throws Exception;

}
