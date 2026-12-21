package iit.hdLims.im.dao;

import iit.hdLims.im.vo.Im01VO;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Im05DAO extends EgovAbstractMapper {

	/**
	 *   중간점검결재 목록조회
	 * */
	public List<Im01VO> chckApprSelect(EgovMap egovMap) {
		return selectList("im05.chckApprSelect", egovMap);
	}
	
	/**
	 *   중간점검 승인
	 * */
	public int skilChckApprSave(EgovMap map){
		Integer saveType = 0;
			int update = update("im05.skilChckApprSave", map);
			saveType = 1;
		return saveType;
	}
	
}
