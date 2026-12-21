package iit.hdLims.cm.controller;

import iit.hdLims.cm.service.Cm25Service;
import iit.hdLims.cm.vo.FarmFishVO;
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
public class Cm25Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Cm25Service cm25Service;

	/**
	 * @Method cm0801P
	 * @Date 2016. 5. 25.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 양식장선택
	 * @return String
	 */
	@RequestMapping(value="cm/cm2501P.lims")
    public String cm2501P(HttpServletRequest request, Model model, @RequestParam HashMap<String, Object> map) throws Exception {
		model.addAttribute("submitAllYn", map.get("submitAllYn"));
    	return "/cm/pop/cm2501P";
    }

	@RequestMapping("cm/selectListFarmFish.lims")
	@ResponseBody
	public List<FarmFishVO> selectListFarmFish(HttpServletRequest request, FarmFishVO farmFishVO) throws Exception {
	  	EgovMap egovMap = CommonUtil.voToEgovMap(farmFishVO);
		return cm25Service.selectListFarmFish(egovMap);
	}

}
