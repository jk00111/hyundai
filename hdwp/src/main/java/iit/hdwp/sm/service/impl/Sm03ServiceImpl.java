package iit.hdwp.sm.service.impl;

import iit.hdwp.sm.dao.Sm03DAO;
import iit.hdwp.sm.service.Sm03Service;
import iit.hdwp.sm.vo.RoleGpUserVO;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Sm03ServiceImpl extends EgovAbstractServiceImpl implements Sm03Service {

	@Autowired
	private Sm03DAO sm03DAO;

	@Override
	public List<RoleGpUserVO> selectRoleUserList(EgovMap egovMap) throws Exception {
		return sm03DAO.selectRoleUserList(egovMap);
	}

	@Override
	public int saveRoleUser(EgovMap egovMap) throws Exception {
		int result = 0;
		try{
			sm03DAO.saveRoleUser(egovMap);
			result = 1;
		}catch(Exception e){
			result = 2;
		}
		return result;
	}

}
