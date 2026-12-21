package iit.hdLims.mg.dao;

import iit.hdLims.mg.vo.Mg01VO;

import java.util.List;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Mg04DAO extends EgovAbstractMapper {
	private static final Logger log = LogManager.getLogger();

	/**
	 *   교육 저장
	 * */
	public int edmnSave(EgovMap map){

		int insert = insert("mg04.edmnSave", map);
		return (Integer) map.get("edmnIdx");
	}
	/**
	 *   교육 수정
	 * */
	public int edmnModify(EgovMap map){
		Integer saveType2 = 0;
			int update = update("mg04.edmnModify", map);
			saveType2 = 1;
		return saveType2;
	}

	/**
	 *   승인요청
	 * */
	public int gmEdmnApprSave(EgovMap map)throws Exception {
		int insert = insert("mg04.gmEdmnApprSave", map);
		return (Integer) map.get("apprId");
	}

	/**
	 *   승인요청상세
	 * */
	public int gmEdmnApprDtlSave(EgovMap map) throws Exception {
		Integer saveType = 0;
			int insert = insert("mg04.gridData", map);
			saveType = 1;
		return saveType;
	}

	/**
	 *   결재위치 업데이트
	 * */
	public int gmEdmnApprDtlPosSave(EgovMap map) throws Exception {
		Integer saveType2 = 0;
			int update = update("mg04.gmEdmnApprDtlPosSave", map);
			saveType2 = 1;
		return saveType2;
	}

	/**
	 *  결재id업데이트
	 * */
	public int gmEdmnApprIdSave(EgovMap map) throws Exception {
		Integer saveType3 = 0;
			int update = update("mg04.gmEdmnApprIdSave", map);
			saveType3 = 1;
		return saveType3;
	}
	/**
	 *   교육참여인원 등록
	 * */
	public int allGridData03(EgovMap map){
		Integer saveType= 0;
		if(map.get("delGridData03") != null){
			int update = update("mg04.delGridData03", map);}
		if(map.get("addGridData03") != null){
			int insert = insert("mg04.addGridData03", map);}
		if(map.get("updateGridData03") != null){
			int update = update("mg04.updateGridData03", map);}

			saveType = 1;
		return saveType;
	}

	/**
	 *   교육 목록조회
	 * */
	public List<Mg01VO> gmEdmnSelect(EgovMap egovMap) {
		return selectList("mg04.gmEdmnSelect", egovMap);
	}

	/**
	 *   교육 참여인원 목록조회
	 * */
	public List<Mg01VO> gmEdmnUserSelect(EgovMap egovMap) {
		return selectList("mg04.gmEdmnUserSelect", egovMap);
	}
	/**
	 *   결재포지션 조회
	 * */
	public List<Mg01VO> posiitonSelect(EgovMap egovMap) {
		return selectList("mg04.posiitonSelect", egovMap);
	}

	public List<Mg01VO> posiitonSelectEdu(EgovMap egovMap) {
		return selectList("mg04.posiitonSelectEdu", egovMap);
	}

	/**
	 *   결재자명 조회
	 * */
	public List<Mg01VO> apprNameList(EgovMap egovMap) {
		return selectList("mg04.apprNameList", egovMap);
	}

	/**
	 *   삭제2
	 * */
	public int edmnDelSub(EgovMap egovMap) throws Exception {
		return delete("mg04.edmnDelSub", egovMap);
	}
	/**
	 *   삭제1
	 * */
	public int edmnDelMain(EgovMap egovMap) throws Exception {
		return delete("mg04.edmnDelMain", egovMap);
	}

}
