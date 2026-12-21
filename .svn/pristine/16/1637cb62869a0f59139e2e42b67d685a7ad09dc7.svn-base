package iit.hdLims.dc.service.impl;

import java.util.List;

import iit.hdLims.dc.dao.Dc01DAO;
import iit.hdLims.dc.service.Dc01Service;
import iit.hdLims.dc.vo.Dc01VO;

import org.apache.commons.jexl2.UnifiedJEXL.Exception;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Dc01ServiceImpl extends EgovAbstractServiceImpl implements Dc01Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Dc01DAO dc01DAO;

	@Override
	public int dc0101MSave(EgovMap map) throws Exception {
		int value = 0;
		if(map.get("delGridLst") != null)
			dc01DAO.deleteDcDoc(map);
		if(map.get("uptGridLst") != null)
			dc01DAO.updateDcDoc(map);
		if(map.get("addGridLst") != null)
			dc01DAO.insertDcDoc(map);
		value = 1;
		return value;
	}

	@Override
	public List<Dc01VO> selectDcDocLst(EgovMap map) throws Exception {
		return dc01DAO.selectDcDocLst(map);
	}

	@Override
	public List<Dc01VO> selectDcDocHisLst(EgovMap map) throws Exception {
		return dc01DAO.selectDcDocHisLst(map);
	}

	@Override
	public int doc0101MhisSave(EgovMap map) throws Exception {
		int value = 0;
		if(map.get("docHisSeq") != null && !"".equals(map.get("docHisSeq")))
			value = dc01DAO.updateDcDocHis(map);
		else
			value = dc01DAO.insertDcDocHis(map);
		return value;
	}

	@Override
	public int doc0101MhisDel(EgovMap map) throws Exception {
		return dc01DAO.deleteDcDocHis(map);
	}

	@Override
	public int doc0101MDel(EgovMap map) throws Exception {
		int value = 0;
		int value2 = 0;
			value = dc01DAO.doc0101MDelHis(map);
			value2 = dc01DAO.doc0101MDel(map);
		return value2;
	}

	@Override
	public int dcApprSave(EgovMap map) throws Exception {
		/*승인*/
		int apprId = dc01DAO.dcApprSave(map); //apprLine
		dc01DAO.dcApprDtlSave(map); //apprLineDtl
		dc01DAO.dcApprDtlPosSave(map); //nowPos
		dc01DAO.dcApprIdSave(map); //table apprId update

		return apprId;
	}

	@Override
	public int dcApprDtlSave(EgovMap map) {
		return dc01DAO.dcApprDtlSave(map);
	}

	@Override
	public int dcApprDtlPosSave(EgovMap map) {
		return dc01DAO.dcApprDtlPosSave(map);
	}

	@Override
	public int dcApprIdSave(EgovMap map) {
		return dc01DAO.dcApprIdSave(map);
	}

	@Override
	public List<Dc01VO> apprNameList(EgovMap egovMap) throws Exception {
		return dc01DAO.apprNameList(egovMap);
	}
}
