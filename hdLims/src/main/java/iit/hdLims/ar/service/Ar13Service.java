package iit.hdLims.ar.service;

import iit.hdLims.ar.vo.ArApprVO;
import iit.hdLims.ar.vo.ArReqVO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Ar13Service {

	public List<ArReqVO> selectListApprReq(EgovMap egovMap) throws Exception;

	public List<ArApprVO> selectListRstApprDtl(EgovMap egovMap) throws Exception;

	public int updateRstAppr(EgovMap egovMap) throws Exception;

	public void updateRstAllAppr(EgovMap egovMap) throws Exception;

}
