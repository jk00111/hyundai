package iit.hdLims.sm.service.impl;

import java.util.List;

import iit.hdLims.sm.dao.Sm06DAO;
import iit.hdLims.sm.service.Sm06Service;
import iit.hdLims.sm.vo.RoleGpUserVO;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Sm06ServiceImpl extends EgovAbstractServiceImpl implements Sm06Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Sm06DAO sm06DAO;

	@Override
	public List<RoleGpUserVO> selectRoleUserList(EgovMap egovMap) throws Exception {
		return sm06DAO.selectRoleUserList(egovMap);
	}

	@Override
	public int saveRoleUser(EgovMap egovMap) throws Exception {
		int result = 0;
		try{
			sm06DAO.saveRoleUser(egovMap);
			result = 1;
		}catch(Exception e){
			result = 2;
		}
		return result;
	}
}
