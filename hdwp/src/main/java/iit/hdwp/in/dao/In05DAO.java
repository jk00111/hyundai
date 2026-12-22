package iit.hdwp.in.dao;

import iit.hdwp.in.vo.In05VO;
import iit.hdwp.util.CommonUtil;

import java.util.List;

import org.apache.logging.log4j.util.Strings;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class In05DAO extends EgovAbstractMapper {

	/**
	 * 수입검사강화 조회
	 * */
	public   List<In05VO> selectImpisList(EgovMap map) {
		return selectList("in05.selectImpisList", map);
	}

	/**
	 *  수입검사강화 저장
	 * */
	public void impisSave(EgovMap map){

		String impisIdx = (String) map.get("impisIdx");

		if(Strings.isEmpty(impisIdx)){
			insert("in05.insertImpis", map);
		}else{
			update("in05.updateImpis", map);
		}
	}

	/**
	 *  수입검사강화 임시저장
	 * */
	public void impisSaveTemp(EgovMap map){
		String impisIdx = (String) map.get("impisIdx");
		if(Strings.isEmpty(impisIdx)){
			insert("in05.insertImpisTemp", map);
		}else{
			update("in05.updateImpisTemp", map);
		}
	}

	/**
	 * 상세보기
	 * */
	public In05VO selectImpis(EgovMap map) throws Exception {
		In05VO in05VO = (In05VO) CommonUtil.mapToObject(selectOne("in05.selectImpis", map), In05VO.class);

		return in05VO;
	}

	/**
	 *   수입검사 삭제
	 * */
	public int impisDelete(EgovMap map){
		Integer saveType = 0;
			int delete = delete("in05.impisDelete", map);
			saveType = 1;
		return saveType;
	}
}
