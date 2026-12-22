package iit.hdwp.sm.service;

import iit.hdwp.sm.vo.RoleGpMenuVO;
import iit.hdwp.sm.vo.RoleGpVO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;


public interface Sm02Service {

	public List<RoleGpVO> selectRoleGpList(EgovMap egovMap) throws Exception;

	public List<RoleGpMenuVO> selectRoleMenuList(EgovMap egovMap) throws Exception;

	public int roleGpSave(EgovMap egovMap) ;

	public int roleMenuSave(EgovMap egovMap) throws Exception;

}
