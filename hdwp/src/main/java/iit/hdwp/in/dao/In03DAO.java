package iit.hdwp.in.dao;

import iit.hdwp.in.vo.In03VO;
import iit.hdwp.util.CommonUtil;

import java.util.List;

import org.apache.logging.log4j.util.Strings;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class In03DAO extends EgovAbstractMapper {

	/**
	 * 법령정보 자료실 조회
	 * */
	public List<In03VO> selectLawordDtaList(EgovMap map) {
		return selectList("in03.selectLawordDtaList", map);
	}

	/**
	 *  법령정보 자료실 저장
	 * */
	public void lawordDtaSave(EgovMap map) throws Exception{

		String lawordDtaIdx = (String) map.get("lawordDtaIdx");

		if(Strings.isEmpty(lawordDtaIdx)){
			insert("in03.insertLawordDta", map);
		}else{
			update("in03.updateLawordDta", map);
		}

	}

	/**
	 * 상세보기
	 * */
	public In03VO selectLawordDta(EgovMap map) throws Exception {
		In03VO in03VO = (In03VO) CommonUtil.mapToObject(selectOne("in03.selectLawordDta", map), In03VO.class);

		return in03VO;
	}

	/**
	 *  법령정보 자료실 삭제
	 * */
	public int lawordDtaDelete(EgovMap map){
		Integer saveType = 0;
			int delete = delete("in03.lawordDtaDelete", map);
			saveType = 1;
		return saveType;
	}
}
