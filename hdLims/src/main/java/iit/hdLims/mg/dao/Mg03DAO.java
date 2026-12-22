package iit.hdLims.mg.dao;

import iit.hdLims.mg.vo.Mg01VO;

import java.util.List;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Mg03DAO extends EgovAbstractMapper {
	private static final Logger log = LogManager.getLogger();
	
	/**
	 *   교육 목록조회
	 * */
	public List<Mg01VO> gmCmskSelectAppr(EgovMap egovMap) {
		return selectList("mg03.gmCmskSelectAppr", egovMap);
	}
	
	/**
	 *   교육 목록조회(부재시)
	 * */
	public List<Mg01VO> gmCmskSelectApprOutY(EgovMap egovMap) {
		return selectList("mg03.gmCmskSelectApprOutY", egovMap);
	}
	
	/**
	 *   승인
	 * */
	public int gmCmskApprUpdate(EgovMap map){
		Integer saveType = 0;
			update("mg03.gmCmskApprUpdate1", map);
			update("mg03.gmCmskApprUpdate", map);
			update("mg03.gmCmskApprUpdateNext2", map);
			update("mg03.gmCmskApprUpdateNext3", map);
			saveType = 1;
		return saveType;
	}
	
	/**
	 *   승인(대리자)
	 * */
	public int gmCmskApprUpdateOutY(EgovMap map){
		Integer saveType = 0;
			update("mg03.gmCmskApprUpdate1OutY", map);
			update("mg03.gmCmskApprUpdateOutY", map);
			update("mg03.gmCmskApprUpdateNext2OutY", map);
			update("mg03.gmCmskApprUpdateNext3OutY", map);
			saveType = 1;
		return saveType;
	}
	
	/**
	 *   승인상태업데이트(완결)
	 * */
	public int gmCmskApprCplUpdate(EgovMap map){
		Integer saveType = 0;
			update("mg03.gmCmskApprCplUpdate", map);
			update("mg03.gmCmskApprCplUpdate2", map);			
			saveType = 1;
		return saveType;
	}
	
	/**
	 *  반려
	 * */
	public int gmCmskApprBack2(EgovMap map){
		Integer saveType = 0;		
			update("mg03.gmCmskStateUpdate", map);		
			update("mg03.gmCmskApprLineStateUpdate", map);
			
		if(map.get("updateGridData03") != null){	
			update("mg03.gmCmskApprReas", map);
		}
			update("mg03.gmCmskApprProsStateUpdate", map);
			update("mg03.gmCmskApprProsStateNowposUpdate", map);
			saveType = 1;
		return saveType;
	}
	/**
	 *  반려(1차결재자)
	 * */
	public int gmCmskApprBack(EgovMap map){
		Integer saveType = 0;		
			update("mg03.gmCmskStateUpdate", map);		
			update("mg03.gmCmskApprLineStateUpdate", map);
			
		if(map.get("updateGridData03") != null){	
			update("mg03.gmCmskApprReas", map);
			}			
			update("mg03.gmCmskApprProsStateNowposUpdate", map);
			update("mg03.gmCmskApprProsStateUpdate2", map);
			saveType = 1;
		return saveType;
	}
}
