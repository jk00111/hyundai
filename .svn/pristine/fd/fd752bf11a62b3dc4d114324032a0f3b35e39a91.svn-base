package iit.hdLims.rs.service.impl;

import java.util.List;

import org.apache.commons.jexl2.UnifiedJEXL.Exception;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import iit.hdLims.rs.dao.Rs10DAO;
import iit.hdLims.rs.service.Rs10Service;
import iit.hdLims.rs.vo.Rs10VO;
import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Rs10ServiceImpl extends EgovAbstractServiceImpl implements Rs10Service {
	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Rs10DAO rs10DAO;

	@Override
	public List<Rs10VO> selectRsRfsdGrup1Lst(EgovMap map) throws Exception {
		return rs10DAO.selectRsRfsdGrup1Lst(map);
	}

	@Override
	public int saveRsRfsdGrup1Lst(EgovMap map) throws Exception {
		int value = 0;
		if(map.get("addLst") != null && !"".equals("addLst"))
			rs10DAO.insertRsRfsdGrup1Lst(map);
		if(map.get("uptLst") != null && !"".equals("uptLst"))
			rs10DAO.updateRsRfsdGrup1Lst(map);
		value = 1;
		return value;
	}

	@Override
	public List<Rs10VO> selectRsRfsdGrup2Lst(EgovMap map) throws Exception {
		return rs10DAO.selectRsRfsdGrup2Lst(map);
	}

	@Override
	public List<Rs10VO> selectRsRfsdLst(EgovMap map) throws Exception {
		return rs10DAO.selectRsRfsdLst(map);
	}

	@Override
	public int saveRsRfsdGrup2Lst(EgovMap map) throws Exception {
		int value = 0;
		if(map.get("addLst") != null && !"".equals("addLst"))
			rs10DAO.insertRsRfsdGrup2Lst(map);
		if(map.get("uptLst") != null && !"".equals("uptLst"))
			rs10DAO.updateRsRfsdGrup2Lst(map);
		value = 1;
		return value;
	}

	@Override
	public List<Rs10VO> selectOmMtlrMstLst(EgovMap map) throws Exception {
		return rs10DAO.selectOmMtlrMstLst(map);
	}

	@Override
	public int rsRfsdLstSave(EgovMap map) throws Exception {
		int value = 0;
		if(map.get("addRfsdLst") != null || !"".equals(map.get("addRfsdLst"))) {
			value = rs10DAO.deleteRsRfsdLst(map);
			value = rs10DAO.insertRsRfsdLst(map);
		}
		value = 1;
		return value;
	}
}
