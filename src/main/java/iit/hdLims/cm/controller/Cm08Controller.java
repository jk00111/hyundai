package iit.hdLims.cm.controller;

import iit.hdLims.cm.service.Cm08Service;
import iit.hdLims.cm.vo.FarmPlantVO;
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
public class Cm08Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Cm08Service cm08Service;

	/**
	 * @Method cm0801P
	 * @Date 2016. 5. 25.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 농장선택
	 * @return String
	 */
	@RequestMapping(value="cm/cm0801P.lims")
    public String cm0801P(HttpServletRequest request, Model model, @RequestParam HashMap<String, Object> map) throws Exception {
		model.addAttribute("submitAllYn", map.get("submitAllYn"));
    	return "/cm/pop/cm0801P";
    }

	@RequestMapping("cm/selectListFarmPlant.lims")
	 @ResponseBody
	 public List<FarmPlantVO> selectListFarmPlant(HttpServletRequest request, FarmPlantVO farmPlantVO) throws Exception {
	  	EgovMap egovMap = CommonUtil.voToEgovMap(farmPlantVO);
		return cm08Service.selectListFarmPlant(egovMap);
	}

}
