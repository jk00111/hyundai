package iit.hdLims.rs.dao;

import iit.hdLims.rs.vo.Rs10VO;

import java.util.List;

import org.apache.commons.jexl2.UnifiedJEXL.Exception;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Rs10DAO extends EgovAbstractMapper {
	private static final Logger log = LogManager.getLogger();

	public List<Rs10VO> selectRsRfsdGrup1Lst(EgovMap map) throws Exception {
		return selectList("rs10.selectRsRfsdGrup1Lst", map);
	}

	public int insertRsRfsdGrup1Lst(EgovMap map) throws Exception {
		return insert("rs10.insertRsRfsdGrup1Lst", map);
	}

	public int updateRsRfsdGrup1Lst(EgovMap map) throws Exception {
		return update("rs10.updateRsRfsdGrup1Lst", map);
	}

	public List<Rs10VO> selectRsRfsdGrup2Lst(EgovMap map) throws Exception {
		return selectList("rs10.selectRsRfsdGrup2Lst", map);
	}

	public List<Rs10VO> selectRsRfsdLst(EgovMap map) throws Exception {
		return selectList("rs10.selectRsRfsdLst", map);
	}

	public int insertRsRfsdGrup2Lst(EgovMap map) throws Exception {
		return insert("rs10.insertRsRfsdGrup2Lst", map);
	}

	public int updateRsRfsdGrup2Lst(EgovMap map) throws Exception {
		return update("rs10.updateRsRfsdGrup2Lst", map);
	}

	public List<Rs10VO> selectOmMtlrMstLst(EgovMap map) throws Exception {
		return selectList("rs10.selectOmMtlrMstLst", map);
	}

	public int deleteRsRfsdLst(EgovMap map) throws Exception {
		return delete("rs10.deleteRsRfsdLst", map);
	}

	public int insertRsRfsdLst(EgovMap map) throws Exception {
		return insert("rs10.insertRsRfsdLst", map);
	}
}
