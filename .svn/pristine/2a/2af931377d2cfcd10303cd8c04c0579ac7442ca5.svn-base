package iit.hdLims.mg.dao;

import iit.hdLims.mg.vo.Mg01VO;

import java.util.List;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Mg07DAO extends EgovAbstractMapper {
	private static final Logger log = LogManager.getLogger();
	
	/**
	 *   결재 목록조회
	 * */
	public List<Mg01VO> mgRscrRsfcSelectAppr(EgovMap egovMap) {
		return selectList("mg07.mgRscrRsfcSelectAppr", egovMap);
	}
	
	/**
	 *   결재 목록조회(부재시)
	 * */
	public List<Mg01VO> mgRscrRsfcSelectApprOutY(EgovMap egovMap) {
		return selectList("mg07.mgRscrRsfcSelectApprOutY", egovMap);
	}
	
	/**
	 *   승인
	 * */
	public int mgRsfcApprUpdate(EgovMap map){
		Integer saveType = 0;
			update("mg05.gmEdmnApprUpdate1", map);
			update("mg05.gmEdmnApprUpdate", map);
			update("mg05.gmEdmnApprUpdateNext2", map);
			update("mg07.mgRscrApprUpdateNext3", map);
			saveType = 1;
		return saveType;
	}
	
	/**
	 *   승인(대리자)
	 * */
	public int mgRsfcApprUpdateOutY(EgovMap map){
		Integer saveType = 0;
			update("mg05.gmEdmnApprUpdate1OutY", map);
			update("mg05.gmEdmnApprUpdateOutY", map);
			update("mg05.gmEdmnApprUpdateNext2OutY", map);
			update("mg07.mgRscrApprUpdateNext3OutY", map);
			saveType = 1;
		return saveType;
	}
	
	/**
	 *   승인상태업데이트(완결)
	 * */
	public int mgRsfcApprCplUpdate(EgovMap map){
		Integer saveType = 0;
			update("mg07.mgRscrApprCplUpdate", map);
			update("mg07.mgRscrApprCplUpdate2", map);			
			saveType = 1;
		return saveType;
	}
	
	/**
	 *  반려
	 * */
	public int mgRsfcApprBack2(EgovMap map){
		Integer saveType = 0;		
			update("mg07.mgRscrStateUpdate", map);		
			update("mg05.gmEdmnApprLineStateUpdate", map);
			
		if(map.get("updateGridData03") != null){	
			update("mg05.gmEdmnApprReas", map);
		}
			update("mg05.gmEdmnApprProsStateUpdate", map);
			update("mg05.gmEdmnApprProsStateNowposUpdate", map);
			saveType = 1;
		return saveType;
	}
	/**
	 *  반려(1차결재자)
	 * */
	public int mgRsfcApprBack(EgovMap map){
		Integer saveType = 0;		
			update("mg07.mgRscrStateUpdate", map);
			update("mg05.gmEdmnApprLineStateUpdate", map);
			
		if(map.get("updateGridData03") != null){	
			update("mg05.gmEdmnApprReas", map);
			}			
			update("mg05.gmEdmnApprProsStateNowposUpdate", map);
			update("mg05.gmEdmnApprProsStateUpdate2", map);
			saveType = 1;
		return saveType;
	}
}
