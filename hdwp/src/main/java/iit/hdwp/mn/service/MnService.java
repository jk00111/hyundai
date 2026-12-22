package iit.hdwp.mn.service;

import egovframework.rte.psl.dataaccess.util.EgovMap;
import iit.hdwp.mn.vo.MainbrdLstVO;
import iit.hdwp.mn.vo.UserInfoVO;

import java.util.List;
import java.util.Map;


/**
 * @author 김도영
 * @version 1.0
 * @Class Name : MnService.java
 * @Description : Main Business class
 * @Modification Information
 * @see Copyright (C)  All right reserved.
 * @since 2016.02.15
 */
public interface MnService {

    public UserInfoVO loginCheck(UserInfoVO userInfoVO);

    public UserInfoVO grpWareloginCheck(UserInfoVO userInfoVO);

    public List<Map<String, Object>> selectTopMenuList(EgovMap map) throws Exception;

    public List<Map<String, Object>> selectLeftMenuList(EgovMap egovMap) throws Exception;

    public List<Map<String, Object>> selectListApprLeftMenu(EgovMap egovMap) throws Exception;

    public List<MainbrdLstVO> selectListInfoAlert(EgovMap map) throws Exception;

    public List<MainbrdLstVO> selectListEtcAlert(EgovMap map) throws Exception;

    public List<MainbrdLstVO> selectSaniGradeExpDtAlert(EgovMap map);

    public Integer alertRelease(EgovMap egovMap);

    public MainbrdLstVO selectMainInfo(EgovMap map) throws Exception;

    public List<UserInfoVO> pluralOfficeList(EgovMap egovMap) throws Exception;

    public UserInfoVO loginCheck2(UserInfoVO userInfoVO);

    public UserInfoVO pluralLoginCheck(UserInfoVO userInfoVO);

    public String updateAccTerms(EgovMap egovMap) throws Exception;

    public int useLogSaveLogout(EgovMap map) throws Exception;

}
