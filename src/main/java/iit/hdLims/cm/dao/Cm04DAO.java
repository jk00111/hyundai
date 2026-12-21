package iit.hdLims.cm.dao;

import iit.hdLims.cm.vo.Cm04VO;

import java.util.List;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Cm04DAO extends EgovAbstractMapper {
	private static final Logger log = LogManager.getLogger();
	
	/**
	 * 의뢰부서 목록 조회
	 * */
	public List<Cm04VO> selectDeptUser(EgovMap map) throws Exception {
		return selectList("cm04.selectDeptUser", map);
	}
}
