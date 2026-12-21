package iit.hdLims.sa.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import iit.hdLims.sa.service.Sa04Service;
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
public class Sa04Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Sa04Service sa04Service;

	@RequestMapping(value="sa/sa0401T.lims")
    public String sa0401T() throws Exception {
        return "/sa/sa0401T";
    }

	/**
	 * 집계1
	 */
	@RequestMapping("sa/jumHighRiskCount.lims")
  	@ResponseBody
  	public List<Sa01VO> jumHighRiskCount(HttpServletRequest request, Sa01VO sa01VO) throws Exception {
  		EgovMap egovMap = CommonUtil.voToEgovMap(sa01VO);
  		return sa04Service.jumHighRiskCount(egovMap);
  	}
	/**
	 * 집계2
	 */
	@RequestMapping("sa/jumHighRiskCount2.lims")
	@ResponseBody
	public List<Sa01VO> jumHighRiskCount2(HttpServletRequest request, Sa01VO sa01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(sa01VO);
		return sa04Service.jumHighRiskCount2(egovMap);
	}
	/**
	 * 집계3
	 */
	@RequestMapping("sa/jumHighRiskCount3.lims")
	@ResponseBody
	public List<Sa01VO> jumHighRiskCount3(HttpServletRequest request, Sa01VO sa01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(sa01VO);
		return sa04Service.jumHighRiskCount3(egovMap);
	}
}
