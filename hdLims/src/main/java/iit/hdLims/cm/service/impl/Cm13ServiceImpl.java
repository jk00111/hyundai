package iit.hdLims.cm.service.impl;

import java.util.List;

import iit.hdLims.cm.dao.Cm13DAO;
import iit.hdLims.cm.service.Cm13Service;
import iit.hdLims.cm.vo.AnalysisVO;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Cm13ServiceImpl extends EgovAbstractServiceImpl implements Cm13Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Cm13DAO cm13DAO;

	@Override
	public List<AnalysisVO> selectListAnalysis(EgovMap egovMap) throws Exception {
		return cm13DAO.selectListAnalysis(egovMap);
	}
}
