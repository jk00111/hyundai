package iit.hdLims.rs.controller;

import iit.hdLims.rs.service.Rs09Service;
import iit.hdLims.rs.vo.Rs10VO;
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
public class Rs09Controller {
	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Rs09Service rs09Service;

	/**
	 * 표준품 중간점검 결재 화면 이동
	 * @return "/rs/rs0901M"
	 * @exception Exception
	 */
    @RequestMapping("rs/rs0901M.lims")
    public String rs0901M(Model model, Rs10VO rs10VO) throws Exception {
    	model.addAttribute("rs10VO", rs10VO);
        return "/rs/rs0901M";
    }
    /**
	 * 중간점검 승인
	 * @return int
	 * @exception Exception
	 */
    @RequestMapping(value="rs/confirmCmplRsRfsdChck.lims", method=RequestMethod.POST)
    @ResponseBody
    public int confirmCmplRsRfsdChck(Model model, @RequestBody Rs10VO rs10VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(rs10VO);
        return rs09Service.confirmCmplRsRfsdChck(map);
    }
}
