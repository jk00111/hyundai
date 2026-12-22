package iit.hdLims.sm.service;

import iit.hdLims.sm.vo.RoleGpUserVO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Sm06Service {

	public List<RoleGpUserVO> selectRoleUserList(EgovMap egovMap) throws Exception;

	public int saveRoleUser(EgovMap egovMap) throws Exception;

}
