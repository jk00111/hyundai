package iit.hdLims.cm.service.impl;

import iit.hdLims.cm.dao.Cm25DAO;
import iit.hdLims.cm.service.Cm25Service;
import iit.hdLims.cm.vo.FarmFishVO;

import java.util.List;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Cm25ServiceImpl extends EgovAbstractServiceImpl implements Cm25Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Cm25DAO cm25DAO;

	@Override
	public List<FarmFishVO> selectListFarmFish(EgovMap egovMap) throws Exception {
		return cm25DAO.selectListFarmFish(egovMap);
	}
}
