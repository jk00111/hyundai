package iit.hdLims.cm.service.impl;

import java.util.List;

import iit.hdLims.cm.dao.Cm08DAO;
import iit.hdLims.cm.service.Cm08Service;
import iit.hdLims.cm.vo.FarmPlantVO;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Cm08ServiceImpl extends EgovAbstractServiceImpl implements Cm08Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Cm08DAO cm08DAO;

	@Override
	public List<FarmPlantVO> selectListFarmPlant(EgovMap egovMap) throws Exception {
		return cm08DAO.selectListFarmPlant(egovMap);
	}
}
