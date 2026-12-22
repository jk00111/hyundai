package iit.hdwp.cm.service;

import iit.hdwp.cm.vo.CodeVO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Cm01Service {
	public List<CodeVO> selectUpMenuList(EgovMap map) throws Exception;
	public List<CodeVO> selectCodeComboList(EgovMap map) throws Exception;
	public List<CodeVO> selectCodeComboPopList(EgovMap map) throws Exception;
	public List<CodeVO> selectCodeComboPopList2(EgovMap map) throws Exception;

	public List<CodeVO> selectCodeComboPopTk(EgovMap map) throws Exception;
	public List<CodeVO> selectCodeComboPopTk2(EgovMap map) throws Exception;
	public List<CodeVO> selectCodeComboPopTk3(EgovMap map) throws Exception;

	public List<CodeVO> selectbrand(EgovMap map) throws Exception;
	public List<CodeVO> selectSysim(EgovMap map) throws Exception;
	public List<CodeVO> selectDept(EgovMap map) throws Exception;
	public List<CodeVO> selectParentDept(EgovMap map) throws Exception;
	public List<CodeVO> selectLabDept(EgovMap map) throws Exception;
	public List<CodeVO> selectCodeList(EgovMap map) throws Exception;
}
