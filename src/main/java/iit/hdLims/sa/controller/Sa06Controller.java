package iit.hdLims.sa.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import iit.hdLims.sa.service.Sa06Service;
import iit.hdLims.sa.vo.Sa01VO;
import iit.hdLims.util.CommonUtil;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Sa06Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Sa06Service sa06Service;

	@RequestMapping(value="sa/sa0601T.lims")
    public String sa0601T() throws Exception {
        return "/sa/sa0601T";
    }

	/**
	 * 집계1
	 */
	@RequestMapping("sa/jumHotissueCount.lims")
  	@ResponseBody
  	public List<Sa01VO> jumHotissueCount(HttpServletRequest request, Sa01VO sa01VO) throws Exception {
  		EgovMap egovMap = CommonUtil.voToEgovMap(sa01VO);
  		return sa06Service.jumHotissueCount(egovMap);
  	}
	/**
	 * 집계2
	 */
	@RequestMapping("sa/jumHotissueCount2.lims")
	@ResponseBody
	public List<Sa01VO> jumHotissueCount2(HttpServletRequest request, Sa01VO sa01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(sa01VO);
		return sa06Service.jumHotissueCount2(egovMap);
	}
	/**
	 * 집계3
	 */
	@RequestMapping("sa/jumHotissueCount3.lims")
	@ResponseBody
	public List<Sa01VO> jumHotissueCount3(HttpServletRequest request, Sa01VO sa01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(sa01VO);
		return sa06Service.jumHotissueCount3(egovMap);
	}
}
