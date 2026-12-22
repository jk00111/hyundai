package iit.hdLims.sa.dao;

import iit.hdLims.sa.vo.Sa01VO;

import java.util.List;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Sa05DAO extends EgovAbstractMapper {
	private static final Logger log = LogManager.getLogger();

	public List<Sa01VO> specLogSelect(EgovMap map) throws Exception {
		return selectList("sa05.specLogSelect", map);
	}
}
