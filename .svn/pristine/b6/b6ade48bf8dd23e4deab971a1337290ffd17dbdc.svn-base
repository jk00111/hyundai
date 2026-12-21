package iit.hdLims.rs.dao;

import iit.hdLims.rs.vo.Rs01VO;
import iit.hdLims.rs.vo.Rs04VO;

import java.util.List;

import org.apache.commons.jexl2.UnifiedJEXL.Exception;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Rs04DAO extends EgovAbstractMapper {
	private static final Logger log = LogManager.getLogger();

	public List<Rs01VO> selectRs0401MleftLst(EgovMap map) throws Exception {
		return selectList("rs04.selectRs0401MleftLst", map);
	}

	public List<EgovMap> selectCalendarLst(EgovMap map) throws Exception {
		return selectList("rs04.selectCalendarLst", map);
	}

	public List<EgovMap> selectStrinPasgMonthLst(EgovMap map) throws Exception {
		return selectList("rs04.selectStrinPasgMonthLst", map);
	}
}
