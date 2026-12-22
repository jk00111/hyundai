package iit.hdLims.rs.dao;

import iit.hdLims.cm.vo.CodeVO;
import iit.hdLims.rs.vo.Rs10VO;

import java.util.List;

import org.apache.commons.jexl2.UnifiedJEXL.Exception;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Rs07DAO extends EgovAbstractMapper {
	private static final Logger log = LogManager.getLogger();

	public List<Rs10VO> selectRsRfsdInfoLst(EgovMap map) throws Exception {
		return selectList("rs07.selectRsRfsdInfoLst", map);
	}

	public List<CodeVO> rsRfsdGrup1Combo(EgovMap map) throws Exception {
		return selectList("rs07.rsRfsdGrup1Combo", map);
	}

	public List<CodeVO> rsRfsdGrup2Combo(EgovMap map) throws Exception {
		return selectList("rs07.rsRfsdGrup2Combo", map);
	}

	public List<Rs10VO> selectRsRfsdChekLst(EgovMap map) throws Exception {
		return selectList("rs07.selectRsRfsdChekLst", map);
	}
}
