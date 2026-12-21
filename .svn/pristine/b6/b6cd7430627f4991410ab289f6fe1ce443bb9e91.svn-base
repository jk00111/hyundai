package iit.hdLims.sa.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import iit.hdLims.sa.service.Sa05Service;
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
public class Sa05Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Sa05Service sa05Service;

	@RequestMapping(value="sa/sa0501T.lims")
    public String sa0501T() throws Exception {
        return "/sa/sa0501T";
    }

	/**
	 * 식약처기준 로그
	 */
	@RequestMapping("sa/specLogSelect.lims")
  	@ResponseBody
  	public List<Sa01VO> specLogSelect(HttpServletRequest request, Sa01VO sa01VO) throws Exception {
  		EgovMap egovMap = CommonUtil.voToEgovMap(sa01VO);
  		return sa05Service.specLogSelect(egovMap);
  	}
}
