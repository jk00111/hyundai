package iit.hdwp.cm.service.impl;

import java.util.List;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import iit.hdwp.cm.dao.Cm06DAO;
import iit.hdwp.cm.service.Cm06Service;
import iit.hdwp.cm.vo.Cm06VO;
import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Cm06ServiceImpl extends EgovAbstractServiceImpl implements Cm06Service {
	private static final Logger LOGGER = LoggerFactory.getLogger(Cm07ServiceImpl.class);

	@Autowired
	private Cm06DAO cm06DAO;

	@Override
	public List<Cm06VO> selectSmsGroupCombo(EgovMap map) throws Exception {
		return cm06DAO.selectSmsGroupCombo(map);
	}

	@Override
	public int smsGroupSave(EgovMap map) throws Exception {
		return cm06DAO.smsGroupSave(map);
	}

	@Override
	public int smsGroupDelete(EgovMap map) throws Exception {
		//그룹내 사원목록 삭제후...
		cm06DAO.smsGroupUserDelete(map);
		return cm06DAO.smsGroupDelete(map);
	}

	@Override
	public int smsGroupUserSave(EgovMap map) throws Exception {
		int value = 0;
		//기존 저장 사원목록 삭제 후....
		value = cm06DAO.smsGroupUserDelete(map);
		value = cm06DAO.smsGroupUserSave(map);
		return value;
	}

	@Override
	public List<Cm06VO> selectSmsGroupUserList(EgovMap map) throws Exception {
		return cm06DAO.selectSmsGroupUserList(map);
	}

	@Override
	public List<Cm06VO> selectsmsInfoUser(EgovMap map) throws Exception {
		return cm06DAO.selectsmsInfoUser(map);
	}

	@Override
	public EgovMap selectSmsInfo(EgovMap map) throws Exception {
		return cm06DAO.selectSmsInfo(map);
	}

	@Override
	public int deleteSmsAllReLst(EgovMap map) throws Exception {
		return cm06DAO.smsInfoDelete(map);
	}
}
