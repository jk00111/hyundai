package iit.hdLims.cm.service.impl;

import java.util.List;

import iit.hdLims.cm.dao.Cm04DAO;
import iit.hdLims.cm.service.Cm04Service;
import iit.hdLims.cm.vo.Cm04VO;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Cm04ServiceImpl extends EgovAbstractServiceImpl implements Cm04Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Cm04DAO cm04DAO;
	
	@Override
	public List<Cm04VO> selectDeptUser(EgovMap egovMap)
			throws Exception {
		return cm04DAO.selectDeptUser(egovMap);
	}
}
