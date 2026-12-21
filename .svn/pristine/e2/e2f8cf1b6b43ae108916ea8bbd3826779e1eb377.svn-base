package iit.hdLims.mg.dao;

import iit.hdLims.mg.vo.Mg01VO;
import iit.hdLims.util.CommonUtil;

import java.util.List;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Mg01DAO extends EgovAbstractMapper {
	private static final Logger log = LogManager.getLogger();

	/**
	 *   연구원 목록조회
	 * */
	public List<Mg01VO> labUserSelect(EgovMap egovMap) {
		return selectList("mg01.labUserSelect", egovMap);
	}

	/**
	 *   연구원정보 저장
	 * */
	public int rscrInfoSave(EgovMap map){
		Integer saveType = 0;
			int insert = insert("mg01.rscrInfoSave", map);
			saveType = 1;
		return saveType;
	}

	/**
	 *   연구원경력 저장
	 * */

	public int allGridData01(EgovMap map){
		Integer saveType01= 0;
		if(map.get("delGridData01") != null){
			int update = update("mg01.delGridData01", map);}
		if(map.get("addGridData01") != null){
			int insert = insert("mg01.addGridData01", map);}
		if(map.get("updateGridData01") != null){
			int update = update("mg01.updateGridData01", map);}

			saveType01 = 1;
		return saveType01;
	}

	/**
	 *   연구원경력 저장
	 * */

	public int allGridData02(EgovMap map){
		Integer saveType02= 0;
		if(map.get("delGridData02") != null){
			int update = update("mg01.delGridData02", map);}
		if(map.get("addGridData02") != null){
			int insert = insert("mg01.addGridData02", map);}
		if(map.get("updateGridData02") != null){
			int update = update("mg01.updateGridData02", map);}

			saveType02 = 1;
		return saveType02;
	}

	/**
	 *   경력 목록조회
	 * */
	public List<Mg01VO> crqfSelect(EgovMap egovMap) {
		return selectList("mg01.crqfSelect", egovMap);
	}

	/**
	 *   자격증 목록조회
	 * */
	public List<Mg01VO> careSelect(EgovMap egovMap) {
		return selectList("mg01.careSelect", egovMap);
	}

	/**
	 *   숙련도 목록조회
	 * */
	public List<Mg01VO> gmCmskSelectMaster(EgovMap egovMap) {
		return selectList("mg01.gmCmskSelectMaster", egovMap);
	}

	/**
	 *   교육 목록조회
	 * */
	public List<Mg01VO> gmEdmnSelectMaster(EgovMap egovMap) {
		return selectList("mg01.gmEdmnSelectMaster", egovMap);
	}

	/**
	 *   직무기술서 목록조회
	 * */
	public List<Mg01VO> rsfcDtlSelectMaster(EgovMap egovMap) {
		return selectList("mg01.rsfcDtlSelectMaster", egovMap);
	}

	/**
	 *   연구원목록 직책조회
	 * */
	public List<Mg01VO> selectRsfcData(EgovMap egovMap) {
		return selectList("mg01.selectRsfcData", egovMap);
	}

	/**
	 *   직무인증및자격인증 목록 조회
	 * */

	public Mg01VO mgLabUserRsfcSelectMaster(EgovMap map)throws Exception {
		Mg01VO mg01VO = (Mg01VO) CommonUtil.mapToObject(selectOne("mg01.mgLabUserRsfcSelectMaster", map), Mg01VO.class);

		return mg01VO;
	}

	/**
	 *   직무대행자 저장
	 * */
	public int mgLabUserRsfcDtlVrscUpdate(EgovMap map){
		Integer saveType = 0;
			update("mg01.mgLabUserRsfcDtlVrscUpdate1", map);
		//	update("mg01.mgLabUserRsfcDtlVrscUpdate2", map);
		//	update("mg01.mgLabUserRsfcDtlVrscUpdate3", map);
		//	update("mg01.mgLabUserRsfcDtlVrscUpdate4", map);
		//	update("mg01.mgLabUserRsfcDtlVrscUpdate5", map);
		//	update("mg01.mgLabUserRsfcDtlVrscUpdate7", map);
		//	update("mg01.mgLabUserRsfcDtlVrscUpdate9", map);
			saveType = 1;
		return saveType;
	}

	public String getCurrentMenuOfAuditYn(EgovMap egovMap){
		return selectOne("mg01.getCurrentMenuOfAuditYn", egovMap);
	}
}
