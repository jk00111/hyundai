package iit.hdLims.rs.dao;

import iit.hdLims.rs.vo.Rs05VO;

import java.util.List;

import org.apache.commons.jexl2.UnifiedJEXL.Exception;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Rs06DAO extends EgovAbstractMapper {
	private static final Logger log = LogManager.getLogger();

	public List<Rs05VO> selectRsMdumDiarCnfmList(EgovMap map) throws Exception {
		return selectList("rs06.selectRsMdumDiarCnfmList", map);
	}

	public int updateRs0601McnfmLst(EgovMap map) throws Exception {
		return update("rs06.updateRs0601McnfmLst", map);
	}
}
