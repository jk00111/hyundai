package iit.hdLims.cm.service.impl;

import java.util.List;

import iit.hdLims.cm.dao.Cm11DAO;
import iit.hdLims.cm.service.Cm11Service;
import iit.hdLims.mn.vo.UserInfoVO;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Cm11ServiceImpl extends EgovAbstractServiceImpl implements Cm11Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Cm11DAO cm11DAO;
	
	@Override
	public List<UserInfoVO> selectListLabUser(EgovMap map)throws Exception {
		return cm11DAO.selectListLabUser(map);
	}
}
