package iit.hdLims.im.dao;

import iit.hdLims.im.vo.Im01VO;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Im04DAO extends EgovAbstractMapper {

	/**
	 *   중간점검 결과저장
	 * */
	public int chckRstSave(EgovMap map){
		Integer saveType = 0;
			int insert = insert("im04.chckRstSave", map);
			saveType = 1;
		return saveType;
	}
	
	/**
	 *   중간점검 삭제
	 * */
	public int chckDelete(EgovMap map){
		Integer saveType = 0;
			int delete = delete("im04.chckDelete", map);
			saveType = 1;
		return saveType;
	}
	
	/**
	 *   중간점검결과 삭제
	 * */
	public int chckRstDelete(EgovMap map){
		Integer saveType2 = 0;
			int delete = delete("im04.chckRstDelete", map);
			saveType2 = 1;
		return saveType2;
	}
	
	/**
	 *   중간점검 승인요청
	 * */
	public int chckApprSave(EgovMap map){
		Integer saveType2 = 0;
			int update = update("im04.chckApprSave", map);
			saveType2 = 1;
		return saveType2;
	}
	
	/**
	 *   중간점검 저장
	 * */
	public int chckSave(EgovMap map){
//		Integer saveType = 0;
//			int insert = insert("im04.chckSave", map);
//			saveType = 1;
//		return saveType;
		int insert = insert("im04.chckSave", map);
		return (Integer) map.get("chckSeq");
	}
	
	/**
	 *   중간점검 수정
	 * */
	public int chckModify(EgovMap map){
		Integer saveType3 = 0;
			int update = update("im04.chckModify", map);
			saveType3 = 1;
		return saveType3;
	}
	
	
	/**
	 *   중간점검결과 수정
	
	public int delGridData03(EgovMap map){
		Integer saveType1= 0;
			int delete = delete("im04.delGridData03", map);
			saveType1 = 1;
		return saveType1;
	}	
	public int addGridData03(EgovMap map){
		Integer saveType2= 0;
			int insert = insert("im04.addGridData03", map);
			saveType2 = 1;
		return saveType2;
	}	
	public int updateGridData03(EgovMap map){
		Integer saveType3= 0;
			int update = update("im04.updateGridData03", map);
			saveType3 = 1;
		return saveType3;
	}
 * */	
	public int allGridData03(EgovMap map){
		Integer saveType= 0;
		if(map.get("delGridData03") != null){
			int update = update("im04.delGridData03", map);}
		if(map.get("addGridData03") != null){
			int insert = insert("im04.addGridData03", map);}
		if(map.get("updateGridData03") != null){
			int update = update("im04.updateGridData03", map);}
		
			saveType = 1;
		return saveType;
	}
	
	/**
	 *   중간점검조회
	 * */
	public List<Im01VO> chckSelect(EgovMap egovMap) {
		return selectList("im04.chckSelect", egovMap);
	}
	/**
	 *   중간점검결과조회
	 * */
	public List<Im01VO> chckRstSelect(EgovMap egovMap) {
		return selectList("im04.chckRstSelect", egovMap);
	}	
}
