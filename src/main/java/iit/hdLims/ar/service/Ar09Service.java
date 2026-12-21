package iit.hdLims.ar.service;

import iit.hdLims.ar.vo.ArItmVO;
import iit.hdLims.ar.vo.ArReqVO;
import iit.hdLims.ar.vo.ArSmpVO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Ar09Service {

	public List<ArReqVO> selectListInputReq(EgovMap egovMap) throws Exception;

	public List<ArSmpVO> selectListInputSmp(EgovMap egovMap) throws Exception;

	public List<ArItmVO> selectListInputItm(EgovMap egovMap) throws Exception;

	public List<ArItmVO> selectListItmReptit(EgovMap egovMap) throws Exception;

	public ArReqVO updateRstInt(ArReqVO arReqVO) throws Exception;

	public ArItmVO insertItmReptit(ArItmVO arItmVO) throws Exception;

	public ArItmVO rstIntReJect(ArItmVO arItmVO) throws Exception;

	public List<ArItmVO> selectListRstIntStats(EgovMap egovMap) throws Exception;

	public ArReqVO updateRstIntCheck(ArReqVO arReqVO) throws Exception;

}
