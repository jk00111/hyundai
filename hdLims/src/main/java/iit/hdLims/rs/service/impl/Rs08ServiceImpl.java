package iit.hdLims.rs.service.impl;

import java.util.List;

import iit.hdLims.rs.dao.Rs08DAO;
import iit.hdLims.rs.service.Rs08Service;
import iit.hdLims.rs.vo.Rs10VO;

import org.apache.commons.jexl2.UnifiedJEXL.Exception;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Rs08ServiceImpl extends EgovAbstractServiceImpl implements Rs08Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Rs08DAO rs08DAO;

	@Override
	public int saveRsRfsdChckLst(EgovMap map) throws Exception {
		int value = 0;
		if(map.get("rfsdChckIdx") != null && !"".equals(map.get("rfsdChckIdx"))) {
			value = rs08DAO.deleteRsRfsdChckLst(map);
			value = rs08DAO.updateRsRfsdChck(map);
		} else
			value = rs08DAO.insertRsRfsdChck(map);

		value = rs08DAO.insertRsRfsdChckLst(map);
		value = 1;
		return value;
	}

	@Override
	public List<Rs10VO> selectRsRfsdChckLst(EgovMap map) throws Exception {
		return rs08DAO.selectRsRfsdChckLst(map);
	}

	@Override
	public int confirmRsRfsdChck(EgovMap map) throws Exception {
		return rs08DAO.confirmRsRfsdChck(map);
	}
}
