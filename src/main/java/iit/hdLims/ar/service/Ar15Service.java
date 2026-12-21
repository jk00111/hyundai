package iit.hdLims.ar.service;

import iit.hdLims.ar.vo.ArItmVO;
import iit.hdLims.ar.vo.ArReqVO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Ar15Service {

	public List<ArReqVO> selectListReqStatus(EgovMap egovMap) throws Exception;

	public void reqCopy(EgovMap egovMap) throws Exception;

	public void skillApprReturn(EgovMap egovMap) throws Exception;

	public List<ArItmVO> selectListApprRgtDtl(EgovMap egovMap) throws Exception;
}
