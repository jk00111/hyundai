package iit.hdLims.om.controller;

import java.util.List;

import iit.hdLims.om.service.Om08Service;
import iit.hdLims.om.vo.Om07VO;
import iit.hdLims.util.CommonUtil;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Om08Controller {

	@Autowired
	private Om08Service om08Service;

	/**
	 * 사용관리 화면 이동
	 * @return "[/om/om0801M"
	 * @exception Exception
	 */
    @RequestMapping("om/om0801M.lims")
    public String om0801M(Model model, Om07VO om07VO) throws Exception {
    	model.addAttribute("om07VO", om07VO);
        return "/om/om0801M";
    }
    /**
	 * 발주목록 출고 목록 조회
	 * @return List<Om07VO>
	 * @exception Exception
	 */
    @RequestMapping(value="om/selectOmMtlrIvtrOutList.lims", method=RequestMethod.POST)
    @ResponseBody
    public List<EgovMap> selectOmMtlrIvtrOutList(Model model, @RequestBody Om07VO om07VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(om07VO);
        return om08Service.selectOmMtlrIvtrOutList(map);
    }
    /**
	 * 발주목록 출고 처리
	 * @return int
	 * @exception Exception
	 */
    @RequestMapping(value="om/updateOmMtlrIvtrOutLst.lims", method=RequestMethod.POST)
    @ResponseBody
    public int updateOmMtlrIvtrOutLst(Model model, @RequestBody Om07VO om07VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(om07VO);
        return om08Service.updateOmMtlrIvtrOutLst(map);
    }
}
