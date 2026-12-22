package iit.hdwp.in.dao;

import java.util.List;

import org.apache.logging.log4j.util.Strings;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;
import iit.hdwp.in.vo.In07VO;
import iit.hdwp.util.CommonUtil;

@Repository
public class In07DAO extends EgovAbstractMapper {

	/**
	 * 수입부적합 조회
	 * */
	public   List<In07VO> selectImpisList(EgovMap map) {
		return selectList("in07.selectImpisList", map);
	}

	/**
	 *  수입부적합 저장
	 * */
	public void impisSave(EgovMap map){

		String impisNonIdx = (String) map.get("impisNonIdx");

		if(Strings.isEmpty(impisNonIdx)){
			insert("in07.insertImpis", map);
		}else{
			update("in07.updateImpis", map);
		}
	}

	/**
	 *  수입부적합 임시저장
	 * */
	public void impisSaveTemp(EgovMap map){
		String impisNonIdx = (String) map.get("impisNonIdx");
		if(Strings.isEmpty(impisNonIdx)){
			insert("in07.insertImpisTemp", map);
		}else{
			update("in07.updateImpisTemp", map);
		}
	}

	/**
	 * 상세보기
	 * */
	public In07VO selectImpis(EgovMap map) throws Exception {
		In07VO in07VO = (In07VO) CommonUtil.mapToObject(selectOne("in07.selectImpis", map), In07VO.class);

		return in07VO;
	}

	/**
	 *   수입부적합 삭제
	 * */
	public int impisDelete(EgovMap map){
		Integer saveType = 0;
			int delete = delete("in07.impisDelete", map);
			saveType = 1;
		return saveType;
	}
}
