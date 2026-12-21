package iit.hdLims.dc.service.impl;

import java.util.List;

import iit.hdLims.dc.dao.Dc02DAO;
import iit.hdLims.dc.service.Dc02Service;
import iit.hdLims.dc.vo.Dc02VO;

import org.apache.commons.jexl2.UnifiedJEXL.Exception;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Dc02ServiceImpl extends EgovAbstractServiceImpl implements Dc02Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Dc02DAO dc02DAO;

	@Override
	public List<Dc02VO> selectDcJudgeLst(EgovMap map) throws Exception {
		return dc02DAO.selectDcJudgeLst(map);
	}

	@Override
	public int dc0201Msave(EgovMap map) throws Exception {
		int value = 0;
		if(map.get("judgeIdx") != null && !"".equals(map.get("judgeIdx")))
			value = dc02DAO.updateDcJudge(map);
		else
			value = dc02DAO.insertDcJudge(map);
		return value;
	}

	@Override
	public int dc0201Mdel(EgovMap map) throws Exception {
		return dc02DAO.deleteDcJudge(map);
	}

	@Override
	public int dc0201Mconfirm(EgovMap map) throws Exception {
		int value = 0;
		//저장 선진행
		value = dc0201Msave(map);
		value = dc02DAO.dc0201Mconfirm(map);
		return value;
	}
}
