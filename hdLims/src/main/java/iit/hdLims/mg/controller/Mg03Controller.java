package iit.hdLims.mg.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import iit.hdLims.mg.service.Mg03Service;
import iit.hdLims.mg.vo.Mg01VO;
import iit.hdLims.util.CommonUtil;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Mg03Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Mg03Service mg03Service;
	
	/**
	 * 비교숙련도 결재 화면
	 *
	 */
	 @RequestMapping(value="mg/mg0301M.lims")
	    public String mg0301() throws Exception {
	    	return "/mg/mg0301M";
	    }

	 /**
	 * 비교숙련도 조회
	 *
	 */
	 @RequestMapping(value = "mg/gmCmskSelectAppr.lims", method = RequestMethod.POST)
	 @ResponseBody
	 public List<Mg01VO> gmCmskSelectAppr(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg03Service.gmCmskSelectAppr(egovMap);
	 }
	 
	 /**
	 * 비교숙련도 조회(부재시)
	 *
	 */
	 @RequestMapping(value = "mg/gmCmskSelectApprOutY.lims", method = RequestMethod.POST)
	 @ResponseBody
	 public List<Mg01VO> gmCmskSelectApprOutY(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg03Service.gmCmskSelectApprOutY(egovMap);
	 }
	 
	 /**
	 * 승인
	 *
	 */
	@RequestMapping(value = "mg/gmCmskApprUpdate.lims", method = RequestMethod.POST)
	@ResponseBody
	public int gmCmskApprUpdate(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg03Service.gmCmskApprUpdate(egovMap);
	}
	
	 /**
	 * 승인(대리자)
	 *
	 */
	@RequestMapping(value = "mg/gmCmskApprUpdateOutY.lims", method = RequestMethod.POST)
	@ResponseBody
	public int gmCmskApprUpdateOutY(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg03Service.gmCmskApprUpdateOutY(egovMap);
	}
	
	 /**
	 * 승인 마지막완결 업데이트
	 *
	 */
	@RequestMapping(value = "mg/gmCmskApprCplUpdate.lims", method = RequestMethod.POST)
	@ResponseBody
	public int gmCmskApprCplUpdate(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg03Service.gmCmskApprCplUpdate(egovMap);
	}
	
	 /**
	 * 반려
	 *
	 */
	@RequestMapping(value = "mg/gmCmskApprBack2.lims", method = RequestMethod.POST)
	@ResponseBody
	public int gmCmskApprBack2(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg03Service.gmCmskApprBack2(egovMap);
	}
	 /**
	 * 반려(1차결재자)
	 *
	 */
	@RequestMapping(value = "mg/gmCmskApprBack.lims", method = RequestMethod.POST)
	@ResponseBody
	public int gmCmskApprBack(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg03Service.gmCmskApprBack(egovMap);
	}
}
