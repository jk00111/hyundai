package iit.hdwp.ap.dao;

import iit.hdwp.ap.vo.ApprVO;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Ap04DAO extends EgovAbstractMapper {
	/**
	 * 반송 목록 조회
	 * */
	public List<ApprVO> selectListApprReject(EgovMap map) throws Exception {
		return selectList("ap04.selectListApprReject", map);
	}

	/**
	 * 결재 삭제
	 * */
	public void deleteAppr(EgovMap map) throws Exception {
		update("ap04.deleteAppr" ,map);
		update("ap04.deleteApprDtl",map);
	}

}
