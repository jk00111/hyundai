package iit.hdLims.rs.service;

import iit.hdLims.rs.vo.Rs10VO;

import java.util.List;

import org.apache.commons.jexl2.UnifiedJEXL.Exception;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Rs10Service {

	public List<Rs10VO> selectRsRfsdGrup1Lst(EgovMap map) throws Exception;

	public int saveRsRfsdGrup1Lst(EgovMap map) throws Exception;

	public List<Rs10VO> selectRsRfsdGrup2Lst(EgovMap map) throws Exception;

	public List<Rs10VO> selectRsRfsdLst(EgovMap map) throws Exception;

	public int saveRsRfsdGrup2Lst(EgovMap map) throws Exception;

	public List<Rs10VO> selectOmMtlrMstLst(EgovMap map) throws Exception;

	public int rsRfsdLstSave(EgovMap map) throws Exception;

}
