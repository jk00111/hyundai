package iit.hdLims.om.controller;

import egovframework.rte.psl.dataaccess.util.EgovMap;
import iit.hdLims.om.service.Om01Service;
import iit.hdLims.om.vo.Om01VO;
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
public class Om01Controller {
    @Autowired
    private Om01Service service;

    /**
     * 시약/소모품 조회 화면이동
     *
     * @return "[/om/om0101M"
     */
    @RequestMapping("om/om0101M.lims")
    public String om0101M(Model model, Om01VO vo) {
        model.addAttribute("om01VO", vo);
        return "/om/om0101M";
    }

    /**
     * 시약/소모품 조회
     *
     * @return List<Om07VO>
     * @throws Exception
     */
    @RequestMapping(value = "om/selectOm0101MList.lims", method = RequestMethod.POST)
    @ResponseBody
    public List<Om01VO> selectOm0101MList(@RequestBody Om01VO vo) throws Exception {
        EgovMap map = CommonUtil.voToEgovMap(vo);
        return service.selectOm0101MList(map);
    }

    /**
     * MSDS 조회 화면이동
     *
     * @return "/om/om0101D"
     */
    @RequestMapping("om/om0101D.lims")
    public String om0101D(Model model, Om01VO vo) {
        model.addAttribute("om01VO", vo);
        return "/om/om0101D";
    }

    /**
     * 입고/사용이력 조회 화면이동
     *
     * @return "/om/om0102D"
     */
    @RequestMapping("om/om0102D.lims")
    public String om0102D(Model model, Om01VO om01VO) {
        model.addAttribute("om01VO", om01VO);
        return "/om/om0102D";
    }

    /**
     * 입고/사용이력 조회
     *
     * @return List<Om01VO>
     * @throws Exception
     */
    @RequestMapping(value = "om/selectOm0102DList.lims", method = RequestMethod.POST)
    @ResponseBody
    public List<Om10VO> selectOm0102DList(@RequestBody Om01VO vo) throws Exception {
        EgovMap map = CommonUtil.voToEgovMap(vo);
        return service.selectOm0102DList(map);
    }

    /**
     * MSDS 조회
     *
     * @return EgovMap
     * @throws Exception
     */
    @RequestMapping(value = "om/selectOm0101D.lims", method = RequestMethod.POST)
    @ResponseBody
    public EgovMap selectOm0101D(@RequestBody Om01VO vo) throws Exception {
        EgovMap map = CommonUtil.voToEgovMap(vo);
        return service.selectOm0101D(map);
    }

    /**
     * MSDS 저장
     *
     * @return int
     * @throws Exception
     */
    @RequestMapping(value = "om/saveOm0101D.lims", method = RequestMethod.POST)
    @ResponseBody
    public int saveOm0101D(@RequestBody Om01VO vo) throws Exception {
        EgovMap map = CommonUtil.voToEgovMap(vo);
        return service.saveOm0101D(map);
    }

    /**
     * 입고/사용이력 수정
     *
     * @return int
     * @throws Exception
     */
    @RequestMapping(value = "om/updateOm0102Dlst.lims", method = RequestMethod.POST)
    @ResponseBody
    public int updateOm0102Dlst(@RequestBody Om01VO vo) throws Exception {
        EgovMap map = CommonUtil.voToEgovMap(vo);
        return service.updateOm0102Dlst(map);
    }
}
