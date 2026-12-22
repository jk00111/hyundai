package iit.hdwp.mn.controller;

import com.google.gson.Gson;
import egovframework.rte.psl.dataaccess.util.EgovMap;
import iit.hdwp.cm.vo.MessageVO;
import iit.hdwp.mn.service.MnService;
import iit.hdwp.mn.vo.MainbrdLstVO;
import iit.hdwp.mn.vo.UserInfoVO;
import iit.hdwp.sm.vo.MenuVO;
import iit.hdwp.util.CommonUtil;
import iit.hdwp.util.JsonTextView;
import iit.hdwp.util.SessionCheck;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import sun.misc.BASE64Encoder;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.net.InetAddress;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * @author 김도영
 * @version 1.0
 * @Class Name : CmMenuController.java
 * @Description : CmMenu Controller class
 * @Modification Information
 * @see Copyright (C)  All right reserved.
 * @since 2016.02.15
 */

@Controller
public class MnController {
    @Autowired
    private MnService service;

    /**
     * 로그인 페이지 전환 처리
     *
     * @param
     * @return page
     * @throws Exception
     */
    @RequestMapping("/login.hdwp")
    public String login(UserInfoVO vo, Model model) {
        model.addAttribute("message", vo.getMessage());
        return "mn/login";
    }

    /**
     * 로그인 처리
     *
     * @param UserInfoVO, MessageVO
     * @return ModelAndView
     */
    @RequestMapping("/loginCheck.hdwp")
    public ModelAndView loginCheck(HttpServletRequest request,
                                   @ModelAttribute("userInfoVO") UserInfoVO userInfoVO,
                                   MessageVO messageVO,
                                   Model model) {
        BASE64Encoder encoder = new BASE64Encoder();
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate();
        }
        session = request.getSession(true);

        userInfoVO.setPassword(encoder.encode(userInfoVO.getPassword().getBytes())); // 비밀번호 Base64로 인코딩
        UserInfoVO vo = service.loginCheck(userInfoVO);

        if (vo != null && (vo.getMessage().equals("LOGIN_SUCESS"))) {
            session.setAttribute("session", vo);
            session.setMaxInactiveInterval(60 * 60 * 2); //세션시간 2시간
        }
        messageVO.setMessage(vo.getMessage());

        EgovMap resultData = CommonUtil.voToEgovMap(messageVO);
        resultData.put("userId", vo.getUserId());
        resultData.put("accTermsDate", vo.getAccTermsDate());

        model.addAttribute("resultData", resultData);

        return new ModelAndView(new JsonTextView());
    }

    /**
     * 시험의뢰 로그인
     *
     * @param UserInfoVO, MessageVO
     * @return ModelAndView
     */
    @RequestMapping("/loginCheck2.hdwp")
    public ModelAndView loginCheck2(HttpServletRequest request,
                                    @ModelAttribute("userInfoVO") UserInfoVO userInfoVO,
                                    MessageVO messageVO,
                                    Model model) {
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate();
        }
        session = request.getSession(true);
        UserInfoVO vo = service.loginCheck2(userInfoVO);
        if (vo != null && vo.getMessage().equals("LOGIN_SUCESS")) {
            session.setAttribute("session", vo);
            session.setMaxInactiveInterval(60 * 60); //세션시간 1시간
        }
        messageVO.setMessage(vo.getMessage());
        model.addAttribute("resultData", messageVO);
        return new ModelAndView(new JsonTextView());
    }

    /**
     * @return String
     * @Method grpWareLoginCheck
     * @Date 2016. 6. 7.
     * @Writter Administrator
     * @EditHistory
     * @Discript 그룹웨어 로그인 처리
     */
    //(h-art에서 바로 접속시에도 1회/3개월 비밀번호 변경)
    @RequestMapping("/grpWareLoginCheck.hdwp")
    public String grpWareLoginCheck(HttpServletRequest request,
                                    UserInfoVO userInfoVO,
                                    RedirectAttributes redirectAttributes) {
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate();
        }
        session = request.getSession(true);
        UserInfoVO vo = service.grpWareloginCheck(userInfoVO);
        if (vo != null && vo.getMessage().equals("LOGIN_SUCESS")) {
            session.setAttribute("session", vo);
            session.setMaxInactiveInterval(60 * 60); //세션시간 1시간
            return "redirect:/main.hdwp";
        }
        if (vo != null && vo.getMessage().equals("PASSWROD_CHANGE")) {
            session.setAttribute("session", vo);
            session.setMaxInactiveInterval(60 * 60); //세션시간 1시간
            redirectAttributes.addAttribute("userId", vo.getUserId());
            redirectAttributes.addAttribute("password", vo.getPassword());
            redirectAttributes.addAttribute("accTermsDate", vo.getAccTermsDate());
            redirectAttributes.addAttribute("message", "PASSWROD_CHANGE");
            return "redirect:/main.hdwp";
        }
        redirectAttributes.addAttribute("message", "noUser");
        return "redirect:/login.hdwp";
    }

    @RequestMapping("/hartLoginCheck.hdwp")
    public ModelAndView hartLoginCheck(UserInfoVO userInfoVO,
                                       MessageVO messageVO,
                                       Model model) {
        messageVO.setMessage(userInfoVO.getMessage());
        EgovMap resultData = CommonUtil.voToEgovMap(messageVO);
        resultData.put("userId", userInfoVO.getUserId());
        resultData.put("accTermsDate", userInfoVO.getAccTermsDate());
        resultData.put("password", userInfoVO.getPassword());
        model.addAttribute("resultData", resultData);
        return new ModelAndView(new JsonTextView());
    }

    /**
     * 겸직 로그인 처리
     *
     * @param UserInfoVO, MessageVO
     * @return ModelAndView
     */
    @RequestMapping("/pluralLoginCheck.hdwp")
    public ModelAndView pluralLoginCheck(HttpServletRequest request,
                                         @ModelAttribute("userInfoVO") UserInfoVO userInfoVO,
                                         MessageVO messageVO,
                                         Model model) {
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate();
        }
        session = request.getSession(true);
        UserInfoVO vo = service.pluralLoginCheck(userInfoVO);
        if (vo != null && vo.getMessage().equals("LOGIN_SUCESS")) {
            session.setAttribute("session", vo);
            session.setMaxInactiveInterval(60 * 60); //세션시간 1시간
        }
        messageVO.setMessage(vo.getMessage());
        model.addAttribute("resultData", messageVO);
        return new ModelAndView(new JsonTextView());
    }

    /**
     * 로그아웃 처리
     *
     * @param UserInfoVO
     * @return ModelAndView
     * @throws Exception
     */
    @RequestMapping("/logout.hdwp")
    public ModelAndView logout(HttpServletRequest request, Model model, UserInfoVO userInfoVO) throws Exception {
        UserInfoVO vo = SessionCheck.getSession(request);
        //로그저장
        EgovMap map = CommonUtil.voToEgovMap(vo);
        map.put("menuNm", "LOGOUT"); //로그아웃
        int rVal = service.useLogSaveLogout(map);
        userInfoVO.setUserIp(InetAddress.getLocalHost().getHostAddress());
        userInfoVO.setUserId(vo.getUserId());
        request.getSession().invalidate();
        model.addAttribute("resultData", "loginout");
        return new ModelAndView(new JsonTextView());
    }

    /**
     * 메인 페이지 전환 처리
     *
     * @param request
     * @return ModelAndView
     * @throws Exception
     */
    @RequestMapping("/main.hdwp")
    public String main(HttpServletRequest request, HttpServletResponse response, Model model, UserInfoVO vo) {
        String url = request.getRequestURL().toString();
        if (url.startsWith("https://") && (url.indexOf("localhost") < 0)) {
            url = url.replaceAll("https://", "http://");
            url = url.replaceAll(":443", "");
            try {
                response.sendRedirect(url);
            } catch (IOException e) {
                System.out.println(" error :" + e.getMessage());
            }
        }
        //수정시작(h-art에서 바로 접속시에도 1회/3개월 비밀번호 변경)
        try {
            UserInfoVO userInfoVO = SessionCheck.getSession(request);
            EgovMap map = CommonUtil.voToEgovMap(userInfoVO);
            map.put("sessionId", userInfoVO.getUserId());
            vo.setDeptCd(userInfoVO.getDeptCd());
            vo.setUserId(userInfoVO.getUserId());

            if (vo.getMessage() != null && vo.getMessage().equals("PASSWROD_CHANGE")) {
                model.addAttribute("message", vo.getMessage());
                model.addAttribute("userId", vo.getUserId());
                model.addAttribute("password", vo.getPassword());
                model.addAttribute("updateId", vo.getUserId());
                model.addAttribute("userVO", userInfoVO);
                return "mn/login";
            }
            model.addAttribute("userVO", userInfoVO);
            model.addAttribute("mainInfoVO", service.selectMainInfo(map));
        } catch (Exception e) {
            e.printStackTrace();
        }
        return "mn/mainFrame";
    }

    @RequestMapping("/mainPage.hdwp")
    public String mainPage() {
        return "mn/main";
    }

    @RequestMapping("/subPage.hdwp")
    public String subPage() {
        return "mn/sub";
    }

    /**
     * 탑 메뉴목록 조회 처리
     *
     * @param UserInfoVO
     * @return ModelAndView
     * @throws Exception
     * @retrun List<Map < String, Object>>
     */
    @RequestMapping("/selectTopMenuList.hdwp")
    @ResponseBody
    public List<Map<String, Object>> selectTopMenuList(HttpServletRequest request) throws Exception {
        UserInfoVO userInfoVO = SessionCheck.getSession(request);
        EgovMap egovMap = CommonUtil.voToEgovMap(userInfoVO);
        List<Map<String, Object>> list = service.selectTopMenuList(egovMap);
        list = CommonUtil.convertorTreeMap(list, " ", "menuCd", "upperMenuCd", "menuNm", "dispOrder");
        return list;
    }

    /**
     * 레프트 메뉴목록 조회 처리
     *
     * @param UserInfoVO
     * @return ModelAndView
     * @throws Exception
     * @retrun List<Map < String, Object>>
     */
    @RequestMapping("/selectLeftMenuList.hdwp")
    @ResponseBody
    public List<Map<String, Object>> selectLeftMenuList(MenuVO menuVO) throws Exception {
        EgovMap egovMap = CommonUtil.voToEgovMap(menuVO);
        List<Map<String, Object>> list = service.selectLeftMenuList(egovMap);
        String rootKey = (String) list.get(0).get("rootKey");
        list = CommonUtil.convertorTreeMap(list, rootKey, "menuCd", "upperMenuCd", "menuNm", "dispOrder");
        return list;
    }

    /**
     * 레프트 메뉴목록 조회 처리(결재)
     *
     * @param UserInfoVO
     * @return ModelAndView
     * @throws Exception
     * @retrun List<Map < String, Object>>
     */
    @RequestMapping("/selectListApprLeftMenu.hdwp")
    @ResponseBody
    public List<Map<String, Object>> selectListApprLeftMenu(HttpServletRequest request, MenuVO menuVO) throws Exception {
        EgovMap egovMap = CommonUtil.voToEgovMap(menuVO);
        UserInfoVO userInfoVO = SessionCheck.getSession(request);
        egovMap.put("userId", userInfoVO.getUserId());
        List<Map<String, Object>> list = service.selectListApprLeftMenu(egovMap);
        String rootKey = (String) list.get(0).get("rootKey");
        list = CommonUtil.convertorTreeMap(list, rootKey, "menuCd", "upperMenuCd", "menuNm", "dispOrder");
        return list;
    }

    /**
     * 팝업메인 페이지 전환 처리
     *
     * @param
     * @return ModelAndView
     * @throws Exception
     */
    @RequestMapping("/popMain.hdwp")
    public String popMain() {
        return "mn/popMain";
    }

    /**
     * 파일관리 팝업 페이지
     *
     * @return String
     */
    @RequestMapping("/fileManagePop.hdwp")
    public String fileManagePop(@RequestParam HashMap<String, Object> param) {
        Gson gson = new Gson();
        ModelMap modelMap = new ModelMap();
        modelMap.addAttribute("param", gson.toJson(param));
        return "mn/pop/fileManagePop";
    }

    /**
     * 겸직 목록 조회
     *
     * @param UserInfoVO
     * @return List<UserInfoVO>
     * @throws Exception
     */
    @RequestMapping("/pluralOfficeList.hdwp")
    @ResponseBody
    public List<UserInfoVO> pluralOfficeList(HttpServletRequest request) throws Exception {
        UserInfoVO userInfoVO = SessionCheck.getSession(request);
        EgovMap egovMap = CommonUtil.voToEgovMap(userInfoVO);
        return service.pluralOfficeList(egovMap);
    }

    /**
     * 정보알람 조회
     *
     * @param UserInfoVO
     * @return List<MainbrdLstVO>
     * @throws Exception
     * @retrun List<MainbrdLstVO>
     */
    @RequestMapping("/selectListInfoAlert.hdwp")
    @ResponseBody
    public List<MainbrdLstVO> selectListInfoAlrt(HttpServletRequest request, MainbrdLstVO vo) throws Exception {
        UserInfoVO userInfoVO = SessionCheck.getSession(request);
        EgovMap egovMap = CommonUtil.voToEgovMap(vo);
        egovMap.put("userId", userInfoVO.getUserId());
        return service.selectListInfoAlert(egovMap);
    }

    /**
     * 기타알람 조회
     *
     * @param UserInfoVO
     * @return List<MainbrdLstVO>
     * @throws Exception
     * @retrun List<MainbrdLstVO>
     */
    @RequestMapping("/selectListEtcAlert.hdwp")
    @ResponseBody
    public List<MainbrdLstVO> selectListEtcAlert(HttpServletRequest request, MainbrdLstVO vo) throws Exception {
        UserInfoVO userInfoVO = SessionCheck.getSession(request);
        EgovMap egovMap = CommonUtil.voToEgovMap(vo);
        egovMap.put("userId", userInfoVO.getUserId());
        return service.selectListEtcAlert(egovMap);
    }

    @RequestMapping("/selectSaniGradeExpDtAlert.hdwp")
    @ResponseBody
    public List<MainbrdLstVO> selectSaniGradeExpDtAlert(HttpServletRequest request, MainbrdLstVO vo) throws Exception {
        UserInfoVO userInfoVO = SessionCheck.getSession(request);
        EgovMap egovMap = CommonUtil.voToEgovMap(vo);
        egovMap.put("userId", userInfoVO.getUserId());
        egovMap.put("brofc", userInfoVO.getBrofc());
        return service.selectSaniGradeExpDtAlert(egovMap);
    }

    /**
     * 정보/기타 알람 헤제 사용안함
     */
    @RequestMapping(value = "/alertRelease.hdwp", method = RequestMethod.POST)
    @ResponseBody
    public Integer alertRelease(HttpServletRequest request, @RequestBody MainbrdLstVO vo) {
        UserInfoVO userInfoVO = SessionCheck.getSession(request);
        EgovMap egovMap = CommonUtil.voToEgovMap(vo);
        egovMap.put("userId", userInfoVO.getUserId());
        return service.alertRelease(egovMap);
    }

    /**
     * 정보/기타 알람 헤제 신규 신상훈 수정
     */
    @RequestMapping(value = "/alertRelease1.hdwp", method = RequestMethod.POST)
    @ResponseBody
    public Integer alertRelease1(HttpServletRequest request, MainbrdLstVO vo) {
        String alerCl = request.getParameter("alerCl");
        UserInfoVO userInfoVO = SessionCheck.getSession(request);
        EgovMap egovMap = CommonUtil.voToEgovMap(vo);
        egovMap.put("userId", userInfoVO.getUserId());
        egovMap.put("alerCl", alerCl);
        return service.alertRelease(egovMap);
    }

    /**
     * @return String
     * @Method accTermsPop
     * @Date 2016. 6. 28.
     * @EditHistory
     * @Discript 이용약관확인(비밀번호변경) 팝업
     */
    @RequestMapping("/accTermsPop.hdwp")
    public String accTermsPop(Model model, @ModelAttribute("userInfoVO") UserInfoVO userInfoVO) {
        model.addAttribute("userId", userInfoVO.getUserId());
        return "mn/pop/accTermsPop";
    }

    /**
     * @return String
     * @Method pwChgPop
     * @Date 2016. 7. 5.
     * @EditHistory
     * @Discript 비밀번호 변경
     */
    @RequestMapping("/pwChgPop.hdwp")
    public String pwChgPop(Model model, @ModelAttribute("userInfoVO") UserInfoVO userInfoVO) {
        model.addAttribute("userId", userInfoVO.getUserId());
        return "mn/pop/pwChgPop";
    }

    /**
     * @return String
     * @Method updateAccTerms
     * @Date 2016. 6. 28.
     * @EditHistory
     * @Discript 이용약관/비밀번호 변경
     */
    @RequestMapping(value = "/updateAccTerms.hdwp", method = RequestMethod.POST)
    @ResponseBody
    public String updateAccTerms(@RequestBody EgovMap egovMap) throws Exception {
        BASE64Encoder encoder = new BASE64Encoder();
        String configPassword = (String) egovMap.get("configPassword");
        String newPassword = (String) egovMap.get("newPassword");
        egovMap.put("configPassword", encoder.encode(configPassword.getBytes()));
        egovMap.put("newPassword", encoder.encode(newPassword.getBytes()));
        return service.updateAccTerms(egovMap);
    }
}
