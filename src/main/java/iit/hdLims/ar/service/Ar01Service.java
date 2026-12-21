package iit.hdLims.ar.service;

import java.util.List;

import iit.hdLims.ar.vo.ArItmVO;
import iit.hdLims.ar.vo.ArReqVO;
import iit.hdLims.ar.vo.ArSmpVO;
import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Ar01Service {

	public ArReqVO selectArReq(EgovMap map) throws Exception;

	public List<ArReqVO> selectListReq(EgovMap egovMap) throws Exception;

	public List<ArSmpVO> selectListSmp(EgovMap egovMap) throws Exception;

	public List<ArItmVO> selectListItm(EgovMap egovMap) throws Exception;

	public ArReqVO saveArReq(EgovMap egovMap) throws Exception;

	public ArReqVO deleteArSmp(ArReqVO arReqVO) throws Exception;

	public ArReqVO saveArSmp(ArReqVO arReqVO) throws Exception;

	public ArReqVO deleteArItm(ArReqVO arReq) throws Exception;

	public ArReqVO saveArItm(ArReqVO arReqVO) throws Exception;

	public int insertLabelReq(EgovMap map) throws Exception;

	public ArReqVO smpCopy(EgovMap egovMap) throws Exception;

	public void cancleArReq(EgovMap egovMap) throws Exception;

	public String addSmpsItms(EgovMap egovMap) throws Exception;
}
