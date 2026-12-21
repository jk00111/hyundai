package iit.hdLims.cm.service;

import iit.hdLims.cm.vo.CodeVO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Cm01Service {
	public List<CodeVO> selectUpMenuList(EgovMap map) throws Exception;
	public List<CodeVO> selectCodeComboList(EgovMap map) throws Exception;
	public List<CodeVO> selectbrand(EgovMap map) throws Exception;
	public List<CodeVO> selectDept(EgovMap map) throws Exception;
	public List<CodeVO> selectParentDept(EgovMap map) throws Exception;
	public List<CodeVO> selectLabDept(EgovMap map) throws Exception;
	public List<CodeVO> selectCodeList(EgovMap map) throws Exception;
	public List<CodeVO> selectListItmGrp(EgovMap map) throws Exception;
	public List<CodeVO> selectListLabDept(EgovMap map) throws Exception;
	public List<CodeVO> selectDepLst(EgovMap map) throws Exception;
	public List<CodeVO> selectListLabUsers(EgovMap map) throws Exception;
	public List<CodeVO> selectListPrdBigOrder(EgovMap map) throws Exception;
}
