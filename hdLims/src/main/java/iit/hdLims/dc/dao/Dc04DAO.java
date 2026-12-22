package iit.hdLims.dc.dao;

import iit.hdLims.dc.vo.Dc01VO;
import iit.hdLims.util.CommonUtil;

import java.util.List;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;
@Repository
public class Dc04DAO extends EgovAbstractMapper{

	private static final Logger log = LogManager.getLogger();
	/**
	 *   문서 목록조회
	 * */
	public List<Dc01VO> dcSelectAppr(EgovMap egovMap) {
		return selectList("dc04.dcSelectAppr", egovMap);
	}

	/**
	 *   승인
	 * */
	public int dcApprUpdate(EgovMap map) {
		Integer saveType = 0;
		update("dc04.dcApprUpdate1", map);
		update("dc04.dcApprUpdate", map);
		update("dc04.dcApprUpdateNext2", map);
		update("dc04.dcApprUpdateNext3", map);
		saveType = 1;
	return saveType;
		/*int saveType = 0;
		update("dc04.dcApprUpdate", map);  //결재자 nowPos확인
		update("dc04.dcApprUpdateNext2", map);  //다음 결재자 nowPos update

		//마지막 결재 확인여부
		String strState = selectOne("dc04.dcApprUpdateLast", map);

		//main상태값 확인
		if(strState != null && (strState.equals("P04001")||strState.equals("P04003"))) {
			update("dc04.dcApprCplUpdate", map);
			update("dc04.dcApprCplUpdate2", map);
		} else
			update("dc04.dcApprUpdateNext3", map);

		saveType = 1;
		return saveType;*/
	}
	/**
	 *   승인(대리자)
	 * */
	public int dcApprUpdateOutY(EgovMap map){
		Integer saveType = 0;
			update("dc04.dcApprUpdate1OutY", map);
			update("dc04.dcApprUpdateOutY", map);
			update("dc04.dcApprUpdateNext2OutY", map);
			update("dc04.dcApprUpdateNext3OutY", map);
			saveType = 1;
		return saveType;
	}
	/**
	 *  부재여부 조회
	 * */
	public Dc01VO userOutYnSelect(EgovMap map)throws Exception {
		Dc01VO dc01VO = (Dc01VO) CommonUtil.mapToObject(selectOne("dc04.userOutYnSelect", map), Dc01VO.class);

		return dc01VO;
	}

	/**
	 *   결재 정보조회
	 * */
	public List<Dc01VO> apprDcSelect(EgovMap egovMap) {
		return selectList("dc04.apprDcSelect", egovMap);
	}

	/**
	 *   결재 정보Seq조회
	 * */
	public Dc01VO apprDcSelectSeq(EgovMap map)throws Exception {
		Dc01VO dc01VO = (Dc01VO) CommonUtil.mapToObject(selectOne("dc04.apprDcSelectSeq", map), Dc01VO.class);

		return dc01VO;
	}
	/**
	 *  반려
	 * */
	public int dcApprBack2(EgovMap map){
		Integer saveType = 0;
			//update("dc04.dcStateUpdate", map);
			//update("dc04.dcApprLineStateUpdate", map);

		if(map.get("updateGridData03") != null){
			update("dc04.dcApprReas", map);
		}
			update("dc04.dcApprProsStateUpdate", map);
			update("dc04.dcApprProsStateNowposUpdate", map);
			saveType = 1;
		return saveType;
	}
	/**
	 *  반려(1차결재자)
	 * */
	public int dcApprBack(EgovMap map){
		Integer saveType = 0;
			update("dc04.dcStateUpdate", map);
			update("dc04.dcApprLineStateUpdate", map);

		if(map.get("updateGridData03") != null){
			update("dc04.dcApprReas", map);
			}
			update("dc04.dcApprProsStateNowposUpdate", map);
			update("dc04.dcApprProsStateUpdate2", map);
			saveType = 1;
		return saveType;
	}

	/**
	 *   결재마지막차수 조회
	 * */
	public Dc01VO selectMaxSeq(EgovMap map)throws Exception {
		Dc01VO dc01VO = (Dc01VO) CommonUtil.mapToObject(selectOne("dc04.selectMaxSeq", map), Dc01VO.class);

		return dc01VO;
	}

	/**
	 *   승인상태업데이트(완결)
	 * */
	public int dcApprCplUpdate(EgovMap map){
		Integer saveType = 0;
			update("dc04.dcApprCplUpdate", map);
			update("dc04.dcApprCplUpdate2", map);
			saveType = 1;
		return saveType;
	}
	/**
	 *   대결자 여부 조회
	 * */
	public Dc01VO apprUserSelect(EgovMap map)throws Exception {
		Dc01VO dc01VO = (Dc01VO) CommonUtil.mapToObject(selectOne("dc04.apprUserSelect", map), Dc01VO.class);

		return dc01VO;
	}
}
