package iit.hdLims.cm.dao;

import iit.hdLims.cm.vo.TkawyVO;

import java.util.List;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Cm10DAO extends EgovAbstractMapper {
	private static final Logger log = LogManager.getLogger();
	
	/**
	 * 수검내용 목록 조회
	 * */
	public List<TkawyVO> selectListkawy(EgovMap map) throws Exception {
		return selectList("cm10.selectListkawy", map);
	}
}
