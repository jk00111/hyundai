package iit.hdwp.cm.service;

import iit.hdwp.cm.vo.Cm11VO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Cm11Service {

	public List<Cm11VO> selectUserLabList(EgovMap map) throws Exception;

	public List<Cm11VO> selectUserLabList211(EgovMap map) throws Exception;

	public List<Cm11VO> selectApprGroupCombo(EgovMap map) throws Exception;

	public int apprGroupSave(EgovMap map) throws Exception;

	public int apprGroupUserSave(EgovMap map) throws Exception;

	public List<Cm11VO> selectApprGroupUserList(EgovMap map) throws Exception;

	public List<Cm11VO> selectApprLineDtl(EgovMap map) throws Exception;

	public int apprGroupDelete(EgovMap map) throws Exception;

	public int selectApprState(EgovMap map) throws Exception;

}
