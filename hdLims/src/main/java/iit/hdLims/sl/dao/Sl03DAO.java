package iit.hdLims.sl.dao;

import iit.hdLims.sl.vo.Sl03VO;

import java.util.List;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Sl03DAO extends EgovAbstractMapper {
	private static final Logger log = LogManager.getLogger();
	
	/**
	 *   시험방법저장
	 * */
	public int slTestMthSave(EgovMap map){
		Integer saveType = 0;
			int insert = insert("sl03.slTestMthSave", map);
			saveType = 1;
		return saveType;
	}
	
	public List<Sl03VO> slTestMthSelect(EgovMap egovMap) {
		return selectList("sl03.slTestMthSelect", egovMap);
	}
}
