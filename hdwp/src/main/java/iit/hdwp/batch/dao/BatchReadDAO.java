package iit.hdwp.batch.dao;

import iit.hdwp.batch.vo.DrmDeptVO;
import iit.hdwp.batch.vo.DrmPositionVO;
import iit.hdwp.batch.vo.DrmRoleVO;
import iit.hdwp.batch.vo.DrmUserVO;

import java.util.List;

import javax.annotation.Resource;

import org.apache.ibatis.session.SqlSessionFactory;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class BatchReadDAO extends EgovAbstractMapper {

	@Override
	@Resource(name="batch2SqlSession")
	public void setSqlSessionFactory(SqlSessionFactory sqlSession) {
		super.setSqlSessionFactory(sqlSession);
	}

	/**
	 * 조직도 부서 조회
	 * */
	public List<EgovMap> selectListDrmDept(EgovMap map) {
		return selectList("getDrm.selectDrmDeprt", map);
	}

	/**
	 * 조직도 직책 조회
	 * */
	public List<EgovMap> selectDrmPosition(EgovMap map) {
		return selectList("getDrm.selectDrmPosition", map);
	}

	/**
	 * 조직도 롤 조회
	 * */
	public List<EgovMap> selectDrmRole(EgovMap map) {
		return selectList("getDrm.selectDrmRole", map);
	}

	/**
	 * 조직도 유저 조회
	 * */
	public List<EgovMap> selectDrmUser(EgovMap map) {
		return selectList("getDrm.selectDrmUser", map);
	}

	/**
	 * 조직도 유저(겸직) 조회
	 * */
	public List<EgovMap> selectDrmUser2(EgovMap map) {
		return selectList("getDrm.selectDrmUser2", map);
	}


}
