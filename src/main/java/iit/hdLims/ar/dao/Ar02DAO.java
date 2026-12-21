package iit.hdLims.ar.dao;

import iit.hdLims.ar.vo.ArReqVO;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Ar02DAO extends EgovAbstractMapper {

	public int saveReqAssignCheck(String reqNo) throws Exception{
		return selectOne("ar02.saveReqAssignCheck", reqNo);
	};

	/**
	 * @Method selectListUniqueItm
	 * @Date 2016. 5. 31.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 시험항목 중복체크(시료당 시험항목은 무조건 세부시험항목 포함해서 1개)
	 * @return List<ArReqVO>
	 */
	public List<EgovMap> selectListUniqueItm(EgovMap map) throws Exception {
		return selectList("ar02.selectListUniqueItm", map);
	}

	/**
	 * @Method updateReqAssign
	 * @Date 2016. 5. 4.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 실험재정 의뢰정보 저장
	 * @return void
	 */
	public void updateReqAssign(EgovMap egovMap) throws Exception {
		update("ar02.updateReqAssign", egovMap);
	}

	/**
	 * @Method updateReqSkilId
	 * @Date 2016. 5. 4.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 기술책임자저장
	 * @return void
	 */
	public void updateReqSkilId(EgovMap egovMap) throws Exception{
		update("ar02.updateReqSkilId", egovMap);
	}

	/**
	 * @Method resetItmLabDept
	 * @Date 2016. 5. 9.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 시험항목 부서 초기화
	 * @return void
	 */
	public void resetItmLabDept(EgovMap egovMap) throws Exception{
		update("ar02.resetItmLabDept", egovMap);
	}

	/**
	 * @Method updateReqItmAllRstId
	 * @Date 2016. 6. 24.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 실험배정시 세션정보로 해당 실험부서의 시험항목 전체 결과입력자 저장
	 * @return void
	 */
	public void updateReqItmAllRstId(EgovMap egovMap) throws Exception{
		update("ar02.updateReqItmAllRstId", egovMap);
	}

}
