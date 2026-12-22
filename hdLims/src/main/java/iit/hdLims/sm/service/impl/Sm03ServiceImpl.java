package iit.hdLims.sm.service.impl;

import java.util.List;

import iit.hdLims.cm.vo.OrganizationVO;
import iit.hdLims.mn.vo.UserInfoVO;
import iit.hdLims.sm.dao.Sm03DAO;
import iit.hdLims.sm.service.Sm03Service;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Sm03ServiceImpl extends EgovAbstractServiceImpl implements Sm03Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Sm03DAO sm03DAO;

	@Override
	public List<UserInfoVO> selectUserList(EgovMap egovMap) throws Exception {
		return sm03DAO.selectUserList(egovMap);
	}

	@Override
	public List<UserInfoVO> selectSelUserList(EgovMap egovMap) throws Exception {
		return sm03DAO.selectSelUserList(egovMap);
	}

	@Override
	public List<UserInfoVO> selectDrmUserList(EgovMap egovMap) throws Exception {
		return sm03DAO.selectDrmUserList(egovMap);
	}

	@Override
	public List<UserInfoVO> selectSelDrmUserList(EgovMap egovMap) throws Exception {
		return sm03DAO.selectSelDrmUserList(egovMap);
	}

	@Override
	public int saveSmUser(EgovMap egovMap) throws Exception {
		int result = 0;
		try{
			sm03DAO.saveSmUser(egovMap);
			result = 1;
		}catch(Exception e){
			log.debug(e.getMessage());
			result = 2;
		}
		return result;
	}

	@Override
	public int reSetPw(EgovMap egovMap) throws Exception {
		int result = 0;
		try{
			sm03DAO.reSetPw(egovMap);
			result = 1;
		}catch(Exception e){
			log.debug(e.getMessage());
			result = 2;
		}
		return result;
	}

	@Override
	public List<OrganizationVO> selectOrganizationList(EgovMap egovMap) throws Exception {
		return sm03DAO.selectOrganizationList(egovMap);
	}
}
