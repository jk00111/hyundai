package iit.hdwp.qa.dao;

import iit.hdwp.qa.vo.AuintVO;
import iit.hdwp.util.CommonUtil;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Qa02DAO extends EgovAbstractMapper {
	/**
	 * 유권해석 조회
	 * */
	public AuintVO selectAuint(EgovMap map) throws Exception {
		return (AuintVO) CommonUtil.mapToObject(selectOne("qa02.selectAuint", map), AuintVO.class);
	}

	/**
	 * 유권해석 목록 조회
	 * */
	public List<AuintVO> selectListAuint(EgovMap map) throws Exception {
		return selectList("qa02.selectListAuint", map);
	}

	/**
	 * 유권해석 저장
	 * */
	public Integer saveAuint(EgovMap egovMap) throws Exception {
		Integer auintIdx = (Integer) egovMap.get("auintIdx");
		update("qa02.saveAuint", egovMap);
		if(auintIdx == null){
			auintIdx = (Integer) egovMap.get("auintIdxKey");
		}
		return auintIdx;
	}
	
	/**
	 * 유권해석 삭제
	 * 
	 */
	public int auintDelete(EgovMap map){
		Integer saveType = 0;
			int delete =delete("qa02.auintDelete", map);
			saveType = 1;
		return saveType;
	}
}
