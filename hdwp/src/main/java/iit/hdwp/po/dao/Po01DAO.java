package iit.hdwp.po.dao;

import iit.hdwp.po.vo.Po01VO;
import iit.hdwp.po.vo.Po01HistVO;
import iit.hdwp.util.CommonUtil;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Po01DAO extends EgovAbstractMapper {
	
	/**
	 * 양식장 조회 
	 * */
	public List<Po01VO> selectFarmFishList(EgovMap map) {
		return selectList("po01.selectFarmFishList", map);
	}
	
	/**
	 * 양식장 현황 조회 
	 * */
	public List<Po01VO> selectFarmStatisticList(EgovMap map) {
		return selectList("po01.selectFarmStatisticList", map);
	}
	
	/**
	 * 양식장 이력 조회 
	 * */
	public List<Po01HistVO> selectFarmFishHistList(EgovMap map) {
		return selectList("po01.selectFarmFishHistList", map);
	}
	
	/**
	 * 분석결과 
	 * */
	public List<Po01HistVO> parmFishResult(EgovMap map) {
		return selectList("po01.parmFishResult", map);
	}
	
	/**
	 * 양식장 등록
	 * */
	public int farmFishSave(EgovMap map){
		Integer saveType = 0;
			int insert = insert("po01.insertFarmFish", map); 
			saveType = 1;
		return saveType;
	}
	
	/**
	 * 양식장 사용중지
	 * */
	public int updateFarmFishHistStop(EgovMap map){
		Integer saveType = 0;
			int insert = insert("po01.updateFarmFishHistStop", map); 
			saveType = 1;
		return saveType;
	}
	
	/**
	 * 양식장 사용시작
	 * */
	public int updateFarmFishHistStart(EgovMap map){
		Integer saveType = 0;
			int insert = insert("po01.updateFarmFishHistStart", map); 
			saveType = 1;
		return saveType;
	}
	
	/**
	 * 최근이력
	 * */
	public Po01HistVO farmFishLastHist(EgovMap map) throws Exception {
		Po01HistVO po01HistVO = (Po01HistVO) CommonUtil.mapToObject(selectOne("po01.farmFishLastHist", map), Po01HistVO.class);
		
		return po01HistVO;
	}
	
	/**
	 * 양식장 이력 수정
	 * */
	public int farmFishModify(EgovMap map){
		Integer saveType = 0;
			int update = update("po01.farmFishModify", map); 
			saveType = 1;
		return saveType;
	}
	
	/**
	 * 양식장 이력 삭제
	 * */
	public int farmFishDelete(EgovMap map){
		Integer saveType = 0;
			int delete = delete("po01.farmFishDelete", map); 
			saveType = 1;
		return saveType;
	}
	
	/**
	 * 상세보기
	 * */
	public Po01VO farmFishDtl(EgovMap map) throws Exception {
		Po01VO po01VO = (Po01VO) CommonUtil.mapToObject(selectOne("po01.farmFishDtl", map), Po01VO.class);
		
		return po01VO;
	}
	
	/**
	 * 양식장 삭제
	 * */
	public int farmDelete(EgovMap map){
		Integer saveType = 0;
			int update = update("po01.farmDelete", map); 
			saveType = 1;
		return saveType;
	}
}
