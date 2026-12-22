package iit.hdLims.cm.dao;

import iit.hdLims.cm.vo.AnalysisVO;

import java.util.List;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Cm13DAO extends EgovAbstractMapper {
	private static final Logger log = LogManager.getLogger();

	public List<AnalysisVO> selectListAnalysis(EgovMap egovMap) {
		return selectList("cm13.selectListAnalysis", egovMap);
	}
}
