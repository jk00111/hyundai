package iit.hdLims.ad.service;

import iit.hdLims.ad.vo.Ad01VO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Ad02Service {

	public List<Ad01VO> selectItmSmpLst(EgovMap map) throws Exception;

	public List<Ad01VO> selectPopSmpList(EgovMap map) throws Exception;

	public List<Ad01VO> selectAddInfoList(EgovMap map) throws Exception;

	public int updateAdItmDiarFileIdLst(EgovMap map) throws Exception;

	public int deleteAdItmDiarFileId(EgovMap map) throws Exception;

	public int deleteAddInfoList(EgovMap map) throws Exception;

	public int insertAddInfoList(EgovMap map) throws Exception;

	public int updateAddInfoList(EgovMap map) throws Exception;

}
