package iit.hdLims.cm.service.impl;

import java.util.List;

import iit.hdLims.cm.dao.Cm12DAO;
import iit.hdLims.cm.service.Cm12Service;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Cm12ServiceImpl extends EgovAbstractServiceImpl implements Cm12Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Cm12DAO cm12DAO;

	@Override
	public List<EgovMap> selectListKaPrdlstSe(EgovMap map) throws Exception {
		return cm12DAO.selectListKaPrdlstSe(map);
	}

	@Override
	public List<EgovMap> selectListKdPrdlstSe(EgovMap map) throws Exception {
		return cm12DAO.selectListKdPrdlstSe(map);
	}

	@Override
	public List<EgovMap> selectListKaPrdlstItm(EgovMap param) throws Exception {
		return cm12DAO.selectListKaPrdlstItm(param);
	}

	@Override
	public List<EgovMap> selectListKdPrdlstItm(EgovMap param) throws Exception {
		return cm12DAO.selectListKdPrdlstItm(param);
	}
}
