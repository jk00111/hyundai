package iit.hdwp.in.dao;

import iit.hdwp.in.vo.In02VO;
import iit.hdwp.util.CommonUtil;

import java.util.List;

import org.apache.logging.log4j.util.Strings;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class In02DAO extends EgovAbstractMapper {

	/**
	 * 법령정보 조회
	 * */
	public List<In02VO> selectLawordList(EgovMap map) {
		return selectList("in02.selectLawordList", map);
	}

	/**
	 *  법령정보 저장
	 * */
	public int lawordSave(EgovMap map) throws Exception{
		String lawInfoIdx = (String) map.get("lawInfoIdx");

		Integer saveType = 0;
		if(Strings.isEmpty(lawInfoIdx)){
			insert("in02.insertLaword", map);
			saveType = 1;
		}else{
			update("in02.updateLaword", map);
			saveType = 2;
		}

		return saveType;
	}

	/**
	 *  법령정보 임시저장
	 * */
	public int lawordSaveTemp(EgovMap map) throws Exception{

		String lawInfoIdx = (String) map.get("lawInfoIdx");

		Integer saveType = 0;
		if(Strings.isEmpty(lawInfoIdx)){
			insert("in02.insertLawordTemp", map);
			saveType = 1;
		}else{
			update("in02.updateLawordTemp", map);
			saveType = 2;
		}

		return saveType;
	}

	/**
	 * 상세보기
	 * */
	public In02VO selectLawordDtl(EgovMap map) throws Exception {
		In02VO in02VO = (In02VO) CommonUtil.mapToObject(selectOne("in02.selectLawordDtl", map), In02VO.class);

		return in02VO;
	}

	/**
	 *  법령정보 삭제
	 * */
	public int lawordDelete(EgovMap map){
		Integer saveType = 0;
			int delete = delete("in02.lawordDelete", map);
			saveType = 1;
		return saveType;
	}
}
