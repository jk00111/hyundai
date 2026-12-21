package iit.hdLims.ad.controller;

import egovframework.rte.psl.dataaccess.util.EgovMap;
import iit.hdLims.ad.service.Ad06Service;
import iit.hdLims.ad.vo.Ad01VO;
import iit.hdLims.ad.vo.Ad06VO;
import iit.hdLims.ar.vo.ArReqVO;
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
public class Ad06Controller {
    @Autowired
    private Ad06Service service;

    /**
     * 분석일지 결재 화면 이동
     *
     * @return "/ad/ad0601M"
     */
    @RequestMapping("ad/ad0601M.lims")
    public String ad0601M(Model model, Ad01VO ad01VO) throws Exception {
        model.addAttribute("ad01VO", ad01VO);
        return "/ad/ad0601M";
    }

    @RequestMapping(value = "ad/selectRequestListByItemCd", method = RequestMethod.POST)
    @ResponseBody
    public List<ArReqVO> selectRequestListByItemCd(HttpServletRequest request, @RequestBody ArReqVO vo) throws Exception {
        EgovMap map = CommonUtil.voToEgovMap(vo);
        UserInfoVO session = SessionCheck.getSession(request);
        map.put("userId", session.getUserId());
        map.put("labDeptCd", session.getLabDeptCd());
        return service.selectRequestListByItemCd(map);
    }

    @RequestMapping("ad/findOwnTypeListByUser.lims")
    @ResponseBody
    public List<EgovMap> findOwnTypeListByUser(HttpServletRequest request, @RequestBody ArReqVO arReqVO) throws Exception {
        EgovMap map = CommonUtil.voToEgovMap(arReqVO);
        UserInfoVO session = SessionCheck.getSession(request);
        map.put("userId", session.getUserId());
        map.put("labDeptCd", session.getLabDeptCd());
        return service.findOwnTypeListByUser(map);
    }

    @RequestMapping("ad/selectListSmpInfoByReqNoList.lims")
    @ResponseBody
    public List<Ad06VO> selectListSmpInfoByReqNoList(HttpServletRequest request, @RequestBody Ad06VO arReqVO) throws Exception {
        EgovMap map = CommonUtil.voToEgovMap(arReqVO);
        UserInfoVO session = SessionCheck.getSession(request);
        map.put("userId", session.getUserId());
        map.put("labDeptCd", session.getLabDeptCd());
        return service.selectListSmpInfoByReqNoList(map);
    }

    @RequestMapping("ad/selectListSmpInfoByReqNoListWhenChangeDt.lims")
    @ResponseBody
    public List<Ad06VO> selectListSmpInfoByReqNoListWhenChangeDt(HttpServletRequest request, @RequestBody Ad06VO arReqVO) throws Exception {
        EgovMap map = CommonUtil.voToEgovMap(arReqVO);
        UserInfoVO session = SessionCheck.getSession(request);
        map.put("userId", session.getUserId());
        map.put("labDeptCd", session.getLabDeptCd());
        return service.selectListSmpInfoByReqNoListWhenChangeDt(map);
    }
}
