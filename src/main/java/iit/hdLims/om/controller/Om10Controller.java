package iit.hdLims.om.controller;

import egovframework.rte.psl.dataaccess.util.EgovMap;
import iit.hdLims.cm.vo.CodeVO;
import iit.hdLims.om.service.Om10Service;
import iit.hdLims.om.vo.Om10VO;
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
public class Om10Controller {

    @Autowired
    private Om10Service service;

    /**
     * 분석일지 결재 화면 이동
     *
     * @return "/om/om1001M"
     * @throws Exception
     */
    @RequestMapping("om/om1001M.lims")
    public String om1001M(Model model, Om10VO om10VO) {
        model.addAttribute("om10VO", om10VO);
        return "/om/om1001M";
    }

    /**
     * 발주분류관리 팝업 화면 이동
     *
     * @return "/om/pop/om1001P"
     * @throws Exception
     */
    @RequestMapping("om/om1001P.lims")
    public String om1001P(Model model, Om10VO om10VO) {
        model.addAttribute("om10VO", om10VO);
        return "/om/pop/om1001P";
    }

    /**
     * 발주분류관리 팝업 조회
     *
     * @return List<Om10VO>
     * @throws Exception
     */
    @RequestMapping("om/selectOmMtlrClList.lims")
    @ResponseBody
    public List<Om10VO> selectOmMtlrClList(Model model, Om10VO om10VO) throws Exception {
        EgovMap map = CommonUtil.voToEgovMap(om10VO);
        return service.selectOmMtlrClList(map);
    }

    /**
     * 발주분류관리 팝업 grid 저장
     *
     * @return int
     * @throws Exception
     */
    @RequestMapping(value = "om/omMtlrClSave.lims", method = RequestMethod.POST)
    @ResponseBody
    public int omMtlrClSave(Model model, @RequestBody Om10VO om10VO) throws Exception {
        EgovMap map = CommonUtil.voToEgovMap(om10VO);
        return service.omMtlrClSave(map);
    }

    /**
     * 발주단품추가 팝업 화면 이동
     *
     * @return "/om/pop/om1002P"
     * @throws Exception
     */
    @RequestMapping("om/om1002P.lims")
    public String om1002P(Model model, Om10VO om10VO) {
        model.addAttribute("om10VO", om10VO);
        return "/om/pop/om1002P";
    }

    /**
     * 발주분류관리 콤보 조회
     *
     * @return List<CodeVO>
     * @throws Exception
     */
    @RequestMapping("om/selectOmMtlrClCombo.lims")
    @ResponseBody
    public List<CodeVO> selectOmMtlrClCombo(Model model, CodeVO codeVO) throws Exception {
        EgovMap map = CommonUtil.voToEgovMap(codeVO);
        return service.selectOmMtlrClCombo(map);
    }

    /**
     * 발주단품추가 팝업 HOMS 조회
     *
     * @return List<Om10VO>
     * @throws Exception
     */
    @RequestMapping(value = "om/selectHomsList.lims", method = RequestMethod.POST)
    @ResponseBody
    public List<Om10VO> selectHomsList(Model model, @RequestBody Om10VO om10VO) throws Exception {
        EgovMap map = CommonUtil.voToEgovMap(om10VO);
        return service.selectHomsList(map);
    }

    /**
     * 실험단품마스터 조회
     *
     * @return List<Om10VO>
     * @throws Exception
     */
    @RequestMapping("om/selectOmMtlrMstList.lims")
    @ResponseBody
    public List<Om10VO> selectOmMtlrMstList(Model model, Om10VO om10VO) throws Exception {
        EgovMap map = CommonUtil.voToEgovMap(om10VO);
        return service.selectOmMtlrMstList(map);
    }

    /**
     * 발주단품추가 팝업 grid 저장
     *
     * @return int
     * @throws Exception
     */
    @RequestMapping(value = "om/omMtlrMstSave.lims", method = RequestMethod.POST)
    @ResponseBody
    public int omMtlrMstSave(Model model, @RequestBody Om10VO om10VO) throws Exception {
        EgovMap map = CommonUtil.voToEgovMap(om10VO);
        return service.omMtlrMstSave(map);
    }
}