package iit.hdLims.mg.dao;

import iit.hdLims.mg.vo.Mg01VO;

import java.util.List;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Mg02DAO extends EgovAbstractMapper {
	private static final Logger log = LogManager.getLogger();

	/**
	 *   비교숙련도 저장
	 * */
	public int cmskSave(EgovMap map){

		int insert = insert("mg02.cmskSave", map);
		return (Integer) map.get("cmskIdx");
	}
	/**
	 *   비교숙련도 수정
	 * */
	public int cmskModify(EgovMap map){
		Integer saveType2 = 0;
			int update = update("mg02.cmskModify", map);
			saveType2 = 1;
		return saveType2;
	}

	/**
	 *   비교숙련도 삭제
	 * */
	public int cmskDel(EgovMap map){
		Integer saveType2 = 0;

		update("mg02.cmskUserDel", map);
		update("mg02.cmskDel", map);

		saveType2 = 1;
		return saveType2;
	}

	/**
	 *   승인요청
	 * */
	public int gmCmskApprSave(EgovMap map){

		int insert = insert("mg02.gmCmskApprSave", map);
		return (Integer) map.get("apprId");
	}

	/**
	 *   승인요청상세
	 * */
	public int gmCmskApprDtlSave(EgovMap map){
		Integer saveType = 0;
			int insert = insert("mg02.gridData", map);
			saveType = 1;
		return saveType;
	}

	/**
	 *   결재위치 업데이트
	 * */
	public int gmCmskApprDtlPosSave(EgovMap map){
		Integer saveType2 = 0;
			int update = update("mg02.gmCmskApprDtlPosSave", map);
			saveType2 = 1;
		return saveType2;
	}

	/**
	 *  결재id업데이트
	 * */
	public int gmCmskApprIdSave(EgovMap map){
		Integer saveType3 = 0;
			int update = update("mg02.gmCmskApprIdSave", map);
			saveType3 = 1;
		return saveType3;
	}

	/**
	 *   비교숙련도 참여인원 등록
	 * */
	public int allGridData03(EgovMap map){
		Integer saveType= 0;
		if(map.get("delGridData03") != null){
			int update = update("mg02.delGridData03", map);}
		if(map.get("addGridData03") != null){
			int insert = insert("mg02.addGridData03", map);}
		if(map.get("updateGridData03") != null){
			int update = update("mg02.updateGridData03", map);}

			saveType = 1;
		return saveType;
	}
	/**
	 *   비교숙련도 목록조회
	 * */
	public List<Mg01VO> gmCmskSelect(EgovMap egovMap) {
		return selectList("mg02.gmCmskSelect", egovMap);
	}

	/**
	 *   비교숙련도 참여인원 목록조회
	 * */
	public List<Mg01VO> gmCmskUserSelect(EgovMap egovMap) {
		return selectList("mg02.gmCmskUserSelect", egovMap);
	}

}
