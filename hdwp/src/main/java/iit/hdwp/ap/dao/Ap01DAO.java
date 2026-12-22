package iit.hdwp.ap.dao;

import iit.hdwp.ap.vo.ApprVO;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Ap01DAO extends EgovAbstractMapper {

	/**
	 * 미결 목록 조회
	 * */
	public List<ApprVO> selectListSuspense(EgovMap map) throws Exception {
		return selectList("ap01.selectListSuspense", map);
	}
}
