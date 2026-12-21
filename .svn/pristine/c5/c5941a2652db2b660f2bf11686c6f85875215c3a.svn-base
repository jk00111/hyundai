package iit.hdLims.cm.controller;

import iit.hdLims.cm.service.Cm12Service;

import java.util.HashMap;
import java.util.List;

import javax.servlet.http.HttpServletRequest;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

/**
 * @author Administrator
 * 식약처 기준규격 팝업
 */
@Controller
public class Cm12Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Cm12Service cm12Service;

	/**
	 * 기준유형선택 팝업
	 *
	 * @throws Exception
	 */
	@RequestMapping("/cm/cm1201P.lims")
	public String cm1201P(HttpServletRequest request, Model model, @RequestParam HashMap<String, Object> map) throws Exception {
		model.addAttribute("prdlstNm", map.get("prdlstNm"));
		return "cm/pop/cm1201P";
	}

	/**
	 * 식약처 기준유형선택 팝업
	 *
	 * @throws Exception
	 */
	@RequestMapping("/cm/cm1202P.lims")
	public String cm1202P(HttpServletRequest request, Model model, @RequestParam HashMap<String, Object> map) throws Exception {
		model.addAttribute("submitAllYn", map.get("submitAllYn"));
		return "cm/pop/cm1202P";
	}

	/**
	 * @Method selectListAnalysis
	 * @Date 2016. 5. 30.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 식약처유형 선택 목록
	 * @return List<AnalysisVO>
	 */
	@RequestMapping(value="/cm12/selectListKaPrdlstSe.lims")
	@ResponseBody
	public List<EgovMap> selectListKaPrdlstSe(HttpServletRequest request, @RequestParam HashMap<String, Object> map) throws Exception {
		EgovMap param = new EgovMap();
		param.putAll(map);
    	return cm12Service.selectListKaPrdlstSe(param);
	}

	/**
	 * @Method selectListAnalysis
	 * @Date 2016. 5. 30.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 자사유형 선택 목록
	 * @return List<AnalysisVO>
	 */
	@RequestMapping(value="/cm12/selectListKdPrdlstSe.lims")
	@ResponseBody
	public List<EgovMap> selectListAnalysis(HttpServletRequest request, @RequestParam HashMap<String, Object> map) throws Exception {
		EgovMap param = new EgovMap();
		param.putAll(map);
    	return cm12Service.selectListKdPrdlstSe(param);
	}

	/**
	 * @Method selectListKaPrdlstItm
	 * @Date 2016. 5. 30.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 시약처유형 선택 별 시험항목 목록
	 * @return List<EgovMap>
	 */
	@RequestMapping(value="/cm12/selectListKaPrdlstItm.lims")
	@ResponseBody
	public List<EgovMap> selectListKaPrdlstItm(HttpServletRequest request, @RequestBody HashMap<String, Object> map) throws Exception {
		EgovMap param = new EgovMap();
		param.putAll(map);
    	return cm12Service.selectListKaPrdlstItm(param);
	}

	/**
	 * @Method selectListKdPrdlstItm
	 * @Date 2016. 5. 30.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 자사유형별 시험항목 목록
	 * @return List<EgovMap>
	 */
	@RequestMapping(value="/cm12/selectListKdPrdlstItm.lims")
	@ResponseBody
	public List<EgovMap> selectListKdPrdlstItm(HttpServletRequest request, @RequestBody HashMap<String, Object> map) throws Exception {
		EgovMap param = new EgovMap();
		param.putAll(map);
    	return cm12Service.selectListKdPrdlstItm(param);
	}

}
