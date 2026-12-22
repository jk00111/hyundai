package iit.hdLims.om.controller;

import egovframework.rte.psl.dataaccess.util.EgovMap;
import iit.hdLims.om.service.Om05Service;
import iit.hdLims.om.vo.Om05VO;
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
public class Om05Controller {

    @Autowired
    private Om05Service service;

    /**
     * 구매요청 화면 이동
     *
     * @return "/om/om0501M"
     * @throws Exception
     */
    @RequestMapping("om/om0501M.lims")
    public String om0501M(Model model, Om05VO vo) throws Exception {
        model.addAttribute("om05VO", vo);
        return "/om/om0501M";
    }

    /**
     * 구매상세정보목록
     *
     * @return List<Om05VO>
     * @throws Exception
     */
    @RequestMapping(value = "om/selectOmOrdrDetailLst.lims", method = RequestMethod.POST)
    @ResponseBody
    public List<Om05VO> selectOmOrdrDetailLst(Model model, @RequestBody Om05VO vo) throws Exception {
        EgovMap map = CommonUtil.voToEgovMap(vo);
        return service.selectOmOrdrDetailLst(map);
    }

    /**
     * 구매목록
     *
     * @return List<Om05VO>
     * @throws Exception
     */
    @RequestMapping(value = "om/selectOmOrdrReqDetailLst.lims", method = RequestMethod.POST)
    @ResponseBody
    public List<Om05VO> selectOmOrdrReqDetailLst(Model model, @RequestBody Om05VO vo) throws Exception {
        EgovMap map = CommonUtil.voToEgovMap(vo);
        return service.selectOmOrdrReqDetailLst(map);
    }

    /**
     * 구매목록 승인요청
     *
     * @return int
     * @throws Exception
     */
    @RequestMapping(value = "om/updateOmOrdrReqCnfm.lims", method = RequestMethod.POST)
    @ResponseBody
    public int updateOmOrdrReqCnfm(Model model, @RequestBody Om05VO vo) throws Exception {
        EgovMap map = CommonUtil.voToEgovMap(vo);
        return service.updateOmOrdrReqCnfm(map);
    }

    /**
     * OMS 전송
     *
     * @return int
     * @throws Exception
     */
    @RequestMapping(value = "om/updateOmOrdrOmsLink.lims", method = RequestMethod.POST)
    @ResponseBody
    public int updateOmOrdrOmsLink(Model model, @RequestBody Om05VO vo) throws Exception {
        EgovMap map = CommonUtil.voToEgovMap(vo);
        //  return om05Service.updateOmOrdrReqCnfm(map);
        return service.updateOmOrdrOmsLink(map);
    }
    /**
     * 구매목록 반려
     * @return int
     * @exception Exception
     */
    /*
    @RequestMapping(value="om/rejectOmOrdrReqCnfm.lims", method=RequestMethod.POST)
    @ResponseBody
    public int rejectOmOrdrReqCnfm(Model model, @RequestBody Om05VO om05VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(om05VO);
        return om05Service.rejectOmOrdrReqCnfm(map);
    }
    */
}
