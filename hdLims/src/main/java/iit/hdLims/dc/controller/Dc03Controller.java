package iit.hdLims.dc.controller;

import iit.hdLims.dc.service.Dc03Service;
import iit.hdLims.dc.vo.Dc02VO;
import iit.hdLims.util.CommonUtil;

import org.apache.commons.jexl2.UnifiedJEXL.Exception;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Dc03Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Dc03Service dc03Service;

	/**
	 * 내부심사결재 화면 이동
	 * @return "/dc/dc0301M"
	 * @exception Exception
	 */
    @RequestMapping("dc/dc0301M.lims")
    public String dc0301M(Model model, Dc02VO dc02VO) throws Exception {
    	model.addAttribute("dc02VO", dc02VO);
        return "/dc/dc0301M";
    }
    /**
	 * 내부심사 기술책임자확인
	 * @return int
	 * @exception Exception
	 */
    @RequestMapping(value="dc/dc0301Mcnfm.lims", method=RequestMethod.POST)
    @ResponseBody
    public int dc0301Mcnfm(Model model, @RequestBody Dc02VO dc02VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(dc02VO);
        return dc03Service.dc0301Mcnfm(map);
    }
}
