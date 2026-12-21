package iit.hdLims.ar.dao;

import iit.hdLims.ar.vo.Ar08VO;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Ar08DAO extends EgovAbstractMapper {

	public List<Ar08VO> selectListSmpDsus(EgovMap egovMap) {
		return selectList("ar08.selectListSmpDsus", egovMap);
	}

	public List<Ar08VO> smpBarcode(EgovMap egovMap) {
		return selectList("ar08.smpBarcode", egovMap);
	}

	/**
	 *   폐기저장
	 * */
	public int arSmpDsusSave(EgovMap map){
		Integer saveType = 0;
			int insert = insert("ar08.arSmpDsusSave", map);
			saveType = 1;
		return saveType;
	}
}
