package iit.hdLims.im.dao;

import iit.hdLims.im.vo.Im01VO;
import iit.hdLims.util.CommonUtil;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Im01DAO extends EgovAbstractMapper {
	
	/**
	 *   장비 저장
	 * */
	public int intmSave(EgovMap map){
		Integer saveType = 0;
			int insert = insert("im01.intmSave", map);
			saveType = 1;
		return saveType;
	}
	
	/**
	 *   장비 목록조회
	 * */
	public List<Im01VO> intmSelect(EgovMap egovMap) {
		return selectList("im01.intmSelect", egovMap);
	}
	
	/**
	 *   이미지fileSeq조회
	 * */
//	public List<Im01VO> fileSeqSelect(EgovMap egovMap) {
//		return selectList("im01.fileSeqSelect", egovMap);
	public Im01VO fileSeqSelect(EgovMap map) throws Exception {
		Im01VO im01VO = (Im01VO) CommonUtil.mapToObject(selectOne("im01.fileSeqSelect", map), Im01VO.class);

		return im01VO;
	}
}
