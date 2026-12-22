package iit.hdwp.sm.service.impl;

import iit.hdwp.sm.dao.Sm02DAO;
import iit.hdwp.sm.service.Sm02Service;
import iit.hdwp.sm.vo.RoleGpMenuVO;
import iit.hdwp.sm.vo.RoleGpVO;

import java.util.List;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Sm02ServiceImpl extends EgovAbstractServiceImpl implements Sm02Service {

    private static final Logger LOGGER = LoggerFactory.getLogger(Sm02ServiceImpl.class);

    @Autowired
    private Sm02DAO sm20dao;

	@Override
	public List<RoleGpVO> selectRoleGpList(EgovMap egovMap) throws Exception {
		return sm20dao.selectRoleGpList(egovMap);
	}

	@Override
	public List<RoleGpMenuVO> selectRoleMenuList(EgovMap egovMap) throws Exception {
		return sm20dao.selectRoleMenuList(egovMap);
	}

	@Override
	public int roleGpSave(EgovMap egovMap)  {
		int result = 0;
		try{
			sm20dao.saveRoleGp(egovMap);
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
			sm20dao.saveRoleMenu(egovMap);
			result = 1;
		}catch(Exception e){
			result = 2;
		}
		return result;
	}


}
