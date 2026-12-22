package iit.hdwp.ra.dao;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Ra01DAO extends EgovAbstractMapper {

	/**
	 * 시료 등록
	 * */
	public int vrtlReqSaveTemp(EgovMap map){
		Integer saveType = 0;
			int insert = insert("ra01.vrtlReqSaveTemp", map); 
			saveType = 1;
		return saveType;
	}
	
	/**
	 * 의뢰정보 등록
	 * */
	public int avVrtlReqSaveTemp(EgovMap map){
			int value = 0;
			value = insert("ra01.avVrtlReqSaveTemp", map);
		return (Integer) map.get("vrtlReqIdx");
	}
}
