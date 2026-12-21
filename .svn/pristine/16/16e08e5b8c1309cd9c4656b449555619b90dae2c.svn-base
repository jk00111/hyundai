package iit.hdLims.cm.controller;

import egovframework.rte.psl.dataaccess.util.EgovMap;
import iit.hdLims.cm.service.Cm11Service;
import iit.hdLims.mg.vo.Mg01VO;
import iit.hdLims.mn.vo.UserInfoVO;
import iit.hdLims.util.CommonUtil;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import javax.servlet.http.HttpServletRequest;
import java.util.HashMap;
import java.util.List;

@Controller
public class Cm11Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Cm11Service cm11Service;

	/**
	 * 연구원선택 팝업
	 *
	 */
	 @RequestMapping(value="cm/cm1101P.lims")
	 public String cm1101P(Model model, Mg01VO mg01VO, String openMenu) throws Exception {
		 model.addAttribute("openMenu", openMenu);
		 model.addAttribute("mg01VO", mg01VO);
		 return "/cm/pop/cm1101P";
	 }

	/**
	 * 연구원선택 팝업(교육등록)
	 *
	 */
	 @RequestMapping(value="cm/cm1102P.lims")
	 public String cm1102P() throws Exception {
		 return "/cm/pop/cm1102P";
	 }
	 
	/**
	 * 연구원선택 팝업(시료폐기)
	 *
	 */
	 @RequestMapping(value="cm/cm1103P.lims")
	    public String cm1101P(Model model, Mg01VO mg01VO, @RequestParam HashMap<String, Object> map) throws Exception {
		 model.addAttribute("mg01VO", mg01VO);
		 model.addAttribute("submitAllYn", map.get("submitAllYn"));
	    	return "/cm/pop/cm1103P";
     }

   	 @RequestMapping(value="cm/cm1104P.lims")
   	 public String cm1104P(Model model, Mg01VO mg01VO, String openMenu) throws Exception {
   		 return "/cm/pop/cm1104P";
   	 }
	 
	 /**
	  * 연구실 사용자 조회
	  *
	  */
	 @RequestMapping("cm/selectListLabUser.lims")
	 @ResponseBody
	 public List<UserInfoVO> selectBrandList(HttpServletRequest request, UserInfoVO userInfoVO) throws Exception {
		 EgovMap egovMap = CommonUtil.voToEgovMap(userInfoVO);
		 return cm11Service.selectListLabUser(egovMap);
	 }
}
