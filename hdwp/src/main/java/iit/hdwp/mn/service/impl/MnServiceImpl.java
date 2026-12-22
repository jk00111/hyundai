package iit.hdwp.mn.service.impl;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;
import iit.hdwp.in.dao.In01DAO;
import iit.hdwp.in.dao.In02DAO;
import iit.hdwp.in.dao.In05DAO;
import iit.hdwp.in.vo.In01VO;
import iit.hdwp.in.vo.In02VO;
import iit.hdwp.in.vo.In05VO;
import iit.hdwp.mn.dao.MnDAO;
import iit.hdwp.mn.service.MnService;
import iit.hdwp.mn.vo.MainbrdLstVO;
import iit.hdwp.mn.vo.UserInfoVO;
import iit.hdwp.qa.dao.Qa02DAO;
import iit.hdwp.qa.vo.AuintVO;
import iit.hdwp.sm.dao.Sm06DAO;
import iit.hdwp.util.CommonUtil;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.web.context.request.RequestContextHolder;
import org.springframework.web.context.request.ServletRequestAttributes;
import sun.misc.BASE64Encoder;

import javax.servlet.http.HttpServletRequest;
import java.text.SimpleDateFormat;
import java.util.*;

/**
 * @author 김도영
 * @version 1.0
 * @Class Name : MnServiceImpl.java
 * @Description : Main Business Implement class
 * @Modification Information
 * @see Copyright (C)  All right reserved.
 * @since 2016.02.15
 */

@Service
public class MnServiceImpl extends EgovAbstractServiceImpl implements MnService {
    @Autowired
    private MnDAO dao;

    @Autowired
    private In02DAO in02dao;
    @Autowired
    private In01DAO in01dao;
    @Autowired
    private In05DAO in05dao;
    @Autowired
    private Qa02DAO qa02DAO;

    @Autowired
    private Sm06DAO sm06DAO;

    public UserInfoVO loginCheck(UserInfoVO userInfoVO) {

        try {
            Integer userIdCnt = dao.selectUserIdCheck(userInfoVO);

            if (userIdCnt > 0) {
                Integer userPwCnt = dao.selectUserPwCheck(userInfoVO);

                if (userPwCnt > 0) {
                    EgovMap map = CommonUtil.voToEgovMap(userInfoVO);
                    userInfoVO = (UserInfoVO) CommonUtil.mapToObject(dao.selectUserInfoCheck(map), UserInfoVO.class);

                    //비밀번호 == 아이디 확인 위한 엔코더
                    BASE64Encoder encoder = new BASE64Encoder();
                    String chckPassword = encoder.encode(userInfoVO.getUserId().getBytes());

                    if (userInfoVO.getUseYn().equals("N")) { // 사용여부확인
                        userInfoVO.setMessage("LOGIN_NOT_FLAG");
                    } else if ("Y".equals(userInfoVO.getEndUser()) && userInfoVO.getUseYn().equals("N")) {//퇴직여부확인, 사용여부/퇴직여부 중복시에도 접속 가능
                        userInfoVO.setMessage("LOGIN_NOT_IP");
                    } else if (userInfoVO.getPassword().equals(chckPassword) && (userInfoVO.getAccTermsDate() == null || userInfoVO.getAccTermsDate().equals("")) && !userInfoVO.getUserId().equals("interface")) {
                        userInfoVO.setMessage("PASSWROD_CHANGE");
                    } else {
                        //감식관 로그인 시간 체크
                        if (!fnLoginTimeCheck(userInfoVO.getSafetyYn()))
                            userInfoVO.setMessage("SAFETY_TIME_CHECK");
                            //userInfoVO.setMessage("LOGIN_SUCESS");
                        else {
                            userInfoVO.setMessage("LOGIN_SUCESS");

                            // 로그 기록 처리
                            HttpServletRequest req = ((ServletRequestAttributes) RequestContextHolder.currentRequestAttributes()).getRequest();
                            String ip = req.getHeader("X-FORWARDED-FOR");
                            if (ip == null) {
                                ip = req.getRemoteAddr();
                            }
                            userInfoVO.setUserIp(ip);
                            map.put("userIp", ip);
                            if (map.get("logMessage") != null && !map.get("logMessage").equals(""))
                                map.put("menuNm", map.get("logMessage")); //로그인 구분(PC, MOBILE)
                            else
                                map.put("menuNm", "LOGIN"); //로그인

                            sm06DAO.useLogSave(map);
                            //logDAO.insertLoginLog(userInfoVO);
                        }
                    }
                } else {
                    //패스워드 틀림..
                    userInfoVO.setMessage("LOGIN_NOT_PW");
                }
            } else {
                //등록된 아이디 없음.
                userInfoVO.setMessage("LOGIN_NOT_ID");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return userInfoVO;
    }

    public UserInfoVO loginCheck2(UserInfoVO userInfoVO) {
        try {
            Integer userNmCnt = dao.selectUserNmCheck(userInfoVO);
            if (userNmCnt > 0) {
                Integer userMobileCnt = dao.selectUserMobileCheck(userInfoVO);
                if (userMobileCnt > 0) {
                    EgovMap map = CommonUtil.voToEgovMap(userInfoVO);
                    userInfoVO = (UserInfoVO) CommonUtil.mapToObject(dao.selectUserMobileInfoCheck(map), UserInfoVO.class);
                    if (userInfoVO.getUseYn().equals("N")) {  // 사용여부확인
                        userInfoVO.setMessage("LOGIN_NOT_FLAG");
                    } else {
                        userInfoVO.setMessage("LOGIN_SUCESS");

                        // 로그 기록 처리
                        HttpServletRequest req = ((ServletRequestAttributes) RequestContextHolder.currentRequestAttributes()).getRequest();
                        String ip = req.getHeader("X-FORWARDED-FOR");
                        if (ip == null) {
                            ip = req.getRemoteAddr();
                        }
                        userInfoVO.setUserIp(ip);
                        map.put("userIp", ip);
                        map.put("userId", userInfoVO.getUserId());
                        if (map.get("logMessage") != null && !map.get("logMessage").equals(""))
                            map.put("menuNm", map.get("logMessage")); //로그인 구분(PC, MOBILE)
                        else
                            map.put("menuNm", "LOGIN"); //로그인

                        sm06DAO.useLogSave(map);
                    }
                } else {
                    userInfoVO.setMessage("LOGIN_NOT_MOBILE");
                }
            } else {
                //등록된 이름 없음.
                userInfoVO.setMessage("LOGIN_NOT_NAME");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return userInfoVO;
    }

    @Override
    public List<Map<String, Object>> selectTopMenuList(EgovMap map) throws Exception {
        return dao.topMenu(map);
    }

    @Override
    public List<Map<String, Object>> selectLeftMenuList(EgovMap egovMap) throws Exception {
        return dao.leftMenu(egovMap);
    }

    @Override
    public List<MainbrdLstVO> selectListInfoAlert(EgovMap map) throws Exception {
        return dao.selectListInfoAlert(map);
    }

    @Override
    public List<MainbrdLstVO> selectListEtcAlert(EgovMap map) throws Exception {
        return dao.selectListEtcAlert(map);
    }

    @Override
    public List<MainbrdLstVO> selectSaniGradeExpDtAlert(EgovMap map) {
        return dao.selectSaniGradeExpDtAlert(map);
    }

    @Override
    public List<Map<String, Object>> selectListApprLeftMenu(EgovMap egovMap) throws Exception {
        return dao.apprLeftMenu(egovMap);
    }

    @Override
    public Integer alertRelease(EgovMap egovMap) {
        Integer retVal = 0;
        try {
            dao.alertRelease(egovMap);
            retVal = 1;
        } catch (Exception e) {
            retVal = 2;
        }
        return retVal;
    }

    @Override
    public MainbrdLstVO selectMainInfo(EgovMap map) throws Exception {
        MainbrdLstVO vo = dao.getAlertCnt(map);

        map.put("mainInfo", "Y");
        map.put("pageSize", 6);
        vo.setLawordList(getLawordList(vo, map));
        vo.setIssueList(getIssueList(vo, map));
        vo.setImpisList(getImpisList(vo, map));
        vo.setAuintList(getAuintList(vo, map));
        //vo.setList(getMainBbsList(vo, map));

        return vo;
    }

    private boolean fnLoginTimeCheck(String safetyYn) throws Exception {
        if (safetyYn != null && safetyYn.equals("Y")) {
            //요일
            Calendar cal = Calendar.getInstance();
            int week = cal.get(Calendar.DAY_OF_WEEK);
            if (week == 1 || week == 7)
                return false;

            String sCurTirm = null;
            String sMinTime = "090000";
            String sMaxTime = "180000";
            sCurTirm = new SimpleDateFormat("HHmmss", Locale.KOREA).format(new Date());
            if (sCurTirm.compareTo(sMinTime) < 0 || sCurTirm.compareTo(sMaxTime) > 0)
                return false;
        }
        return true;
    }

    private List<MainbrdLstVO> getLawordList(MainbrdLstVO vo, EgovMap map) throws Exception {
        List<MainbrdLstVO> mainBbsList = new ArrayList<MainbrdLstVO>();
        List<In02VO> lawordList = in02dao.selectLawordList(map);  //법령정보
        int listSize = 0;
        if (lawordList.size() > 0) {
            listSize = lawordList.size();

            for (int i = 0; i < listSize; i++) {
                MainbrdLstVO mbl = new MainbrdLstVO();
                Map<String, Object> hashMap = (Map<String, Object>) lawordList.get(i);
                mbl.setLinkUrl("in/in0201i.hdwp?lawInfoIdx=" + hashMap.get("lawInfoIdx")
                        + "&createId=" + (String) hashMap.get("createId")
                        + "&viewMode=view");
                mbl.setTagNm((String) hashMap.get("tagNm"));
                mbl.setStrDt((String) hashMap.get("createDate"));
                String strSubject = (String) hashMap.get("subject");
                mbl.setSubject(strSubject);
                mbl.setNotiYn((String) hashMap.get("notiYn"));
                mbl.setCreateId((String) hashMap.get("createId"));
                mbl.setUserNm((String) hashMap.get("userNm"));
                mainBbsList.add(mbl);
            }
        }
        return mainBbsList;

    }

    private List<MainbrdLstVO> getIssueList(MainbrdLstVO vo, EgovMap map) throws Exception {
        List<MainbrdLstVO> mainBbsList = new ArrayList<MainbrdLstVO>();
        List<In01VO> issueList = in01dao.selectIssueList(map);  //위생이슈
        int listSize = 0;
        if (issueList.size() > 0) {
            listSize = issueList.size();
            for (int i = 0; i < listSize; i++) {
                MainbrdLstVO mbl = new MainbrdLstVO();
                Map<String, Object> hashMap = (Map<String, Object>) issueList.get(i);
                mbl.setLinkUrl("/in/in0101i.hdwp?sityIssueIdx=" + hashMap.get("sityIssueIdx")
                        + "&createId=" + (String) hashMap.get("createId")
                        + "&viewMode=view");
                mbl.setTagNm((String) hashMap.get("tagNm"));
                mbl.setStrDt((String) hashMap.get("createDate"));
                String strSubject = (String) hashMap.get("subject");
                mbl.setSubject(strSubject);
                mbl.setNotiYn((String) hashMap.get("notiYn"));
                mbl.setCreateId((String) hashMap.get("createId"));
                mbl.setUserNm((String) hashMap.get("userNm"));
                mainBbsList.add(mbl);
            }
        }
        return mainBbsList;

    }

    private List<MainbrdLstVO> getImpisList(MainbrdLstVO vo, EgovMap map) throws Exception {
        List<MainbrdLstVO> mainBbsList = new ArrayList<MainbrdLstVO>();
        List<In05VO> impisList = in05dao.selectImpisList(map);  //수입검사강화
        int listSize = 0;

        if (impisList.size() > 0) {
            listSize = impisList.size();
            for (int i = 0; i < listSize; i++) {
                MainbrdLstVO mbl = new MainbrdLstVO();
                Map<String, Object> hashMap = (Map<String, Object>) impisList.get(i);
                mbl.setLinkUrl("/in/in0501i.hdwp?impisIdx=" + hashMap.get("impisIdx")
                        + "&createId=" + (String) hashMap.get("createId")
                        + "&viewMode=view");
                mbl.setTagNm((String) hashMap.get("tagNm"));
                mbl.setStrDt((String) hashMap.get("createDate"));
                String strSubject = (String) hashMap.get("subject");
                mbl.setSubject(strSubject);
                mbl.setNotiYn((String) hashMap.get("notiYn"));
                mbl.setCreateId((String) hashMap.get("createId"));
                mbl.setUserNm((String) hashMap.get("userNm"));
                mainBbsList.add(mbl);
            }
        }
        return mainBbsList;
    }

    private List<MainbrdLstVO> getAuintList(MainbrdLstVO vo, EgovMap map) throws Exception {
        List<MainbrdLstVO> mainBbsList = new ArrayList<MainbrdLstVO>();

        int listSize = 0;
        List<AuintVO> auintList = qa02DAO.selectListAuint(map); //유권해석
        if (auintList.size() > 0) {
            listSize = auintList.size();
            for (int i = 0; i < listSize; i++) {
                MainbrdLstVO mbl = new MainbrdLstVO();
                Map<String, Object> hashMap = (Map<String, Object>) auintList.get(i);
                mbl.setLinkUrl("/qa/qa0201I.hdwp?auintIdx=" + hashMap.get("auintIdx")
                        + "&createId=" + (String) hashMap.get("createId")
                        + "&viewMode=view");
                mbl.setTagNm((String) hashMap.get("tagNm"));
                mbl.setStrDt((String) hashMap.get("createDate"));
                String strSubject = (String) hashMap.get("questSubject");
                mbl.setSubject(strSubject);
                //mbl.setSubject((String) hashMap.get("questSubject"));
                mbl.setNotiYn((String) hashMap.get("notiYn"));
                mbl.setUserNm((String) hashMap.get("userNm"));
                mainBbsList.add(mbl);
            }
        }
        return mainBbsList;
    }

    @Override
    public List<UserInfoVO> pluralOfficeList(EgovMap egovMap) throws Exception {
        return dao.pluralOfficeList(egovMap);
    }

    @Override
    public UserInfoVO pluralLoginCheck(UserInfoVO userInfoVO) {
        try {
            EgovMap map = CommonUtil.voToEgovMap(userInfoVO);
            userInfoVO = (UserInfoVO) CommonUtil.mapToObject(dao.selectUserInfoCheck2(map), UserInfoVO.class);

            if (userInfoVO.getUseYn().equals("N")) { // 사용여부확인
                userInfoVO.setMessage("LOGIN_NOT_FLAG");
            } else {

                userInfoVO.setMessage("LOGIN_SUCESS");

                // 로그 기록 처리
                HttpServletRequest req = ((ServletRequestAttributes) RequestContextHolder.currentRequestAttributes()).getRequest();
                String ip = req.getHeader("X-FORWARDED-FOR");
                if (ip == null) {
                    ip = req.getRemoteAddr();
                }
                userInfoVO.setUserIp(ip);
                //logDAO.insertLoginLog(userInfoVO);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return userInfoVO;
    }

    @Override
    public UserInfoVO grpWareloginCheck(UserInfoVO userInfoVO) {//(h-art에서 바로 접속시에도 1회/3개월 비밀번호 변경)
        try {
            Integer userIdCnt = dao.selectUserIdCheck(userInfoVO);

            if (userIdCnt > 0) {
                EgovMap map = CommonUtil.voToEgovMap(userInfoVO);
                userInfoVO = (UserInfoVO) CommonUtil.mapToObject(dao.selectGrpWareUserInfoCheck(map), UserInfoVO.class);
                if (userInfoVO.getAccTermsDate() == null || userInfoVO.getAccTermsDate().equals("")) {//H-art에서 바로 접속시 1회/3개월마다 비밀번호 변경
                    userInfoVO.setMessage("PASSWROD_CHANGE");
                } else {
                    userInfoVO.setMessage("LOGIN_SUCESS");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return userInfoVO;
    }

    @Override
    public String updateAccTerms(EgovMap egovMap) throws Exception {
        String result = null;

        String newPw = (String) egovMap.get("newPassword");
        Integer configPwCnt = dao.selectConfigPw(egovMap);
        if (configPwCnt == null || configPwCnt == 0) {
            result = "notMatchPw";
            return result;
        }
        dao.updateAccTerms(egovMap);
        result = "success";
        return result;
    }

    /*로그아웃로그*/
    @Override
    public int useLogSaveLogout(EgovMap map) throws Exception {
        map.put("menuNm", "LOGOUT"); //로그아웃
        return sm06DAO.useLogSave(map);
    }
}
