package iit.hdwp.in.dao;

import iit.hdwp.in.vo.In08VO;
import iit.hdwp.util.CommonUtil;

import java.util.List;

import org.apache.logging.log4j.util.Strings;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class In08DAO extends EgovAbstractMapper {
	/*관리지침 메뉴 새로 생성 211124*/
	/**
	 * 관리지침 조회
	 * */
	public   List<In08VO> selectGudlList(EgovMap map) {
		return selectList("in08.selectGudlList", map);
	}

	/**
	 *  관리지침 저장
	 * */
	public void gudlSave(EgovMap map){

		String mngGudlIdx = (String) map.get("mngGudlIdx");

		if(Strings.isEmpty(mngGudlIdx)){
			insert("in08.insertGudl", map);
		}else{
			update("in08.updateGudl", map);
		}
	}

	/**
	 *  관리지침 자료실 삭제
	 * */
	public int gudlDelete(EgovMap map){
		Integer saveType = 0;
			int delete = delete("in08.gudlDelete", map);
			saveType = 1;
		return saveType;
	}
	/**
	 * 상세보기
	 * */
	public In08VO selectGudl(EgovMap map) throws Exception {
		In08VO in08VO = (In08VO) CommonUtil.mapToObject(selectOne("in08.selectGudl", map), In08VO.class);

		return in08VO;
	}
}
