package iit.hdwp.ra.service;

import iit.hdwp.ra.vo.ArReqCmtVO;
import iit.hdwp.ra.vo.Ra04VO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;


public interface Ra04Service {

	public List<Ra04VO> selectListReqRst(EgovMap map) throws Exception;
	public List<EgovMap> selectListSmpRst(EgovMap map) throws Exception;
	public List<EgovMap> selectListItmRst(EgovMap map) throws Exception;
	public List<EgovMap> selectListItmRst2(EgovMap map) throws Exception;
	public ArReqCmtVO selectReqCmt(EgovMap egovMap) throws Exception;
	public void updateReqCmt(EgovMap egovMap) throws Exception;
}
