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
public class Rs08DAO extends EgovAbstractMapper {
	private static final Logger log = LogManager.getLogger();

	public int insertRsRfsdChckLst(EgovMap map) throws Exception {
		return insert("rs08.insertRsRfsdChckLst", map);
	}

	public List<Rs10VO> selectRsRfsdChckLst(EgovMap map) throws Exception {
		return selectList("rs08.selectRsRfsdChckLst", map);
	}

	public int deleteRsRfsdChckLst(EgovMap map) throws Exception {
		return delete("rs08.deleteRsRfsdChckLst", map);
	}

	public int updateRsRfsdChck(EgovMap map) throws Exception {
		return update("rs08.updateRsRfsdChck", map);
	}

	public int insertRsRfsdChck(EgovMap map) throws Exception {
		return insert("rs08.insertRsRfsdChck", map);
	}

	public int confirmRsRfsdChck(EgovMap map) throws Exception {
		return update("rs08.confirmRsRfsdChck", map);
	}
}
