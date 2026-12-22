package iit.hdwp.sm.service.impl;

import iit.hdwp.mn.vo.UserInfoVO;
import iit.hdwp.sm.dao.Sm04DAO;
import iit.hdwp.sm.service.Sm04Service;

import java.util.List;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Sm04ServiceImpl extends EgovAbstractServiceImpl implements Sm04Service {

	private static final Logger LOGGER = LoggerFactory.getLogger(Sm04ServiceImpl.class);

	@Autowired
	private Sm04DAO sm04DAO;

	@Override
	public List<UserInfoVO> selectUserList(EgovMap egovMap) throws Exception {
		return sm04DAO.selectUserList(egovMap);
	}

	@Override
	public List<UserInfoVO> selectSelUserList(EgovMap egovMap) throws Exception {
		return sm04DAO.selectSelUserList(egovMap);
	}

	@Override
	public List<UserInfoVO> selectDrmUserList(EgovMap egovMap) throws Exception {
		return sm04DAO.selectDrmUserList(egovMap);
	}

	@Override
	public List<UserInfoVO> selectSelDrmUserList(EgovMap egovMap) throws Exception {
		return sm04DAO.selectSelDrmUserList(egovMap);
	}

	@Override
	public int saveSmUser(EgovMap egovMap) throws Exception {
		int result = 0;
		try{
			sm04DAO.saveSmUser(egovMap);
			result = 1;
		}catch(Exception e){
			LOGGER.debug(e.getMessage());
			result = 2;
		}
		return result;
	}

	@Override
	public int reSetPw(EgovMap egovMap) throws Exception {
		int result = 0;
		try{
			sm04DAO.reSetPw(egovMap);
			result = 1;
		}catch(Exception e){
			LOGGER.debug(e.getMessage());
			result = 2;
		}
		return result;
	}

	@Override
	public Integer selectUserCnt(EgovMap egovMap) throws Exception {
		return sm04DAO.selectUserCnt(egovMap);
	}

	@Override
	public int resetEndUser(EgovMap egovMap) throws Exception {
		return sm04DAO.resetEndUser(egovMap);
	}

}
