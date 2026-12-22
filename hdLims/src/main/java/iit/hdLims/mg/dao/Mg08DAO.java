package iit.hdLims.mg.dao;

import iit.hdLims.mg.vo.Mg01VO;

import java.util.List;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Mg08DAO extends EgovAbstractMapper {
	private static final Logger log = LogManager.getLogger();
	
	/**
	 *   직무 목록조회
	 * */
	public List<Mg01VO> rsfcMstSelect(EgovMap egovMap) {
		return selectList("mg08.rsfcMstSelect", egovMap);
	}
	
	/**
	 *   직무내역 저장
	 * */
	public int rsfcDtlSave(EgovMap map){
		Integer saveType = 0;
			int insert = insert("mg08.rsfcDtlSave", map);
			saveType = 1;
		return saveType;
	}
	
	/**
	 *   직무 내역조회
	 * */
	public List<Mg01VO> rsfcDtlSelect(EgovMap egovMap) {
		return selectList("mg08.rsfcDtlSelect", egovMap);
	}
}
