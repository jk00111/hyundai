package iit.hdLims.cm.dao;

import iit.hdLims.cm.vo.ComplainVO;

import java.util.List;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Cm09DAO extends EgovAbstractMapper {
	private static final Logger log = LogManager.getLogger();
	
	/**
	 * 컴플레인 목록 조회
	 * */
	public List<ComplainVO> selectListComplain(EgovMap map) throws Exception {
		return selectList("cm09.selectListComplain", map);
	}
}
