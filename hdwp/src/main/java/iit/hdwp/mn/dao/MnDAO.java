package iit.hdwp.mn.dao;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;
import iit.hdwp.mn.vo.MainbrdLstVO;
import iit.hdwp.mn.vo.UserInfoVO;
import iit.hdwp.sm.vo.MenuVO;
import iit.hdwp.util.CommonUtil;
import org.springframework.stereotype.Repository;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Repository
public class MnDAO extends EgovAbstractMapper {
    public Integer selectUserIdCheck(UserInfoVO userInfoVO) throws Exception {
        return selectOne("mn.selectUserIdCheck", userInfoVO);
    }

    public Integer selectUserNmCheck(UserInfoVO userInfoVO) throws Exception {
        return selectOne("mn.selectUserNmCheck", userInfoVO);
    }

    public Integer selectUserPwCheck(UserInfoVO userInfoVO) throws Exception {
        return selectOne("mn.selectUserPwCheck", userInfoVO);
    }

    public Integer selectUserMobileCheck(UserInfoVO userInfoVO) throws Exception {
        return selectOne("mn.selectUserMobileCheck", userInfoVO);
    }

    public EgovMap selectUserInfoCheck(EgovMap map) throws Exception {
        return selectOne("mn.selectUserInfoCheck", map);
    }

    public EgovMap selectUserMobileInfoCheck(EgovMap map) throws Exception {
        return selectOne("mn.selectUserMobileInfoCheck", map);
    }

    public EgovMap selectGrpWareUserInfoCheck(EgovMap map) throws Exception {
        return selectOne("mn.selectGrpWareUserInfoCheck", map);
    }

    public EgovMap selectUserInfoCheck2(EgovMap map) {
        return selectOne("mn.selectUserInfoCheck2", map);
    }

    public List<MenuVO> menus(HashMap<String, String> map) throws Exception {
        return selectList("mn.menus", map);
    }

    public List<Map<String, Object>> topMenu(EgovMap map) throws Exception {
        return selectList("mn.topMenu", map);
    }

    public List<Map<String, Object>> leftMenu(EgovMap map) throws Exception {
        return selectList("mn.leftMenu", map);
    }

    public List<Map<String, Object>> apprLeftMenu(EgovMap map) throws Exception {
        return selectList("mn.apprLeftMenu", map);
    }

    public List<MainbrdLstVO> selectListInfoAlert(EgovMap map) throws Exception {
        return selectList("mn.selectListInfoAlert", map);
    }

    public List<MainbrdLstVO> selectListEtcAlert(EgovMap map) throws Exception {
        return selectList("mn.selectListEtcAlert", map);
    }

    public List<MainbrdLstVO> selectSaniGradeExpDtAlert(EgovMap map) {
        return selectList("mn.selectSaniGradeExpDtAlert", map);
	}

    public void alertRelease(EgovMap egovMap) {
        update("mn.alertReleaseInfo", egovMap);
    }

    public MainbrdLstVO getAlertCnt(EgovMap map) {
        return (MainbrdLstVO) CommonUtil.mapToObject(selectOne("mn.selectListCountAlert", map), MainbrdLstVO.class);
    }

    public List<UserInfoVO> pluralOfficeList(EgovMap map) throws Exception {
        return selectList("mn.pluralOfficeList", map);
    }

    public Integer selectConfigPw(EgovMap map) throws Exception {
        return selectOne("mn.selectConfigPw", map);
    }

    public void updateAccTerms(EgovMap egovMap) throws Exception {
        update("mn.updateAccTerms", egovMap);
    }

    public void updateLgnFailCnt(UserInfoVO userInfoVO) throws Exception {
        update("mn.updateLgnFailCnt", userInfoVO);
    }

    public Integer selectLgnFailCnt(UserInfoVO userInfoVO) throws Exception {
        return selectOne("mn.selectLgnFailCnt", userInfoVO);
    }

    public void resetUserPw(EgovMap map) throws Exception {
        update("mn.resetUserPw", map);
    }
}
