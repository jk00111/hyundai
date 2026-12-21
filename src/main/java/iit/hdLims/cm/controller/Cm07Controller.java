package iit.hdLims.cm.controller;

import java.util.HashMap;
import java.util.List;

import javax.servlet.http.HttpServletRequest;

import iit.hdLims.cm.service.Cm07Service;
import iit.hdLims.cm.vo.Cm07VO;
import iit.hdLims.mn.vo.UserInfoVO;
import iit.hdLims.util.CommonUtil;
import iit.hdLims.util.SessionCheck;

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
public class Cm07Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Cm07Service cm07Service;

	/**
	 * 브랜드선택 팝업
	 *
	 */
	 @RequestMapping(value="cm/cm0701P.lims")
	 public String cm0701P(HttpServletRequest request, Model model, @RequestParam HashMap<String, Object> map) throws Exception {
		 model.addAttribute("submitAllYn", map.get("submitAllYn"));
		 return "/cm/pop/cm0701P";
	 }
	 /**
	  * 브랜드 조회
	  *
	  */
	 @RequestMapping("cm/selectBrandList.lims")
	 @ResponseBody
	 public List<Cm07VO> selectBrandList(HttpServletRequest request, Cm07VO cm07VO) throws Exception {
	  	EgovMap egovMap = CommonUtil.voToEgovMap(cm07VO);
	  	UserInfoVO session = SessionCheck.getSession(request);
	  	egovMap.put("labSeYn", session.getLabSeYn());
		return cm07Service.selectBrandList(egovMap);
	}
}
