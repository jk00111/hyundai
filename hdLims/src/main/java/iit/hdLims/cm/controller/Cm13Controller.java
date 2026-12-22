package iit.hdLims.cm.controller;

import iit.hdLims.cm.service.Cm01Service;
import iit.hdLims.cm.service.Cm13Service;
import iit.hdLims.cm.vo.AnalysisVO;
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
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Cm13Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Cm13Service cm13Service;

	@Autowired
	private Cm01Service Cm01Service;

	/**
	 * 시험항목선택 팝업
	 *
	 * @throws Exception
	 */
	@RequestMapping("/cm13/cm1301P.lims")
	public String layPop(HttpServletRequest request, Model model, HashMap<String, Object> map) throws Exception {
		EgovMap egovMap = new EgovMap();
		model.addAttribute("itmGrpLst", Cm01Service.selectListItmGrp(egovMap));
		return "cm/pop/cm1301P";
	}

	/**
	 * 시험항목 목록 검색
	 * @param ApprVO
	 * @return List<ApprVO>
	 * @exception Exception
	 */
    @RequestMapping(value="/cm13/selectListAnalysis.lims")
	@ResponseBody
	public List<AnalysisVO> selectListAnalysis(HttpServletRequest request,AnalysisVO analysisVO) throws Exception {
    	EgovMap egovMap = CommonUtil.voToEgovMap(analysisVO);
		return cm13Service.selectListAnalysis(egovMap);
	}


}
