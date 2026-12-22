package iit.hdLims.sl.dao;

import iit.hdLims.sl.vo.Sl03VO;

import java.util.ArrayList;
import java.util.List;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Sl05DAO extends EgovAbstractMapper {
	private static final Logger log = LogManager.getLogger();
	
	/**
	 *   시험방법저장
	 * @return 
	 * */
	public int saveSlTestMthItem(EgovMap map) throws Exception {
		Integer saveType = 0;
			int delete = delete("sl05.deleteSlTestMthItem", map);
			int insert = insert("sl05.saveSlTestMthItem", map);
			saveType = 1;
		return saveType;	
	}
	
	public List<Sl03VO> slTestMthSelectItm(EgovMap egovMap) {
		return selectList("sl05.slTestMthSelectItm", egovMap);
	}
	
}
