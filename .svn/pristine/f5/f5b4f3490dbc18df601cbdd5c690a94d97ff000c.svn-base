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
public class Mg05DAO extends EgovAbstractMapper {
	private static final Logger log = LogManager.getLogger();

	/**
	 *   교육 목록조회
	 * */
	public List<Mg01VO> gmEdmnSelectAppr(EgovMap egovMap) {
		return selectList("mg05.gmEdmnSelectAppr", egovMap);
	}

	/**
	 *   교육 목록조회(부재시)
	 * */
	public List<Mg01VO> gmEdmnSelectApprOutY(EgovMap egovMap) {
		return selectList("mg05.gmEdmnSelectApprOutY", egovMap);
	}

	/**
	 *   결재 정보조회
	 * */
	public List<Mg01VO> apprGmSelect(EgovMap egovMap) {
		return selectList("mg05.apprGmSelect", egovMap);
	}

	/**
	 *   결재 정보Seq조회
	 * */
	public Mg01VO apprGmSelectSeq(EgovMap map)throws Exception {
		Mg01VO mg01VO = (Mg01VO) CommonUtil.mapToObject(selectOne("mg05.apprGmSelectSeq", map), Mg01VO.class);

		return mg01VO;
	}

	/**
	 *   결재마지막차수 조회
	 * */
	public Mg01VO selectMaxSeq(EgovMap map)throws Exception {
		Mg01VO mg01VO = (Mg01VO) CommonUtil.mapToObject(selectOne("mg05.selectMaxSeq", map), Mg01VO.class);

		return mg01VO;
	}

	/**
	 *  부재여부 조회
	 * */
	public Mg01VO userOutYnSelect(EgovMap map)throws Exception {
		Mg01VO mg01VO = (Mg01VO) CommonUtil.mapToObject(selectOne("mg05.userOutYnSelect", map), Mg01VO.class);

		return mg01VO;
	}
	/**
	 *   승인
	 * */
	public int gmEdmnApprUpdate(EgovMap map) {
		int saveType = 0;
		update("mg05.gmEdmnApprUpdate", map);  //결재자 nowPos확인
		update("mg05.gmEdmnApprUpdateNext2", map);  //다음 결재자 nowPos update

		//마지막 결재 확인여부
		String strState = selectOne("mg05.gmEdmnApprUpdateLast", map);

		//main상태값 확인
		if(strState != null && (strState.equals("P04001")||strState.equals("P04003"))) {
			update("mg05.gmEdmnApprCplUpdate", map);
			update("mg05.gmEdmnApprCplUpdate2", map);
		} else
			update("mg05.gmEdmnApprUpdateNext3", map);

		saveType = 1;
		return saveType;
	}

	/**
	 *   승인(대리자)
	 * */
	public int gmEdmnApprUpdateOutY(EgovMap map){
		Integer saveType = 0;
			update("mg05.gmEdmnApprUpdate1OutY", map);
			update("mg05.gmEdmnApprUpdateOutY", map);
			update("mg05.gmEdmnApprUpdateNext2OutY", map);
			update("mg05.gmEdmnApprUpdateNext3OutY", map);
			saveType = 1;
		return saveType;
	}

	/**
	 *  반려(X)
	 * */
	public int gmEdmnApprBack2(EgovMap map){
		Integer saveType = 0;
			update("mg05.gmEdmnStateUpdate", map);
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
	 *  반려
	 * */
	public int gmEdmnApprBack(EgovMap map){
		Integer saveType = 0;
			update("mg05.gmEdmnStateUpdate", map);
			update("mg05.gmEdmnApprLineStateUpdate", map);

		if(map.get("updateGridData03") != null){
			update("mg05.gmEdmnApprReas", map);
			}
			update("mg05.gmEdmnApprProsStateNowposUpdate", map);
			//update("mg05.gmEdmnApprProsStateUpdate2", map);
			saveType = 1;
		return saveType;
	}

	/**
	 *   승인상태업데이트(완결)
	 * */
	public int gmEdmnApprCplUpdate(EgovMap map){
		Integer saveType = 0;
			update("mg05.gmEdmnApprCplUpdate", map);
			update("mg05.gmEdmnApprCplUpdate2", map);
			saveType = 1;
		return saveType;
	}
}
