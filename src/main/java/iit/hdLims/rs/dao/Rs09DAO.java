package iit.hdLims.rs.dao;

import org.apache.commons.jexl2.UnifiedJEXL.Exception;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Rs09DAO extends EgovAbstractMapper {

	private static final Logger log = LogManager.getLogger();

	public int confirmCmplRsRfsdChck(EgovMap map) throws Exception {
		return update("rs09.confirmCmplRsRfsdChck", map);
	}

}
