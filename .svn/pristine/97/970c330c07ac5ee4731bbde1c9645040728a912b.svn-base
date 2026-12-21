package iit.hdLims.dc.dao;

import iit.hdLims.dc.vo.Dc01VO;

import java.util.List;

import org.apache.commons.jexl2.UnifiedJEXL.Exception;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Dc01DAO extends EgovAbstractMapper {
	private static final Logger log = LogManager.getLogger();

	public int insertDcDoc(EgovMap map) throws Exception {
		return insert("dc01.insertDcDoc", map);
	}

	public int updateDcDoc(EgovMap map) throws Exception {
		return update("dc01.updateDcDoc", map);
	}

	public int deleteDcDoc(EgovMap map) throws Exception {
		return delete("dc01.deleteDcDoc", map);
	}

	public List<Dc01VO> selectDcDocLst(EgovMap map) throws Exception {
		return selectList("dc01.selectDcDocLst", map);
	}

	public List<Dc01VO> selectDcDocHisLst(EgovMap map) throws Exception {
		return selectList("dc01.selectDcDocHisLst", map);
	}

	public int updateDcDocHis(EgovMap map) throws Exception {
		return update("dc01.updateDcDocHis", map);
	}

	public int insertDcDocHis(EgovMap map) throws Exception {
		return insert("dc01.insertDcDocHis", map);
	}

	public int deleteDcDocHis(EgovMap map) throws Exception {
		return delete("dc01.deleteDcDocHis", map);
	}

	public int doc0101MDel(EgovMap map) throws Exception {
		return delete("dc01.doc0101MDel", map);
	}

	public int doc0101MDelHis(EgovMap map) throws Exception {
		return delete("dc01.doc0101MDelHis", map);
	}

	/**
	 *   승인요청
	 * */
	public int dcApprSave(EgovMap map)throws Exception {
		int insert = insert("dc01.dcApprSave", map);
		return (Integer) map.get("apprId");
	}

	/**
	 *   승인요청상세
	 * */
	public int dcApprDtlSave(EgovMap map) throws Exception {
		Integer saveType = 0;
			int insert = insert("dc01.gridData", map);
			saveType = 1;
		return saveType;
	}

	/**
	 *   결재위치 업데이트
	 * */
	public int dcApprDtlPosSave(EgovMap map) throws Exception {
		Integer saveType2 = 0;
			int update = update("dc01.dcApprDtlPosSave", map);
			saveType2 = 1;
		return saveType2;
	}

	/**
	 *  결재id업데이트
	 * */
	public int dcApprIdSave(EgovMap map) throws Exception {
		Integer saveType3 = 0;
			int update = update("dc01.dcApprIdSave", map);
			saveType3 = 1;
		return saveType3;
	}

	/**
	 *   결재자명 조회
	 * */
	public List<Dc01VO> apprNameList(EgovMap egovMap) {
		return selectList("dc01.apprNameList", egovMap);
	}
}
