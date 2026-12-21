package iit.hdLims.om.controller;

import java.util.List;

import iit.hdLims.om.service.Om07Service;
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
public class Om07Controller {

	@Autowired
	private Om07Service om07Service;

	/**
	 * 입고관리 화면 이동
	 * @return "/om/om0701M"
	 * @exception Exception
	 */
    @RequestMapping("om/om0701M.lims")
    public String om0701M(Model model, Om07VO om07VO) throws Exception {
    	model.addAttribute("om07VO", om07VO);
        return "/om/om0701M";
    }
    /**
	 * 구매목록 승인
	 * @return List<Om07VO>
	 * @exception Exception
	 */
    @RequestMapping(value="om/selectOmMtlrIvtrList.lims", method=RequestMethod.POST)
    @ResponseBody
    public List<Om07VO> selectOmMtlrIvtrList(Model model, @RequestBody Om07VO om07VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(om07VO);
        return om07Service.selectOmMtlrIvtrList(map);
    }
    /**
	 * 발주목록 입고 처리
	 * @return int
	 * @exception Exception
	 */
    @RequestMapping(value="om/updateOmMtlrIvtrInLst.lims", method=RequestMethod.POST)
    @ResponseBody
    public int updateOmMtlrIvtrInLst(Model model, @RequestBody Om07VO om07VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(om07VO);
        return om07Service.updateOmMtlrIvtrInLst(map);
    }
}
