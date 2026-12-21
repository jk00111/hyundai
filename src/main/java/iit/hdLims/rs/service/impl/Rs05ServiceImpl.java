package iit.hdLims.rs.service.impl;

import java.util.List;

import iit.hdLims.rs.dao.Rs01DAO;
import iit.hdLims.rs.dao.Rs05DAO;
import iit.hdLims.rs.service.Rs05Service;
import iit.hdLims.rs.vo.Rs01VO;
import iit.hdLims.rs.vo.Rs05VO;

import org.apache.commons.jexl2.UnifiedJEXL.Exception;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Rs05ServiceImpl extends EgovAbstractServiceImpl implements Rs05Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Rs05DAO rs05DAO;

	@Autowired
	private Rs01DAO rs01DAO;

	@Override
	public List<Rs05VO> selectRs0501Plist(EgovMap map) throws Exception {
		return rs05DAO.selectRs0501Plist(map);
	}

	@Override
	public int rs0501Psave(EgovMap map) throws Exception {
		int value = 0;
		if(map.get("saveType") != null && "I".equals(map.get("saveType")))
			value = rs05DAO.insertRs0501P(map);
		else if(map.get("saveType") != null && "U".equals(map.get("saveType")))
			value = rs05DAO.updateRs0501P(map);
		return value;
	}

	@Override
	public List<Rs05VO> selectRs0501Mlist(EgovMap map) throws Exception {
		return rs05DAO.selectRs0501Mlist(map);
	}

	@Override
	public int rs0501Msave(EgovMap map) throws Exception {
		int value = 0;
		if(map.get("saveType") != null && "I".equals(map.get("saveType")))
			value = rs05DAO.insertRs0501M(map);
		else if(map.get("saveType") != null && "U".equals(map.get("saveType")))
			value = rs05DAO.updateRs0501M(map);
		return value;
	}

	@Override
	public EgovMap selectRsMdumDiar(EgovMap map) throws Exception {
		return rs05DAO.selectRsMdumDiar(map);
	}

	@Override
	public List<Rs05VO> selectRsMdumDiarDtl(EgovMap map) throws Exception {
		return rs05DAO.selectRsMdumDiarDtl(map);
	}

	@Override
	public List<Rs01VO> selectRs0503Plist(EgovMap map) throws Exception {
		return rs05DAO.selectRs0503Plist(map);
	}

	@Override
	public int rs0502Psave(EgovMap map) throws Exception {
		if(map.get("saveType")!=null && "C".equals(map.get("saveType")))
			rs05DAO.insertRsMdumDiar(map);
		else if(map.get("saveType")!=null && "U".equals(map.get("saveType")))
			rs05DAO.updateRsMdumDiar(map);

		if(map.get("delDiarDtlList") != null)
			rs05DAO.deleteRsMdumDiarDtl(map);
		if(map.get("addDiarDtlList") != null)
			rs05DAO.insertRsMdumDiarDtl(map);
		if(map.get("uptDiarDtlList") != null)
			rs05DAO.updateRsMdumDiarDtl(map);

		//배지제조에 배지분석일지 ID UPDATE
		rs05DAO.updateDiarRsMdumMake(map);

		return Integer.parseInt(map.get("mdumDiarIdx").toString());
	}

	@Override
	public boolean cofmRs0502P(EgovMap map) throws Exception {
		boolean value = false;
		if(rs05DAO.cofmRs0502P(map) > 0)
			value = true;
		return value;
	}

	@Override
	public int updateCofmRs0502P(EgovMap map) throws Exception {
		int value = 0;
		//저장 혹은 수정 후
		value = rs0502Psave(map);
		//승인 UPDATE
		value = rs05DAO.updateCofmRs0502P(map);
		return Integer.parseInt(map.get("mdumDiarIdx").toString());
	}
}
