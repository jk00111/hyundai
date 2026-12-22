package iit.hdwp.ra.dao;

import iit.hdwp.ra.vo.Ra02VO;
import iit.hdwp.util.CommonUtil;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Ra02DAO extends EgovAbstractMapper {

	/**
	 * 시료 등록
	 * */
	public int vrtlReqSave(EgovMap map){
		Integer saveType = 0;
			int insert = insert("ra02.vrtlReqSave", map);
			saveType = 1;
		return saveType;
	}

	/**
	 * 의뢰정보 등록
	 * */
	public int avVrtlReqSave(EgovMap map){
			int value = 0;
			value = insert("ra02.avVrtlReqSave", map);
		return (Integer) map.get("vrtlReqIdx");
	}

	/**
	 * 시험의뢰 시료 등록
	 * */
	public int vrtlReqSaveSampleReal(EgovMap map){
		Integer reqNo = 0;
			int insert = insert("ra02.vrtlReqSaveSampleReal", map);
			reqNo = (Integer) map.get("reqNo");
		return reqNo;
	}

	/**
	 * 시험의뢰 의뢰정보 등록
	 * */
	public int vrtlReqSaveReal(EgovMap map){
			int value = 0;
			value = insert("ra02.vrtlReqSaveReal", map);
		return (Integer) map.get("reqNo");
	}

	/**
	 * 의뢰정보 수정
	 * */
	public int vrtlReqModify(EgovMap map){
		Integer saveType = 0;
			int update = update("ra02.vrtlReqModify", map);
			saveType = 1;
		return saveType;
	}

	/**
	 * 의뢰번호 업데이트
	 * */
	public int reqNoSave(EgovMap map){
		Integer saveType = 0;
			int update = update("ra02.reqNoSave", map);
			saveType = 1;
		return saveType;
	}

	/**
	 * 의뢰정보 삭제
	 * */
	public int vrtlReqDelete(EgovMap map){
		Integer saveType = 0;
			int update = update("ra02.vrtlReqDelete", map);
	//		int delete2 = delete("ra02.vrtlReqDeleteSample", map);
			saveType = 1;
		return saveType;
	}

	/**
	 *  가접수 조회
	 * */
	public List<Ra02VO> avVrtlReqSelect(EgovMap map) {
		return selectList("ra02.avVrtlReqSelect", map);
	}

	/**
	 *  시료 조회
	 * */
	public List<Ra02VO> sampleGridList(EgovMap map) {
		return selectList("ra02.sampleGridList", map);
	}


	/**
	 *  시료 수정
	 * */
	public int delGridData(EgovMap map) {
		return delete("ra02.delGridData", map);
	}
	public int addGridDataInsert(EgovMap map) {
		return insert("ra02.addGridDataInsert", map);
	}
	public int updateGridData(EgovMap map) {
		return update("ra02.updateGridData", map);
	}

	public int insertListFile(EgovMap map) throws Exception {
		return insert("ra02.insertListFile", map);
	}

	public int updateSmpFileId(EgovMap map) throws Exception {
		return update("ra02.updateSmpFileId", map);
	}

	public int updateSmpTempCd(EgovMap map) throws Exception {
		return update("ra02.updateSmpTempCd", map);
	}
}
