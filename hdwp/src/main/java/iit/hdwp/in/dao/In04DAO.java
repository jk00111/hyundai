package iit.hdwp.in.dao;

import iit.hdwp.in.vo.In04VO;
import iit.hdwp.util.CommonUtil;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class In04DAO extends EgovAbstractMapper {

	/**
	 * 교육자료 목록 조회
	 * */
	public List<EgovMap> selectEdcList(EgovMap map) throws Exception {
		return selectList("in04.selectEdcList", map);
	}

	/**
	 * 교육자료 조회
	 * */
	public EgovMap selectEdc(EgovMap map) throws Exception {
		return selectOne("in04.selectEdc", map);
	}

	/**
	 *  저장
	 * */
	public int edcSave(EgovMap map) throws Exception{
		Integer edcDtaIdx = (Integer) map.get("edcDtaIdx");
		if(edcDtaIdx == null){
			insert("in04.insertEdc", map);
			edcDtaIdx = (Integer) map.get("edcDtaKey");
		}else{
			update("in04.updateEdc", map);
		}
		return edcDtaIdx;
	}
	/**
	 * 상세보기
	 * */
	public In04VO selectEdcDtl(EgovMap map) throws Exception {
		In04VO in04VO = (In04VO) CommonUtil.mapToObject(selectOne("in04.selectEdcDtl", map), In04VO.class);

		return in04VO;
	}
	/**
	 *  삭제
	 * */
	public int edcDelete(EgovMap map){
		Integer saveType = 0;
			int update = update("in04.edcDelete", map);
			saveType = 1;
		return saveType;
	}
	
	/**
	 *  공개여부 변경
	 * */
	public int edcOpenYnReSave(EgovMap map){
		Integer saveType = 0;
			int update = update("in04.edcOpenYnReSave", map);
			saveType = 1;
		return saveType;
	}
}
