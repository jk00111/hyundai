package iit.hdLims.ar.service;

import iit.hdLims.ar.vo.ArReqVO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Ar17Service {
	public List<ArReqVO> selectListReqReport(EgovMap egovMap) throws Exception;
}
