package iit.hdLims.im.dao;

import iit.hdLims.im.vo.Im01VO;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Im02DAO extends EgovAbstractMapper {

	/**
	 *   수선장비 저장
	 * */
	public int repaSave(EgovMap map){
		Integer saveType = 0;
			int insert = insert("im02.repaSave", map);
			saveType = 1;
		return saveType;
	}
	/**
	 *   수선장비목록 삭제 
	 * */
	public int repaDelete(EgovMap map){
		Integer saveType = 0;
			int delete = delete("im02.repaDelete", map);
			saveType = 1;
		return saveType;
	}
	/**
	 *   장비 수선목록조회
	 * */
	public List<Im01VO> repaSelect(EgovMap egovMap) {
		return selectList("im02.repaSelect", egovMap);
	}
}
