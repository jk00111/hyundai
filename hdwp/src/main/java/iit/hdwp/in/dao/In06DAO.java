package iit.hdwp.in.dao;

import iit.hdwp.in.vo.In06VO;
import iit.hdwp.util.CommonUtil;

import java.util.List;

import org.apache.logging.log4j.util.Strings;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class In06DAO extends EgovAbstractMapper {

	/**
	 * 관리지침 조회
	 * */
	public   List<In06VO> selectGudlList(EgovMap map) {
		return selectList("in06.selectGudlList", map);
	}

	/**
	 *  관리지침 저장
	 * */
	public void gudlSave(EgovMap map){

		String mngGudlIdx = (String) map.get("mngGudlIdx");

		if(Strings.isEmpty(mngGudlIdx)){
			insert("in06.insertGudl", map);
		}else{
			update("in06.updateGudl", map);
		}
	}

	/**
	 *  관리지침 자료실 삭제
	 * */
	public int gudlDelete(EgovMap map){
		Integer saveType = 0;
			int delete = delete("in06.gudlDelete", map);
			saveType = 1;
		return saveType;
	}
	/**
	 * 상세보기
	 * */
	public In06VO selectGudl(EgovMap map) throws Exception {
		In06VO in06VO = (In06VO) CommonUtil.mapToObject(selectOne("in06.selectGudl", map), In06VO.class);

		return in06VO;
	}
}
