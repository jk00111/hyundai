package iit.hdLims.cm.service.impl;

import java.util.List;

import iit.hdLims.cm.dao.Cm09DAO;
import iit.hdLims.cm.service.Cm09Service;
import iit.hdLims.cm.vo.ComplainVO;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Cm09ServiceImpl extends EgovAbstractServiceImpl implements Cm09Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Cm09DAO cm09DAO;
	
	@Override
	public List<ComplainVO> selectListComplain(EgovMap egovMap)
			throws Exception {
		return cm09DAO.selectListComplain(egovMap);
	}
}
