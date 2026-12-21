package iit.hdLims.om.controller;

import iit.hdLims.om.service.Om04Service;
import iit.hdLims.om.vo.Om05VO;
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
public class Om04Controller {

	@Autowired
	private Om04Service om04Service;

	/**
	 * 구매요청 확인 이동
	 * @return "/om/om0401M"
	 * @exception Exception
	 */
    @RequestMapping("om/om0401M.lims")
    public String om0401M(Model model, Om05VO om05VO) throws Exception {
    	model.addAttribute("om05VO", om05VO);
        return "/om/om0401M";
    }
    /**
	 * 구매목록 승인
	 * @return int
	 * @exception Exception
	 */
    @RequestMapping(value="om/updateOmOrdrReqCnfmDt.lims", method=RequestMethod.POST)
    @ResponseBody
    public int updateOmOrdrReqCnfmDt(Model model, @RequestBody Om05VO om05VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(om05VO);
        return om04Service.updateOmOrdrReqCnfmDt(map);
    }
    /**
	 * 기책 반려
	 * @return int
	 * @exception Exception
	 */
    @RequestMapping(value="om/rejectOmOrdrReqCnfm.lims", method=RequestMethod.POST)
    @ResponseBody
    public int rejectOmOrdrReqCnfm(Model model, @RequestBody Om05VO om05VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(om05VO);
        return om04Service.rejectOmOrdrReqCnfm(map);
    }
}
