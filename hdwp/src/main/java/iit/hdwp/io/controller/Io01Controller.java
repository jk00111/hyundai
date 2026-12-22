package iit.hdwp.io.controller;

import egovframework.rte.psl.dataaccess.util.EgovMap;
import iit.hdwp.cm.service.Cm07Service;
import iit.hdwp.io.service.Io01Service;
import iit.hdwp.io.vo.TkawyVO;
import iit.hdwp.mn.vo.UserInfoVO;
import iit.hdwp.util.CommonUtil;
import iit.hdwp.util.SessionCheck;
import org.apache.logging.log4j.util.Strings;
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
public class Io01Controller {
    @Autowired
    private Io01Service service;

    @Autowired
    private Cm07Service cm07Service;

    /**
     * 수검현황 페이지 이동
     *
     * @return "/io/io0101M"
     */
    @RequestMapping(value = "io/io0101M.hdwp")
    public String io0101M() {
        return "/io/io0101M";
    }

    /**
     * 수검내용 등록 페이지 이동
     *
     * @return "/io/io0101I"
     * @throws Exception
     */
    @RequestMapping(value = "io/io0101I.hdwp")
    public String io0101I(HttpServletRequest request, Model model, TkawyVO tkawyVO) throws Exception {
        boolean auth = false;
        Integer tkawyIdx = null;
        if (tkawyVO.getTkawyIdx() == null) {
            auth = true;
        } else {
            UserInfoVO UserInfoVO = SessionCheck.getSession(request);
            if (tkawyVO.getCreateId().equals(UserInfoVO.getUserId())
                    || UserInfoVO.getLabSeYn().equals("Y")) {
                auth = true;
            }
            tkawyIdx = tkawyVO.getTkawyIdx();

            //알람해제
            if (Strings.isNotEmpty(tkawyVO.getAlertId())) {
                EgovMap egovMap = CommonUtil.voToEgovMap(tkawyVO);
                egovMap.put("userId", UserInfoVO.getUserId());
                cm07Service.alertInfoConfmDtUpdate(egovMap);
            }

        }
        model.addAttribute("auth", auth);
        model.addAttribute("viewMode", tkawyVO.getViewMode());
        model.addAttribute("tkawyIdx", tkawyIdx);
        return "/io/io0101I";
    }

    /**
     * 대외기간집계
     *
     * @return "/io/io0101T"
     */
    @RequestMapping(value = "io/io0101T.hdwp")
    public String io0101T() {
        return "/io/io0101T";
    }

    /**
     * 수검내용 조회
     *
     * @param TkawyVO
     * @return TkawyVO
     * @throws Exception
     */
    @RequestMapping(value = "io/selectkawy.hdwp")
    @ResponseBody
    public TkawyVO selectkawy(TkawyVO tkawyVO) throws Exception {
        EgovMap egovMap = CommonUtil.voToEgovMap(tkawyVO);
        return service.selectkawy(egovMap);
    }

    /**
     * 수검내용 목록 조회
     *
     * @param tkawyVO
     * @return List<TkawyVO>
     * @throws Exception
     */
    @RequestMapping(value = "io/selectListkawy.hdwp", method = RequestMethod.POST)
    @ResponseBody
    public List<TkawyVO> selectListkawy(@RequestBody TkawyVO tkawyVO) throws Exception {
        EgovMap egovMap = CommonUtil.voToEgovMap(tkawyVO);
        return service.selectListkawy(egovMap);
    }

    /**
     * 수검내용 집계
     *
     * @param tkawyVO
     * @return List<TkawyVO>
     * @throws Exception
     */
    @RequestMapping("io/tkawyCount.hdwp")
    @ResponseBody
    public List<TkawyVO> tkawyCount(TkawyVO tkawyVO) throws Exception {
        EgovMap egovMap = CommonUtil.voToEgovMap(tkawyVO);
        return service.tkawyCount(egovMap);
    }

    /**
     * 수검내용 저장
     *
     * @return Integer
     * @throws Exception
     */
    @RequestMapping(value = "io/saveTkawy.hdwp", method = RequestMethod.POST)
    @ResponseBody
    public TkawyVO saveTkawy(HttpServletRequest request, @RequestBody TkawyVO tkawyVO) throws Exception {
        EgovMap egovMap = CommonUtil.voToEgovMap(tkawyVO);
        UserInfoVO session = SessionCheck.getSession(request);
        egovMap.put("userId", session.getUserId());
        return service.saveTkawy(egovMap);
    }

    /**
     * 수검내용 삭제
     *
     * @return Integer
     * @throws Exception
     */
    @RequestMapping(value = "io/deleteTkawy.hdwp", method = RequestMethod.POST)
    @ResponseBody
    public int deleteTkawy(@RequestBody TkawyVO tkawyVO) throws Exception {
        EgovMap egovMap = CommonUtil.voToEgovMap(tkawyVO);
        return service.deleteTkawy(egovMap);
    }

    @RequestMapping(value = "io/io0101p.hdwp")
    public String popPrint(Model model, TkawyVO tkawyVO) throws Exception {
        model.addAttribute("tkawyVO", tkawyVO);
        return "io/io0101p";
    }
}
