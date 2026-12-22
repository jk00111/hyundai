package iit.hdwp.batch.dao;

import java.util.List;

import javax.annotation.Resource;

import org.apache.ibatis.session.SqlSessionFactory;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class BatchWriteDAO extends EgovAbstractMapper {

	@Override
	@Resource(name="batchSqlSession")
	public void setSqlSessionFactory(SqlSessionFactory sqlSession) {
		super.setSqlSessionFactory(sqlSession);
	}

	/**
	 * 조직도 부서 수정
	 * */
	public void saveDrmDept(List<EgovMap> list) {
		for(EgovMap map : list){
			update("setDrm.saveDrmDept", map);
		}
	}

	/**
	 * 조직도 직책 조회
	 * */
	public void saveDrmPosition(List<EgovMap> list) {
		for(EgovMap map : list){
			update("setDrm.saveDrmPosition", map);
		}
	}

	/**
	 * 조직도 롤 조회
	 * */
	public void saveDrmRole(List<EgovMap> list) {
		for(EgovMap map : list){
			update("setDrm.saveDrmRole", map);
		}
	}

	/**
	 * 조직도 유저 조회
	 * */
	public void saveDrmUser(List<EgovMap> list) {
		for(EgovMap map : list){
			update("setDrm.saveDrmUser", map);
		}
	}

	/**
	 * 조직도 유저(겸직) 조회
	 * */
	public void saveDrmUser2(List<EgovMap> list) {
		for(EgovMap vo : list){
			update("setDrm.saveDrmUser2", vo);
		}
	}

	/**
	 * 조직도 유저(겸직 포함) SM_USER 업데이트
	 * */
	public void updateSmUser(EgovMap map) {
		update("setDrm.updateSmUserJob", map);
	}

	/**
	 * SM_USER에 조직도에 없는 사용자 미사용으로 수정
	 * 감식관 제외
	 */
	public void updateNotUseUserJob(EgovMap map) {
		update("setDrm.updateNotUseUserJob", map);
	}

	public void deleteDrmUser(EgovMap map) {
		update("setDrm.deleteDrmUser", map);
	}

	public void deleteDrmUser2(EgovMap map) {
		update("setDrm.deleteDrmUser2", map);
	}

    // 업무 대행자 해제
    public void deleteSubstUserByEndDate(EgovMap map) {
        update("setDrm.deleteSubstUserByEndDate", map);
    }
}
