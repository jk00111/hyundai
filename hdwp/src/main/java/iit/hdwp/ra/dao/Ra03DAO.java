package iit.hdwp.ra.dao;

import iit.hdwp.ra.vo.Ra03VO;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Ra03DAO extends EgovAbstractMapper {
	
	/**
	 *  결과조회 
	 * */
	public List<Ra03VO> resultSearchList(EgovMap map) {
		return selectList("ra03.resultSearchList", map);
	}

	public List<Ra03VO> resultSearchListMain(EgovMap map) {
		return selectList("ra03.resultSearchListMain", map);
	}
	
	public int reqConfmDateUpdate(EgovMap map){
		Integer saveType = 0;
			int update = update("ra03.reqConfmDateUpdate", map); 
			saveType = 1;
		return saveType;
	}
}
