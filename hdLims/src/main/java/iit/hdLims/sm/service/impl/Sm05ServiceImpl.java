package iit.hdLims.sm.service.impl;

import iit.hdLims.sm.dao.Sm05DAO;
import iit.hdLims.sm.service.Sm05Service;
import iit.hdLims.sm.vo.RoleGpMenuVO;
import iit.hdLims.sm.vo.RoleGpVO;

import java.util.List;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Sm05ServiceImpl extends EgovAbstractServiceImpl implements Sm05Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Sm05DAO sm05DAO;

	@Override
	public List<RoleGpVO> selectRoleGpList(EgovMap egovMap) throws Exception {
		return sm05DAO.selectRoleGpList(egovMap);
	}

	@Override
	public List<RoleGpMenuVO> selectRoleMenuList(EgovMap egovMap) throws Exception {
		return sm05DAO.selectRoleMenuList(egovMap);
	}

	@Override
	public int roleGpSave(EgovMap egovMap)  {
		int result = 0;
		try{
			sm05DAO.saveRoleGp(egovMap);
			result = 1;
		}catch(Exception e){
			result = 2;
		}
		return result;
	}

	@Override
	public int roleMenuSave(EgovMap egovMap) throws Exception {
		int result = 0;
		try{
			sm05DAO.saveRoleMenu(egovMap);
			result = 1;
		}catch(Exception e){
			result = 2;
		}
		return result;
	}
}
