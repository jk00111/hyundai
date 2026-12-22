package iit.hdLims.om.service;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Om08Service {

	public List<EgovMap> selectOmMtlrIvtrOutList(EgovMap map) throws Exception;

	public int updateOmMtlrIvtrOutLst(EgovMap map) throws Exception;

}
