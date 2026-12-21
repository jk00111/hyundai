package iit.hdLims.rs.service.impl;

import java.util.List;

import iit.hdLims.rs.dao.Rs06DAO;
import iit.hdLims.rs.service.Rs06Service;
import iit.hdLims.rs.vo.Rs05VO;

import org.apache.commons.jexl2.UnifiedJEXL.Exception;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Rs06ServiceImpl extends EgovAbstractServiceImpl implements Rs06Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Rs06DAO rs06DAO;

	@Override
	public List<Rs05VO> selectRsMdumDiarCnfmList(EgovMap map) throws Exception {
		return rs06DAO.selectRsMdumDiarCnfmList(map);
	}

	@Override
	public int updateRs0601McnfmLst(EgovMap map) throws Exception {
		int value = 0;
		value =	rs06DAO.updateRs0601McnfmLst(map);
		value = 1;
		return value;
	}
}
