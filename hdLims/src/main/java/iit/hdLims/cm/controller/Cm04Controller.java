package iit.hdLims.cm.controller;

import iit.hdLims.cm.service.Cm01Service;
import iit.hdLims.cm.service.Cm04Service;
import iit.hdLims.cm.vo.Cm04VO;
import iit.hdLims.util.CommonUtil;

import java.util.HashMap;
import java.util.List;

import javax.servlet.http.HttpServletRequest;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Cm04Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Cm04Service cm04Service;

	@Autowired
	private Cm01Service Cm01Service;

	/**
	 * 의뢰부서선택 팝업
	 *
	 */
		@RequestMapping(value="cm/cm0401P.lims")
	    public String cm0401P(HttpServletRequest request, Model model, @RequestParam HashMap<String, Object> map) throws Exception {
			EgovMap egovMap = new EgovMap();
			model.addAttribute("dptParam", map);
			model.addAttribute("deptLst", Cm01Service.selectDepLst(egovMap));
	    	return "/cm/pop/cm0401P";
	    }
 	/**
	 * 의뢰부서 목록 조회
	 *
	 */
 	@RequestMapping(value="cm/selectDeptUser.lims")
	@ResponseBody
	public List<Cm04VO> selectDeptUser(HttpServletRequest request, Cm04VO cm04VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(cm04VO);
		return cm04Service.selectDeptUser(egovMap);
	}
}
