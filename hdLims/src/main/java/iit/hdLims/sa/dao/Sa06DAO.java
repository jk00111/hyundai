package iit.hdLims.sa.dao;

import iit.hdLims.sa.vo.Sa01VO;

import java.util.List;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Sa06DAO extends EgovAbstractMapper {
	private static final Logger log = LogManager.getLogger();

	public List<Sa01VO> jumHotissueCount(EgovMap map) throws Exception {
		return selectList("sa06.jumHotissueCount", map);
	}
	public List<Sa01VO> jumHotissueCount2(EgovMap map) throws Exception {
		return selectList("sa06.jumHotissueCount2", map);
	}
	public List<Sa01VO> jumHotissueCount3(EgovMap map) throws Exception {
		return selectList("sa06.jumHotissueCount3", map);
	}
}
