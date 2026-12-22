package iit.hdLims.rs.service.impl;

import java.util.List;

import iit.hdLims.cm.vo.CodeVO;
import iit.hdLims.rs.dao.Rs07DAO;
import iit.hdLims.rs.service.Rs07Service;
import iit.hdLims.rs.vo.Rs10VO;

import org.apache.commons.jexl2.UnifiedJEXL.Exception;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Rs07ServiceImpl extends EgovAbstractServiceImpl implements Rs07Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Rs07DAO rs07DAO;

	@Override
	public List<Rs10VO> selectRsRfsdInfoLst(EgovMap map) throws Exception {
		return rs07DAO.selectRsRfsdInfoLst(map);
	}

	@Override
	public List<CodeVO> rsRfsdGrup1Combo(EgovMap map) throws Exception {
		return rs07DAO.rsRfsdGrup1Combo(map);
	}

	@Override
	public List<CodeVO> rsRfsdGrup2Combo(EgovMap map) throws Exception {
		return rs07DAO.rsRfsdGrup2Combo(map);
	}

	@Override
	public List<Rs10VO> selectRsRfsdChekLst(EgovMap map) throws Exception {
		return rs07DAO.selectRsRfsdChekLst(map);
	}
}
