package iit.hdwp.cm.service;

import iit.hdwp.cm.vo.Cm07VO;
import iit.hdwp.cm.vo.CodeVO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Cm07Service {

	public List<Cm07VO> selectOrganizationList(EgovMap map) throws Exception;

	public List<Cm07VO> selectUserList(EgovMap egovMap) throws Exception;

	public List<Cm07VO> selectSelUserList(EgovMap map) throws Exception;

	public List<Cm07VO> selectGroupCombo(EgovMap map) throws Exception;

	public int alertGroupSave(EgovMap map) throws Exception;

	public int alertGroupDelete(EgovMap map) throws Exception;

	public int alertGroupUserSave(EgovMap map) throws Exception;

	public void alertInfoConfmDtUpdate(EgovMap map) throws Exception;

	public List<Cm07VO> selectGroupUserList(EgovMap map) throws Exception;

	public List<Cm07VO> selectAlertInfoUserList(EgovMap map) throws Exception;

	public int alertDeptGroupSave(EgovMap map) throws Exception;

	public List<CodeVO> selectDeptMstCombo(EgovMap map) throws Exception;

	public List<CodeVO> selectDeptMstDtlLst(EgovMap map) throws Exception;

	public int deleteAlertDeptGroup(EgovMap map) throws Exception;

	public List<CodeVO> selectParentDeptCombo(EgovMap map) throws Exception;
}
