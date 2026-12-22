package iit.hdLims.rs.service;

import iit.hdLims.rs.vo.Rs10VO;

import java.util.List;

import org.apache.commons.jexl2.UnifiedJEXL.Exception;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Rs08Service {

	public int saveRsRfsdChckLst(EgovMap map) throws Exception;

	public List<Rs10VO> selectRsRfsdChckLst(EgovMap map) throws Exception;

	public int confirmRsRfsdChck(EgovMap map) throws Exception;

}
