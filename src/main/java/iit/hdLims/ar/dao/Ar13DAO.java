package iit.hdLims.ar.dao;

import iit.hdLims.ar.vo.ArApprVO;
import iit.hdLims.ar.vo.ArReqVO;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Ar13DAO extends EgovAbstractMapper {

	public List<ArReqVO> selectListApprReq(EgovMap egovMap) throws Exception {
		return selectList("ar13.selectListApprReq", egovMap);
	}

	public List<ArApprVO> selectListRstApprDtl(EgovMap egovMap) throws Exception {
		return selectList("ar13.selectListRstApprDtl", egovMap);
	}

	/**
	 * @Method updateRstAllApprDtl
	 * @Date 2016. 5. 20.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 일괄 승인
	 * @return void
	 */
	public void updateRstAllApprDtl(EgovMap egovMap) {
		update("ar13.updateRstAllApprDtl", egovMap);
	}

	/**
	 * @Method updateRstAllApprDtlNext
	 * @Date 2016. 5. 20.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 일괄승인 다음차수
	 * @return List<ArApprVO>
	 */
	public List<ArApprVO> updateRstAllApprDtlNext(EgovMap egovMap) throws Exception {
		return selectList("ar13.updateRstAllApprDtlNext", egovMap);
	}

	/**
	 * @Method updateRstAllApprEnd
	 * @Date 2016. 5. 20.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 일괄승인 END
	 * @return List<ArApprVO>
	 */
	public List<ArApprVO> updateRstAllApprEnd(EgovMap egovMap) throws Exception {
		return selectList("ar13.updateRstAllApprEnd", egovMap);
	}

	/**
	 * @Method updateRstAllState
	 * @Date 2016. 5. 20.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 일괄승인 이후 의뢰진행상태 변경
	 * @return List<ArApprVO>
	 */
	public List<ArApprVO> updateRstAllState(EgovMap egovMap) throws Exception {
		return selectList("ar13.updateRstAllState", egovMap);
	}

	public List<EgovMap> selectApprDtlNoList(EgovMap egovMap) throws Exception {
		return selectList("ar13.selectApprDtlNoList", egovMap);
	}
	/**
	 * @Method updatePopCnfmYn
	 * @Date 2022. 5. 13.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 결재승인 이후 의뢰진행상태 성적서발행완료 시 메인팝업노출여부 설정
	 * @return List<ArApprVO>
	 */
	public int updatePopCnfmYn(EgovMap egovMap) throws Exception {
		return update("ar13.updatePopCnfmYn", egovMap);
	}

	/**
	 * @Method selectReqStateLst
	 * @Date 2022. 5. 13.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 일괄승인 이후 의뢰진행상태 성적서발행완료 인것 조회
	 * @return List<ArApprVO>
	 */
	public List<EgovMap> selectReqStateLst(EgovMap egovMap) throws Exception {
		return selectList("ar13.selectReqStateLst", egovMap);
	}

	/**
	 * @Method updateRstAllPopCnfmYn
	 * @Date 2022. 5. 13.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 일괄승인 이후 의뢰진행상태 성적서발행완료 시 메인팝업노출여부 설정
	 * @return List<ArApprVO>
	 */
	public List<ArApprVO> updateRstAllPopCnfmYn(EgovMap egovMap) throws Exception {
		return selectList("ar13.updateRstAllPopCnfmYn", egovMap);
	}
}
