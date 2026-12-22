package iit.hdwp.sm.service;

import iit.hdwp.sm.vo.RoleGpUserVO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;


public interface Sm03Service {

	public List<RoleGpUserVO> selectRoleUserList(EgovMap egovMap) throws Exception;
	public int saveRoleUser(EgovMap egovMap) throws Exception;
}
