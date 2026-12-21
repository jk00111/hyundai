package iit.hdLims.om.controller;

import egovframework.rte.psl.dataaccess.util.EgovMap;
import iit.hdLims.om.service.Om03Service;
import iit.hdLims.om.vo.Om02VO;
import iit.hdLims.om.vo.Om03VO;
import iit.hdLims.util.CommonUtil;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import java.util.List;

@Controller
public class Om03Controller {

    @Autowired
    private Om03Service service;

    /**
     * 구매요청 화면 이동
     *
     * @return "/om/om0301M"
     * @throws Exception
     */
    @RequestMapping("om/om0301M.lims")
    public String om0301M(Model model, Om02VO om02VO) throws Exception {
        model.addAttribute("om02VO", om02VO);
        return "/om/om0301M";
    }

    /**
     * 개인시약마스터목록조회
     *
     * @return List<Om02VO>
     * @throws Exception
     */
    @RequestMapping(value = "om/selectMyOmMtlrMstLst.lims", method = RequestMethod.POST)
    @ResponseBody
    public List<Om02VO> selectMyOmMtlrMstLst(Model model, @RequestBody Om02VO om02VO) throws Exception {
        EgovMap map = CommonUtil.voToEgovMap(om02VO);
        return service.selectMyOmMtlrMstLst(map);
    }

    /**
     * 개인시약구매요청목록조회
     *
     * @return List<Om02VO>
     * @throws Exception
     */
    @RequestMapping(value = "om/selectOmOrdrReqLst.lims", method = RequestMethod.POST)
    @ResponseBody
    public List<Om02VO> selectOmOrdrReqLst(Model model, @RequestBody Om02VO om02VO) throws Exception {
        EgovMap map = CommonUtil.voToEgovMap(om02VO);
        return service.selectOmOrdrReqLst(map);
    }

    /**
     * 발주요청
     *
     * @return int
     * @throws Exception
     */
    @RequestMapping(value = "om/omOrdrReqSave", method = RequestMethod.POST)
    @ResponseBody
    public int omOrdrReqSave(Model model, @RequestBody Om03VO om03VO) throws Exception {
        EgovMap map = CommonUtil.voToEgovMap(om03VO);
        return service.omOrdrReqSave(map);
    }
}
