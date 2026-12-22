package iit.hdwp.po.dao;

import iit.hdwp.po.vo.Po02VO;
import iit.hdwp.util.CommonUtil;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Po02DAO extends EgovAbstractMapper {

	/**
	 * 농장 조회 
	 * */
	public List<Po02VO> selectFarmPlant(EgovMap map) {
		return selectList("po02.selectFarmPlant", map);
	}
	
	/**
	 * 분석결과 
	 * */
	public List<Po02VO> parmPlantResult(EgovMap map) {
		return selectList("po02.parmPlantResult", map);
	}
	
	/**
	 * 농장 등록
	 * */
	public int farmPlantSave(EgovMap map){
		Integer saveType = 0;
			int insert = insert("po02.farmPlantSave", map); 
			saveType = 1;
		return saveType;
	}
	
	/**
	 * 상세보기
	 * */
	public Po02VO farmPlantDtl(EgovMap map) throws Exception {
		Po02VO po02VO = (Po02VO) CommonUtil.mapToObject(selectOne("po02.farmPlantDtl", map), Po02VO.class);
		
		return po02VO;
	}
	
	/**
	 * 농장 삭제
	 * */
	public int farmPlantDelete(EgovMap map){
		Integer saveType = 0;
			int update = update("po02.farmPlantDelete", map); 
			saveType = 1;
		return saveType;
	}
}
