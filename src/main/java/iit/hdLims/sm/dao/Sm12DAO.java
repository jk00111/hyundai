package iit.hdLims.sm.dao;

import iit.hdLims.sm.vo.RoleGpMenuVO;
import iit.hdLims.sm.vo.Sm12VO;

import java.util.ArrayList;
import java.util.List;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Sm12DAO extends EgovAbstractMapper {

	private static final Logger log = LogManager.getLogger();

	public void insertHistReq(EgovMap param) {
		//insert("sm12.insertHistReq", param);
	}

	public void insertHistSmp(EgovMap param) {
		//insert("sm12.insertHistSmp", param);
	}

	public void insertHistItm(EgovMap param) {
		//insert("sm12.insertHistItm", param);
	}

	public void insertHist(EgovMap param) {

	}

	public List<Sm12VO> selectListAudittrail(EgovMap map) {
		return selectList("sm12.selectListAudittrail", map);
	}

	public int auditTrail(EgovMap map){
		Integer saveType = 0;
			int insert = insert("sm12.auditTrail", map);
			saveType = 1;
		return saveType;
	}
}
