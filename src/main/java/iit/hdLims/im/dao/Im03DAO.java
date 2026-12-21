package iit.hdLims.im.dao;

import iit.hdLims.im.vo.Im01VO;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Im03DAO extends EgovAbstractMapper {

	/**
	 *   교정장비 저장
	 * */
	public int pofrSave(EgovMap map){
		Integer saveType = 0;
			int insert = insert("im03.pofrSave", map);
			saveType = 1;
		return saveType;
	}
	
	/**
	 *   장비 교정목록조회
	 * */
	public List<Im01VO> pofrSelect(EgovMap egovMap) {
		return selectList("im03.pofrSelect", egovMap);
	}
}
