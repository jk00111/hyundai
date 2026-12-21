package iit.hdLims.mn.dao;

import iit.hdLims.mn.vo.UserInfoVO;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class LgDAO extends EgovAbstractMapper {

	public Integer selectUserIdCheck(UserInfoVO userInfoVO) throws Exception {
		return selectOne("lg.selectUserIdCheck", userInfoVO);
	}

	public Integer selectUserPwCheck(UserInfoVO userInfoVO) throws Exception {
		return selectOne("lg.selectUserPwCheck", userInfoVO);
	}

	public EgovMap selectUserInfoCheck(EgovMap map) throws Exception {
		return selectOne("lg.selectUserInfoCheck", map);
	}

	public EgovMap selectGrpWareUserInfoCheck(EgovMap map) throws Exception {
		return selectOne("lg.selectGrpWareUserInfoCheck", map);
	}

	public void updateLgnFailCnt(UserInfoVO userInfoVO) throws Exception {
		update("lg.updateLgnFailCnt", userInfoVO);
	}

	public Integer selectLgnFailCnt(UserInfoVO userInfoVO) throws Exception {
		return selectOne("lg.selectLgnFailCnt", userInfoVO);
	}

	public void resetUserPw(EgovMap map) throws Exception {
		update("lg.resetUserPw", map);
	}
}
