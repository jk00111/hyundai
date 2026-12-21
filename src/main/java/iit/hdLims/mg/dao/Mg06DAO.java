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
public class Mg06DAO extends EgovAbstractMapper {
	private static final Logger log = LogManager.getLogger();

	/**
	 *   직무내역 저장
	 * */
	public int rscrRsfcSave(EgovMap map){

		int insert = insert("mg06.rscrRsfcSave", map);
		return (Integer) map.get("rsfcSeq");
	}

	/**
	 *   직무내역 수정
	 * */
	public int rscrRsfcSaveModify(EgovMap map){
		Integer saveType = 0;
		int update = update("mg06.rscrRsfcSaveModify", map);
		saveType = 1;
	return saveType;
}

	/**
	 *   연구원직무상세 저장
	 * */
	public int labUserRsfcDtlSave(EgovMap map){
		Integer saveType = 0;
		//	if(map.get("rsfc1") != null || map.get("rsfc1a") != null){
				insert("mg06.labUserRsfcDtlSave", map);
		//		}
		//	if(map.get("rsfc2") != null || map.get("rsfc2a") != null){
		//		insert("mg06.labUserRsfcDtlSave2", map);
		//		}
		//	if(map.get("rsfc3") != null){
		//		insert("mg06.labUserRsfcDtlSave3", map);
		//		}
		//	if(map.get("rsfc4") != null){
		//		insert("mg06.labUserRsfcDtlSave4", map);
		//		}
		//	if(map.get("rsfc5") != null){
		//		insert("mg06.labUserRsfcDtlSave5", map);
		//		}
		//	if(map.get("rsfc6") != null){
		//		insert("mg06.labUserRsfcDtlSave6", map);
		//		}
		//	if(map.get("rsfc7") != null){
		//		insert("mg06.labUserRsfcDtlSave7", map);
		//		}
		//	if(map.get("rsfc8") != null){
		//		insert("mg06.labUserRsfcDtlSave8", map);
		//		}
		//	if(map.get("rsfc9") != null){
		//		insert("mg06.labUserRsfcDtlSave9", map);
		//		}
		//	if(map.get("rsfc10") != null){
		//		insert("mg06.labUserRsfcDtlSave10", map);
		//		}
		//	if(map.get("rsfc11") != null){
		//		insert("mg06.labUserRsfcDtlSave11", map);
		//		}

			saveType = 1;
		return saveType;
	}

	/**
	 *   연구원직무상세 수정
	 * */
	public int labUserRsfcDtlSaveModify(EgovMap map){
		Integer saveType = 0;
			update("mg06.labUserRsfcDtlSaveModify", map);
		//	update("mg06.labUserRsfcDtlSave2Modify", map);
		//	update("mg06.labUserRsfcDtlSave3Modify", map);
		//	update("mg06.labUserRsfcDtlSave4Modify", map);
		//	update("mg06.labUserRsfcDtlSave5Modify", map);
		//	update("mg06.labUserRsfcDtlSave6Modify", map);
		//	update("mg06.labUserRsfcDtlSave7Modify", map);
		//	update("mg06.labUserRsfcDtlSave8Modify", map);
		//	update("mg06.labUserRsfcDtlSave9Modify", map);
		//	update("mg06.labUserRsfcDtlSave10Modify", map);
		//	update("mg06.labUserRsfcDtlSave11Modify", map);
			saveType = 1;
		return saveType;
	}

	/**
	 *   직무이력 목록조회
	 * */
	public List<Mg01VO> rscrRsfcSelect(EgovMap egovMap) {
		return selectList("mg06.rscrRsfcSelect", egovMap);
	}

	/**
	 *   직무이력 삭제
	 * */
	public int rscrRsfcDelete(EgovMap map){
		Integer saveType = 0;

		int update = update("mg06.rscrRsfcDelete", map);

		saveType = 1;
		return saveType;
	}

	/**
	 *   직무내역 조회
	 * */
	public List<Mg01VO> userRsfcDtlSelectList(EgovMap egovMap) {
		return selectList("mg06.userRsfcDtlSelectList", egovMap);
	}

	/**
	 *   연구원직책 상세 목록조회
	 * */
//	public List<Mg01VO> mgLabUserRsfcDtlSelect(EgovMap egovMap) {
//		return selectList("mg06.mgLabUserRsfcDtlSelect", egovMap);
	public Mg01VO mgLabUserRsfcDtlSelect(EgovMap map)throws Exception {
		Mg01VO mg01VO = (Mg01VO) CommonUtil.mapToObject(selectOne("mg06.mgLabUserRsfcDtlSelect", map), Mg01VO.class);

		return mg01VO;
	}

	/**
	 *   승인요청
	 * */
	public int mgRsfcApprSave(EgovMap map){

		int insert = insert("mg06.mgRsfcApprSave", map);
		return (Integer) map.get("apprId");
	}

	/**
	 *   승인요청상세
	 * */
	public int mgRsfcApprDtlSave(EgovMap map){
		Integer saveType = 0;
			int insert = insert("mg06.gridData", map);
			saveType = 1;
		return saveType;
	}

	/**
	 *   결재위치 업데이트
	 * */
	public int mgRsfcApprDtlPosSave(EgovMap map){
		Integer saveType2 = 0;
			int update = update("mg06.mgRsfcApprDtlPosSave", map);
			saveType2 = 1;
		return saveType2;
	}

	/**
	 *  결재id업데이트
	 * */
	public int mgRsfcApprIdSave(EgovMap map){
		Integer saveType3 = 0;
			int update = update("mg06.mgRsfcApprIdSave", map);
			saveType3 = 1;
		return saveType3;
	}

	public int allGridData01(EgovMap map){
		Integer saveType01= 0;
		if(map.get("delGridData01") != null){
			int update = update("mg06.delGridData01", map);}
		if(map.get("addGridData01") != null){
			int insert = insert("mg06.addGridData01", map);}
		if(map.get("updateGridData01") != null){
			int update = update("mg06.updateGridData01", map);}

			saveType01 = 1;
		return saveType01;
	}

	public List<Mg01VO> userFileAddList(EgovMap egovMap) {
		return selectList("mg06.userFileAddList", egovMap);
	}

}
