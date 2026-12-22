package iit.hdwp.cm.service.impl;

import iit.hdwp.cm.dao.Cm13DAO;
import iit.hdwp.cm.service.Cm13Service;
import iit.hdwp.mn.vo.UserInfoVO;

import java.util.List;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Cm13ServiceImpl extends EgovAbstractServiceImpl implements Cm13Service{

	private static final Logger LOGGER = LoggerFactory.getLogger(Cm11ServiceImpl.class);

	@Autowired
	private Cm13DAO cm13DAO;

	@Override
	public List<UserInfoVO> selectListLabUser(EgovMap map)throws Exception {
		return cm13DAO.selectListLabUser(map);
	}

	@Override
	public List<UserInfoVO> selectListLabUser2(EgovMap map)throws Exception {
		return cm13DAO.selectListLabUser2(map);
	}

	@Override
	public List<UserInfoVO> selectListLabUserAdd(EgovMap map)throws Exception {
		return cm13DAO.selectListLabUserAdd(map);
	}

}
