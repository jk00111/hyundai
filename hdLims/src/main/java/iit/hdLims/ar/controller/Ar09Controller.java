package iit.hdLims.ar.controller;

import egovframework.rte.psl.dataaccess.util.EgovMap;
import iit.hdLims.ar.service.Ar09Service;
import iit.hdLims.ar.vo.ArItmVO;
import iit.hdLims.ar.vo.ArReqVO;
import iit.hdLims.ar.vo.ArSmpVO;
import iit.hdLims.mn.vo.UserInfoVO;
import iit.hdLims.util.CommonUtil;
import iit.hdLims.util.SessionCheck;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import javax.servlet.http.HttpServletRequest;
import java.util.List;

@Controller
public class Ar09Controller {
    @Autowired
    private Ar09Service service;

    /**
     * @return String
     * @Method ar0701P
     * @Date 2016. 5. 11.
     * @Writter Administrator
     * @EditHistory
     * @Discript 2/3군법결과입력팝업
     */
    @RequestMapping(value = "ar/ar0901P.lims")
    public String ar0901P(HttpServletRequest request, Model model, ArItmVO arItmVO) throws Exception {
        model.addAttribute("arItmVO", arItmVO);
        return "/ar/pop/ar0901P";
    }

    /**
     * @return String
     * @Method ar0902P
     * @Date 2016. 5. 18.
     * @Writter Administrator
     * @EditHistory
     * @Discript 결과입력 반려
     */
    @RequestMapping(value = "ar/ar0902P.lims")
    public String ar0902P(HttpServletRequest request, Model model, ArItmVO arItmVO) throws Exception {
        UserInfoVO session = SessionCheck.getSession(request);
        model.addAttribute("arItmVO", arItmVO);
        model.addAttribute("userId", session.getUserId());
        model.addAttribute("userNm", session.getUserNm());
        model.addAttribute("labDeptCd", session.getLabDeptCd());
        return "/ar/pop/ar0902P";
    }

    /**
     * @return String
     * @Method ar0901M
     * @Date 2016. 5. 10.
     * @Writter Administrator
     * @EditHistory
     * @Discript 시료별 결과입력
     */
    @RequestMapping("/ar/ar0901M.lims")
    public String ar0901M(HttpServletRequest request, Model model, ArReqVO arReqVO) throws Exception {
        return "ar/ar0901M";
    }

    /**
     * @return List<ArReqVO>
     * @Method selectListReq
     * @Date 2016. 5. 10.
     * @Writter Administrator
     * @EditHistory
     * @Discript 결과입력 의뢰목록 조회
     */
    @RequestMapping(value = "ar09/selectListInputReq.lims", method = RequestMethod.POST)
    @ResponseBody
    public List<ArReqVO> selectListReq(HttpServletRequest request, @RequestBody ArReqVO arReqVO) throws Exception {
        EgovMap egovMap = CommonUtil.voToEgovMap(arReqVO);
        UserInfoVO session = SessionCheck.getSession(request);
        egovMap.put("userId", session.getUserId());
        egovMap.put("labDeptCd", session.getLabDeptCd());
        return service.selectListInputReq(egovMap);
    }

    /**
     * @return List<ArSmpVO>
     * @Method selectListInputSmp
     * @Date 2016. 5. 10.
     * @Writter Administrator
     * @EditHistory
     * @Discript 결과입력 시료 목록 조회
     */
    @RequestMapping(value = "ar09/selectListInputSmp.lims", method = RequestMethod.POST)
    @ResponseBody
    public List<ArSmpVO> selectListInputSmp(HttpServletRequest request, @RequestBody ArReqVO arReqVO) throws Exception {
        UserInfoVO session = SessionCheck.getSession(request);
        EgovMap egovMap = CommonUtil.voToEgovMap(arReqVO);
        egovMap.put("labDeptCd", session.getLabDeptCd());
        egovMap.put("userId", session.getUserId());
        return service.selectListInputSmp(egovMap);
    }

    /**
     * @return List<ArItmVO>
     * @Method selectListInputItm
     * @Date 2016. 5. 10.
     * @Writter Administrator
     * @EditHistory
     * @Discript 결과입력 시험항목 조회
     */
    @RequestMapping(value = "ar09/selectListInputItm.lims", method = RequestMethod.POST)
    @ResponseBody
    public List<ArItmVO> selectListInputItm(HttpServletRequest request, @RequestBody ArItmVO arItmVO) throws Exception {
        UserInfoVO session = SessionCheck.getSession(request);
        EgovMap egovMap = CommonUtil.voToEgovMap(arItmVO);
        egovMap.put("labDeptCd", session.getLabDeptCd());
        egovMap.put("userId", session.getUserId());
        return service.selectListInputItm(egovMap);
    }


    /**
     * @return List<ArItmVO>
     * @Method selectListItmReptit
     * @Date 2016. 5. 11.
     * @Writter Administrator
     * @EditHistory
     * @Discript 2/3군법 반복실험결과목록 조회
     */
    @RequestMapping(value = "/ar09/selectListItmReptit.lims", method = RequestMethod.POST)
    @ResponseBody
    public List<ArItmVO> selectListItmReptit(HttpServletRequest request, ArItmVO arItmVO) throws Exception {
        UserInfoVO session = SessionCheck.getSession(request);
        EgovMap egovMap = CommonUtil.voToEgovMap(arItmVO);
        egovMap.put("labDeptCd", session.getLabDeptCd());
        return service.selectListItmReptit(egovMap);
    }

    /**
     * @return ArReqVO
     * @Method updateRstInt
     * @Date 2016. 5. 12.
     * @Writter Administrator
     * @EditHistory
     * @Discript 결과입력저장
     */
    @RequestMapping(value = "/ar09/updateRstInt.lims", method = RequestMethod.POST)
    @ResponseBody
    public ArReqVO saveResultInputItm(HttpServletRequest request, @RequestBody ArReqVO arReqVO) throws Exception {
        UserInfoVO session = SessionCheck.getSession(request);
        arReqVO.setChngId(session.getUserId());
        return service.updateRstInt(arReqVO);
    }

    /**
     * @return ArReqVO
     * @Method updateRstIntCheck
     * @Date 2016. 5. 18.
     * @Writter Administrator
     * @EditHistory
     * @Discript 결과입력확인(의뢰단위)
     */
    @RequestMapping(value = "/ar09/updateRstIntCheck.lims", method = RequestMethod.POST)
    @ResponseBody
    public ArReqVO updateRstIntCheck(HttpServletRequest request, @RequestBody ArReqVO arReqVO) throws Exception {
        UserInfoVO session = SessionCheck.getSession(request);
        arReqVO.setChngId(session.getUserId());
        return service.updateRstIntCheck(arReqVO);
    }

    /**
     * @return ArReqVO
     * @Method saveResultInputItm
     * @Date 2016. 5. 16.
     * @Writter Administrator
     * @EditHistory
     * @Discript 반복실험결과입력 저장
     */
    @RequestMapping(value = "/ar09/insertItmReptit.lims", method = RequestMethod.POST)
    @ResponseBody
    public ArItmVO insertItmReptit(HttpServletRequest request, @RequestBody ArItmVO arItmVO) throws Exception {
        UserInfoVO session = SessionCheck.getSession(request);
        arItmVO.setChngId(session.getUserId());
        return service.insertItmReptit(arItmVO);
    }

    /**
     * @return List<ArItmVO>
     * @Method selectListRstIntStats
     * @Date 2016. 5. 18.
     * @Writter Administrator
     * @EditHistory
     * @Discript 결과입력 담당자별 진행상황
     */
    @RequestMapping(value = "/ar09/selectListRstIntStats.lims", method = RequestMethod.POST)
    @ResponseBody
    public List<ArItmVO> selectListRstIntStats(HttpServletRequest request, ArItmVO arItmVO) throws Exception {
        EgovMap egovMap = CommonUtil.voToEgovMap(arItmVO);
        return service.selectListRstIntStats(egovMap);
    }

    /**
     * @return ArItmVO
     * @Method rstIntReJect
     * @Date 2016. 5. 18.
     * @Writter Administrator
     * @EditHistory
     * @Discript 결과입력 반려
     */
    @RequestMapping(value = "/ar09/rstIntReJect.lims", method = RequestMethod.POST)
    @ResponseBody
    public ArItmVO rstIntReJect(HttpServletRequest request, @RequestBody ArItmVO arItmVO) throws Exception {
        UserInfoVO session = SessionCheck.getSession(request);
        arItmVO.setChngId(session.getUserId());
        return service.rstIntReJect(arItmVO);
    }

    // 시험 항목 결과값 서술형 입력 팝업
    @RequestMapping(value = "ar09/ar0903P.lims", method = RequestMethod.GET)
    public String resultAsDescriptionPopUp(Model model, ArItmVO vo) {
        model.addAttribute("vo", vo);
        return "/ar/pop/ar0903P";
    }
}
