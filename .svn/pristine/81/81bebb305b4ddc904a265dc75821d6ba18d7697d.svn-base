package iit.hdLims.ad.service;

import iit.hdLims.ad.vo.Ad01Sub02VO;
import iit.hdLims.ad.vo.Ad01VO;
import iit.hdLims.ar.vo.ArItmVO;
import iit.hdLims.ar.vo.ArReqVO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Ad01Service {

	public List<ArReqVO> selectListInputReq(EgovMap map) throws Exception;

	public List<ArItmVO> selectListInputItmGrp(EgovMap egovMap) throws Exception;

	public List<ArItmVO> selectListInputItmGrpAd(EgovMap egovMap) throws Exception;

	public List<Ad01VO> selectListInputSmp(EgovMap map) throws Exception;

	public List<Ad01VO> selectMcrnDiarDtlLst(EgovMap map) throws Exception;

	public int adMcrnDiarSave(EgovMap map) throws Exception;

	public List<Ad01Sub02VO> selectAd0101PLst(EgovMap map) throws Exception;

	public int deleteAdMcrnDiarSDtl(EgovMap map) throws Exception;

	public String checkArReqState(EgovMap map) throws Exception;

	public EgovMap selectAd0101Pdefault(EgovMap map) throws Exception;

	public List<Ad01Sub02VO> selectAd0101PLst2(EgovMap map) throws Exception;

	public String selectAd0101PEtc(EgovMap map) throws Exception;
}
